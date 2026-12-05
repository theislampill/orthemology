#!/usr/bin/env python3
"""Verify reader-facing Markdown and designated YAML archival-route integrity:
1. 0 broken relative file links across all reader-facing, architecture, decision, sourcing, formal, and v3 experiment Markdown files.
2. 0 broken internal #anchor links across curated studies/.
3. Every curated studies/ Markdown file is <= 350 KB (clean GitHub rendering).
4. 0 broken pinned baseline (a7ff0e33) GitHub URLs across all checked Markdown files.
5. 0 unresolved CommonMark [text][label] reference-link labels across curated studies/.
6. 0 stale publication/PUBLICATION-PROFILE.json references (actual owner: docs/publication-profile.yaml).
7. 100% live-disk, exact-a7ff0e33, or explicit custody-unavailable reconciliation across the six designated YAML state/registry surfaces."""
import os
import re
import subprocess
import sys
import yaml

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
BASE_SHA = "a7ff0e33d1a299db640041c46b1af81ca70851f6"
TARGETS = [
    "README.md",
    "STATUS.md",
    "CHANGELOG.md",
    "companion/OBJECTIONS-AND-REPLIES.md",
    "docs/ARCHIVE-PROVENANCE.md",
    "docs/CONSOLIDATION-PROOF.md",
    "docs/architecture",
    "docs/decisions",
    "docs/sourcing",
    "docs/registries/README.md",
    "docs/registries/THEOREM_INDEX.md",
    "docs/registries/CRITICISM_INDEX.md",
    "docs/registries/t08-history-guide.md",
    "docs/reader",
    "studies",
    "formal/README.md",
    "formal/post-r0002-typed-continuity/README.md",
    "formal/post-r0002-ground-handoff/README.md",
    "experiments/false-closure-selective-prediction-v3/README.md",
    "experiments/episode-reification-v3/README.md",
    "archive/lossless-bundles/README.md",
]
DESIGNATED_YAML_SURFACES = [
    "docs/current-state.yaml",
    "docs/registries/meniscus-milestones.yaml",
    "docs/registries/restoration-evidence-catalog.yaml",
    "docs/registries/restoration-reconciliation-ledger.yaml",
    "docs/registries/typed-coordinate-countermodel-registry.yaml",
    "docs/registries/three-track-a-to-n-architecture.yaml",
]
YAML_PATH_RE = re.compile(r"^[\w.+/-]+\.(?:md|yaml|json|lean|py|tsv|tex)(?:#[\w-]+)?$", re.UNICODE)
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
    stale_profile_refs = []
    unresolved_yaml_refs = []
    checked = 0

    def walk_yaml(obj, at=()):
        if isinstance(obj, dict):
            for k, v in obj.items():
                yield from walk_yaml(v, at + (str(k),))
        elif isinstance(obj, list):
            for i, v in enumerate(obj):
                yield from walk_yaml(v, at + (str(i),))
        elif isinstance(obj, str):
            yield at, obj

    md_files, missing_roots, empty_roots = iter_md_files()
    for fpath in md_files:
        checked += 1
        rel_file = os.path.relpath(fpath, REPO_ROOT).replace("\\", "/")
        sz = os.path.getsize(fpath)
        if rel_file.startswith("studies/") and sz > MAX_CURATED_BYTES:
            oversized.append((rel_file, round(sz / 1024, 1)))

        text = open(fpath, encoding="utf-8", errors="replace").read()
        if "publication/PUBLICATION-PROFILE.json" in text:
            stale_profile_refs.append(rel_file)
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

    # Check designated YAML state/registry archival routes against disk, exact a7ff0e33, or explicit custody-unavailable
    if not os.path.isfile(os.path.join(REPO_ROOT, "docs", "publication-profile.yaml")):
        stale_profile_refs.append("docs/publication-profile.yaml (missing)")
    errata_bib = os.path.join(REPO_ROOT, "studies", "foundations", "orthemology-errata-addendum.bib")
    if not os.path.isfile(errata_bib):
        stale_profile_refs.append("studies/foundations/orthemology-errata-addendum.bib (missing)")
    else:
        eb_txt = open(errata_bib, encoding="utf-8").read()
        if eb_txt.count("{") != eb_txt.count("}") or "doko2023islamic" not in eb_txt or "evans1998faith" not in eb_txt:
            stale_profile_refs.append("studies/foundations/orthemology-errata-addendum.bib (missing required keys or unbalanced braces)")

    yaml_checked_fields = 0
    for yrel in DESIGNATED_YAML_SURFACES:
        yfull = os.path.join(REPO_ROOT, yrel)
        if not os.path.isfile(yfull):
            unresolved_yaml_refs.append((yrel, "<file>", "missing designated YAML surface"))
            continue
        ytext = open(yfull, encoding="utf-8").read()
        ydoc = yaml.safe_load(ytext)
        has_a7_binding = BASE_SHA in ytext
        custody_allowed = set()
        if yrel == "docs/registries/typed-coordinate-countermodel-registry.yaml":
            ss = (ydoc or {}).get("source_status") or {}
            if ss.get("expanded_owner_custody") == "PRESERVED_RECOVERY_SOURCE_NOT_REPUBLISHED_HERE":
                custody_allowed.update(ss.get("expanded_owner_names") or [])
        for field, val in walk_yaml(ydoc):
            if not YAML_PATH_RE.fullmatch(val):
                continue
            if field[-1] in {"title", "schema", "schema_version", "schema_id"}:
                continue
            yaml_checked_fields += 1
            pp = val.split("#", 1)[0]
            if (
                os.path.exists(os.path.join(REPO_ROOT, pp))
                or os.path.exists(os.path.join(os.path.dirname(yfull), pp))
            ):
                continue
            if yrel == "docs/current-state.yaml" and len(field) >= 2 and field[0] == "derived":
                if field[1] == "schemas" and os.path.isfile(os.path.join(REPO_ROOT, "schemas", pp)):
                    continue
                if field[1] == "validator_scripts" and os.path.isfile(os.path.join(REPO_ROOT, "scripts", pp)):
                    continue
            if pp in custody_allowed:
                continue
            if has_a7_binding and pp in base_paths:
                continue
            unresolved_yaml_refs.append((yrel, ".".join(field), val))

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
    if stale_profile_refs:
        ok = False
        print(f"FAIL: {len(stale_profile_refs)} stale publication-profile reference(s): {stale_profile_refs}")
    if unresolved_yaml_refs:
        ok = False
        print(f"FAIL: {len(unresolved_yaml_refs)} unresolved designated YAML path field(s):")
        for yf, fld, val in unresolved_yaml_refs[:30]:
            print(f"  {yf}:{fld} -> {val}")

    if not ok:
        return 1

    print(
        f"OK: 0 broken relative file links, 0 broken same-document #anchors in studies/, 0 oversized (>350 KB) files, "
        f"0 broken pinned a7ff0e33 URLs, 0 unresolved explicit/collapsed reference links across {checked} Markdown files, "
        f"and {yaml_checked_fields}/{yaml_checked_fields} designated YAML path fields reconciled across {len(DESIGNATED_YAML_SURFACES)} YAML surfaces."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
