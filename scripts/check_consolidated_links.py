#!/usr/bin/env python3
"""Verify reader-facing Markdown integrity:
1. 0 broken relative file links across all reader-facing Markdown files.
2. 0 broken internal #anchor links across curated studies/.
3. Every curated studies/ Markdown file is <= 350 KB (clean GitHub rendering).
4. 0 broken pinned baseline (a7ff0e33) GitHub URLs across all reader-facing Markdown files.
5. 0 unresolved CommonMark [text][label] reference-link labels across curated studies/."""
import os
import re
import subprocess
import sys

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
BASE_SHA = "a7ff0e33d1a299db640041c46b1af81ca70851f6"
TARGETS = [
    "README.md",
    "STATUS.md",
    "docs/ARCHIVE-PROVENANCE.md",
    "docs/CONSOLIDATION-PROOF.md",
    "docs/registries/README.md",
    "docs/registries/THEOREM_INDEX.md",
    "docs/registries/CRITICISM_INDEX.md",
    "docs/reader",
    "studies",
    "formal/README.md",
    "archive/lossless-bundles/README.md",
]
MAX_CURATED_BYTES = 350_000

INLINE_LINK_RE = re.compile(r'\[[^\]]*\]\(([^)\s]+)(?:\s+"[^"]*")?\)')
REFDEF_RE = re.compile(r"(?m)^\[([^\]]+)\]:\s*(\S+)")
REFUSE_RE = re.compile(r"\[[^\]\n]+\]\[([^\]\n]+)\]")
HEADING_RE = re.compile(r"(?m)^#{1,6}\s+(.+)$")
PINNED_URL_RE = re.compile(
    r"https://github\.com/theislampill/orthemology/(blob|tree)/a7ff0e33[0-9a-f]*/([^\s\)\]>\"'#]+)"
)
BARE_BLOB_RE = re.compile(
    r"https://github\.com/theislampill/orthemology/blob/[0-9a-f]{7,40}(?=[\)\]\s>\"']|$)"
)


def slugify(heading: str) -> str:
    s = heading.strip().lower()
    s = re.sub(r"[^\w\s-]", "", s)
    s = re.sub(r"\s+", "-", s)
    return s


def iter_md_files():
    missing_roots = []
    empty_roots = []
    found = []
    for rel in TARGETS:
        p = os.path.join(REPO_ROOT, rel)
        if os.path.isfile(p):
            found.append(p)
        elif os.path.isdir(p):
            dir_files = []
            for root, _, files in os.walk(p):
                for f in sorted(files):
                    if f.endswith(".md"):
                        dir_files.append(os.path.join(root, f))
            if not dir_files:
                empty_roots.append(rel)
            found.extend(dir_files)
        else:
            missing_roots.append(rel)
    return found, missing_roots, empty_roots


def main() -> int:
    # Load baseline paths for pinned a7ff0e33 URL verification
    base_paths = set(
        subprocess.check_output(
            ["git", "ls-tree", "-r", "--name-only", BASE_SHA],
            cwd=REPO_ROOT,
            text=True,
            encoding="utf-8",
        ).splitlines()
    )

    broken_files = []
    broken_anchors = []
    oversized = []
    broken_pinned = []
    unresolved_refs = []
    checked = 0

    md_files, missing_roots, empty_roots = iter_md_files()
    for fpath in md_files:
        checked += 1
        rel_file = os.path.relpath(fpath, REPO_ROOT).replace("\\", "/")
        sz = os.path.getsize(fpath)
        if rel_file.startswith("studies/") and sz > MAX_CURATED_BYTES:
            oversized.append((rel_file, round(sz / 1024, 1)))

        text = open(fpath, encoding="utf-8", errors="replace").read()
        text_nc = re.sub(r"```.*?```", "", text, flags=re.DOTALL)
        text_nc = re.sub(r"\$\$.*?\$\$", "", text_nc, flags=re.DOTALL)
        text_nc = re.sub(r"\$[^$\n]+\$", "", text_nc)
        text_nc = re.sub(r"`[^`\n]+`", "", text_nc)
        fdir = os.path.dirname(fpath)
        slugs = {slugify(h) for h in HEADING_RE.findall(text_nc)} | set(re.findall(r'id="([^"]+)"', text_nc))

        refdefs = {m.group(1).strip().lower(): m.group(2) for m in REFDEF_RE.finditer(text_nc)}
        targets = INLINE_LINK_RE.findall(text_nc) + list(refdefs.values())
        for target in targets:
            if target.startswith(("http://", "https://", "mailto:")):
                continue
            if target.startswith("#"):
                if rel_file.startswith("studies/") and target[1:] not in slugs:
                    broken_anchors.append((rel_file, target))
                continue
            path_part = target.split("#", 1)[0]
            if not path_part:
                continue
            resolved = os.path.normpath(os.path.join(fdir, path_part))
            if not os.path.exists(resolved):
                broken_files.append((rel_file, target))

        # Check pinned a7ff0e33 GitHub URLs and reject bare /blob/<sha> without a pathname
        for m in BARE_BLOB_RE.finditer(text):
            broken_pinned.append((rel_file, m.group(0) + " (bare /blob/<sha> without path)"))
        for m in PINNED_URL_RE.finditer(text):
            kind, target = m.group(1), m.group(2).replace("%20", " ")
            if kind == "blob":
                ok_pin = target in base_paths
            else:
                ok_pin = any(bp.startswith(target.rstrip("/") + "/") for bp in base_paths)
            if not ok_pin:
                broken_pinned.append((rel_file, f"{kind}/{target}"))

        # Check CommonMark reference-link labels in studies/ (explicit [text][label] and collapsed [label][])
        if rel_file.startswith("studies/"):
            for m in REFUSE_RE.finditer(text_nc):
                lbl = m.group(1).strip().lower()
                if lbl and lbl not in refdefs:
                    unresolved_refs.append((rel_file, m.group(1)))
            for m in re.finditer(r"(?<!\\)\[([^\]\n]+)\]\[\]", text_nc):
                lbl = m.group(1).strip().lower()
                if lbl and lbl not in refdefs:
                    unresolved_refs.append((rel_file, m.group(1)))

    ok = True
    if missing_roots:
        ok = False
        print(f"FAIL: {len(missing_roots)} declared mandatory target root(s) missing: {missing_roots}")
    if empty_roots:
        ok = False
        print(f"FAIL: {len(empty_roots)} declared directory root(s) contain 0 Markdown files: {empty_roots}")
    if checked == 0:
        ok = False
        print("FAIL: 0 Markdown files checked (empty target population)")
    if broken_files:
        ok = False
        print(f"FAIL: {len(broken_files)} broken relative file link(s):")
        for rf, t in broken_files[:30]:
            print(f"  {rf} -> {t}")
    if broken_anchors:
        ok = False
        print(f"FAIL: {len(broken_anchors)} broken internal #anchor link(s) in studies/:")
        for rf, t in broken_anchors[:30]:
            print(f"  {rf} -> {t}")
    if oversized:
        ok = False
        print(f"FAIL: {len(oversized)} curated studies/ file(s) exceed {MAX_CURATED_BYTES//1000} KB:")
        for rf, kb in oversized:
            print(f"  {rf} ({kb} KB)")
    if broken_pinned:
        ok = False
        print(f"FAIL: {len(broken_pinned)} broken pinned a7ff0e33 GitHub URL(s):")
        for rf, t in broken_pinned[:30]:
            print(f"  {rf} -> {t}")
    if unresolved_refs:
        ok = False
        print(f"FAIL: {len(unresolved_refs)} unresolved [text][ref] reference link(s) in studies/:")
        for rf, t in unresolved_refs[:30]:
            print(f"  {rf} -> [{t}]")

    if not ok:
        return 1

    print(
        f"OK: 0 broken relative file links, 0 broken same-document #anchors in studies/, 0 oversized (>350 KB) files, "
        f"0 broken pinned a7ff0e33 URLs, and 0 unresolved explicit/collapsed reference links across {checked} Markdown files."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
