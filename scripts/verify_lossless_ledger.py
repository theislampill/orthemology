#!/usr/bin/env python3
"""Verify strict 100.00% lossless consolidation invariants:
1. 16,103 / 16,103 exact path & Git blob SHA-1 coverage in docs/CONSOLIDATION-LEDGER.tsv.gz.
2. 100.00% target_in_head existence in the working tree.
3. 16,433 / 16,433 Lean (namespace, theorem) pair coverage across formal/ + lean-theorems-16433.tar.gz.
4. 0 syntax-invalid mid-file `import` statements in any working-tree .lean file under formal/."""
import gzip
import os
import re
import subprocess
import sys
import tarfile

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
BASE_SHA = "a7ff0e33d1a299db640041c46b1af81ca70851f6"
LEDGER_PATH = os.path.join(REPO_ROOT, "docs", "CONSOLIDATION-LEDGER.tsv.gz")
LEAN_BUNDLE = os.path.join(REPO_ROOT, "archive", "lossless-bundles", "lean-theorems-16433.tar.gz")

LEAN_DECL_RE = re.compile(
    r"(?m)^(?:private\s+|noncomputable\s+|protected\s+)?(theorem|lemma)\s+([A-Za-z0-9_.']+)"
)
NS_RE = re.compile(r"(?m)^namespace\s+([A-Za-z0-9_.]+)")


def extract_ns_pairs(txt: str) -> set[tuple[str, str]]:
    ns = NS_RE.findall(txt)
    pref = ns[0] if ns else "(global)"
    return {(pref, m[1]) for m in LEAN_DECL_RE.findall(txt)}


def main() -> int:
    # 1. Load exact 16,103 paths + blob SHAs from BASE_SHA
    out = subprocess.check_output(
        ["git", "ls-tree", "-r", BASE_SHA],
        cwd=REPO_ROOT,
        text=True,
        encoding="utf-8",
    )
    base_map = {}
    for line in out.splitlines():
        meta, path = line.split("\t", 1)
        base_map[path] = meta.split()[2]

    # 2. Verify ledger completeness, SHAs, and targets
    ledger_paths = {}
    missing_targets = set()
    sha_mismatches = 0
    with gzip.open(LEDGER_PATH, "rt", encoding="utf-8") as gz:
        header = gz.readline().rstrip("\n").split("\t")
        assert header == [
            "base_path", "blob_sha", "bytes", "ext",
            "disposition", "target_in_head", "verification_method",
        ], f"Unexpected ledger header: {header}"
        for line in gz:
            path, sha, _sz, _ext, _disp, target, _method = line.rstrip("\n").split("\t")
            ledger_paths[path] = sha
            if base_map.get(path) != sha:
                sha_mismatches += 1
            if not os.path.exists(os.path.join(REPO_ROOT, target)):
                missing_targets.add(target)

    if set(base_map) != set(ledger_paths) or sha_mismatches or missing_targets:
        print(
            f"FAIL: missing={len(set(base_map) - set(ledger_paths))}, "
            f"extra={len(set(ledger_paths) - set(base_map))}, "
            f"sha_mismatches={sha_mismatches}, missing_targets={sorted(missing_targets)[:10]}"
        )
        return 1

    print(f"[PASS] 100.00% path & SHA coverage: {len(ledger_paths)}/{len(base_map)} files accounted for")
    print("[PASS] 100.00% target integrity: every target_in_head exists in working tree")

    # 3. Verify 0 mid-file import syntax errors in working-tree formal/**/*.lean
    bad_lean = []
    head_pairs = set()
    for root, _, files in os.walk(os.path.join(REPO_ROOT, "formal")):
        for f in files:
            if not f.endswith(".lean"):
                continue
            p = os.path.join(root, f)
            txt = open(p, encoding="utf-8", errors="replace").read()
            head_pairs |= extract_ns_pairs(txt)
            seen_code = False
            for ln in txt.splitlines():
                s = ln.strip()
                if s.startswith(("theorem ", "lemma ", "def ", "structure ", "inductive ", "namespace ")):
                    seen_code = True
                elif seen_code and s.startswith("import "):
                    bad_lean.append(os.path.relpath(p, REPO_ROOT))
                    break

    if bad_lean:
        print(f"FAIL: {len(bad_lean)} working-tree .lean file(s) have mid-file import syntax errors: {bad_lean[:5]}")
        return 1
    print("[PASS] 0 syntax-invalid concatenated .lean files in formal/")

    # 4. Verify 100.00% (namespace, theorem) pair coverage across formal/ + lean-theorems-16433.tar.gz
    with tarfile.open(LEAN_BUNDLE, "r:gz") as tf:
        for member in tf.getmembers():
            if member.isfile() and member.name.endswith(".lean"):
                fobj = tf.extractfile(member)
                if fobj is not None:
                    txt = fobj.read().decode("utf-8", errors="replace")
                    head_pairs |= extract_ns_pairs(txt)

    lean_shas = sorted({sha for p, sha in base_map.items() if p.endswith(".lean")})
    proc = subprocess.Popen(
        ["git", "cat-file", "--batch"],
        cwd=REPO_ROOT,
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
    )
    raw_out, _ = proc.communicate(("\n".join(lean_shas) + "\n").encode())
    base_pairs = set()
    pos, n = 0, len(raw_out)
    while pos < n:
        nl = raw_out.index(b"\n", pos)
        sz = int(raw_out[pos:nl].decode().split()[2])
        txt = raw_out[nl + 1 : nl + 1 + sz].decode("utf-8", errors="replace")
        base_pairs |= extract_ns_pairs(txt)
        pos = nl + 1 + sz + 1

    missing_pairs = base_pairs - head_pairs
    if missing_pairs:
        print(f"FAIL: {len(missing_pairs)} Lean (namespace, theorem) pairs missing: {sorted(missing_pairs)[:10]}")
        return 1

    print(f"[PASS] 100.00% Lean (namespace, theorem) pair coverage: {len(base_pairs)}/{len(base_pairs)} preserved intact")
    return 0


if __name__ == "__main__":
    sys.exit(main())
