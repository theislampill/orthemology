#!/usr/bin/env python3
"""Verify reader-facing Markdown integrity:
1. 0 broken relative file links across all reader-facing Markdown files.
2. 0 broken internal #anchor links across curated studies/.
3. Every curated studies/ Markdown file is <= 350 KB (clean GitHub rendering)."""
import os
import re
import sys

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
TARGETS = [
    "README.md",
    "docs/ARCHIVE-PROVENANCE.md",
    "docs/CONSOLIDATION-PROOF.md",
    "docs/registries/README.md",
    "docs/reader",
    "studies",
    "formal/README.md",
    "archive/lossless-bundles/README.md",
]
MAX_CURATED_BYTES = 350_000

INLINE_LINK_RE = re.compile(r'\[[^\]]*\]\(([^)\s]+)(?:\s+"[^"]*")?\)')
REFDEF_RE = re.compile(r"^\[[^\]]+\]:\s*(\S+)", re.MULTILINE)
HEADING_RE = re.compile(r"(?m)^#{1,6}\s+(.+)$")


def slugify(heading: str) -> str:
    s = heading.strip().lower()
    s = re.sub(r"[^\w\s-]", "", s)
    s = re.sub(r"\s+", "-", s)
    return s


def iter_md_files():
    for rel in TARGETS:
        p = os.path.join(REPO_ROOT, rel)
        if os.path.isfile(p):
            yield p
        elif os.path.isdir(p):
            for root, _, files in os.walk(p):
                for f in sorted(files):
                    if f.endswith(".md"):
                        yield os.path.join(root, f)


def main() -> int:
    broken_files = []
    broken_anchors = []
    oversized = []
    checked = 0

    for fpath in iter_md_files():
        checked += 1
        rel_file = os.path.relpath(fpath, REPO_ROOT).replace("\\", "/")
        sz = os.path.getsize(fpath)
        if rel_file.startswith("studies/") and sz > MAX_CURATED_BYTES:
            oversized.append((rel_file, round(sz / 1024, 1)))

        text = open(fpath, encoding="utf-8", errors="replace").read()
        text_nc = re.sub(r"```.*?```", "", text, flags=re.DOTALL)
        text_nc = re.sub(r"\$\$.*?\$\$", "", text_nc, flags=re.DOTALL)
        text_nc = re.sub(r"\$[^$\n]+\$", "", text_nc)
        fdir = os.path.dirname(fpath)
        slugs = {slugify(h) for h in HEADING_RE.findall(text_nc)} | set(re.findall(r'id="([^"]+)"', text_nc))

        targets = INLINE_LINK_RE.findall(text_nc) + REFDEF_RE.findall(text_nc)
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

    ok = True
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

    if not ok:
        return 1

    print(f"OK: 0 broken links, 0 broken #anchors, and 0 oversized (>350 KB) files across {checked} Markdown files.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
