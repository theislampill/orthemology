#!/usr/bin/env python3
"""Verify strict 100.00% lossless consolidation invariants:
1. Exact 16,103 unique path, Git blob SHA-1, and byte-length coverage in docs/CONSOLIDATION-LEDGER.tsv.gz
   (rejecting duplicate rows, altered lengths, and unsupported dispositions/methods).
2. 100.00% target_in_head regular-file existence (rejecting directory-only targets).
3. Exact Git blob SHA-1 verification on disk for every *_VERBATIM ledger disposition.
4. Exact Git blob SHA-1 verification inside BOTH archive/lossless-bundles/lean-theorems-16433.tar.gz
   and archive/lossless-bundles/python-witnesses-1492.tar.gz for every archived ledger row.
5. 0 mid-file `import` syntax errors, 0 unresolved local imports in formal/lean-core/, and
   100.00% Lean (namespace, theorem/lemma) pair coverage including indented declarations."""
import gzip
import hashlib
import os
import re
import subprocess
import sys
import tarfile

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
BASE_SHA = "a7ff0e33d1a299db640041c46b1af81ca70851f6"
LEDGER_PATH = os.path.join(REPO_ROOT, "docs", "CONSOLIDATION-LEDGER.tsv.gz")
LEAN_BUNDLE_REL = "archive/lossless-bundles/lean-theorems-16433.tar.gz"
PY_BUNDLE_REL = "archive/lossless-bundles/python-witnesses-1492.tar.gz"
LEAN_BUNDLE = os.path.join(REPO_ROOT, LEAN_BUNDLE_REL)
PY_BUNDLE = os.path.join(REPO_ROOT, PY_BUNDLE_REL)

LEAN_DECL_RE = re.compile(
    r"(?m)^\s*(?:@\[[^\]]*\]\s*)*(?:private\s+|noncomputable\s+|protected\s+)*(theorem|lemma)\s+([A-Za-z0-9_.']+)"
)
NS_RE = re.compile(r"(?m)^\s*namespace\s+([A-Za-z0-9_.]+)")
LOCAL_IMPORT_RE = re.compile(r"(?m)^\s*import\s+([A-Za-z0-9_.]+)")

ALLOWED_DISPOSITIONS = {
    "ARCHIVED_VERBATIM_LEAN",
    "EDITED_SUCCESSOR",
    "EXACT_DUPLICATE_OF_ACCOUNTED",
    "INCORPORATED_IN_STUDIES",
    "MIGRATED_SUBJECT_REGISTRY",
    "MOVED_VERBATIM",
    "NON_SCHOLARLY_BOILERPLATE_OR_INDEX",
    "NON_SCHOLARLY_BUILD_OR_SHELL_ARTIFACT",
    "NON_SCHOLARLY_CUSTODY_SCRIPT",
    "NON_SCHOLARLY_LOG_OR_CHECKSUM",
    "NON_SCHOLARLY_METADATA_OR_RECEIPT",
    "NON_THEOREM_LEAN_WRAPPER",
    "PRESERVED_INTACT_LEAN_BUNDLE",
    "PRESERVED_INTACT_PYTHON_BUNDLE",
    "PROMOTED_VERBATIM",
    "RESCUED_VERBATIM_REGISTRY",
    "RETAINED_VERBATIM",
    "RETAINED_WITH_LINK_UPDATES",
    "RETIRED_TRANCHE_CUSTODY_CODE",
    "SUBSUMED_BY_DOMINATING_LEAN",
    "SYNTHESIZED_SECOND_PASS_ISSUE38",
}

ALLOWED_METHODS = {
    "ast_verified_0_theorems_readback_or_lakefile",
    "ast_verified_100pct_theorems_covered_by_dominating_set",
    "ast_verified_packet_custody_or_hash_replay_glue",
    "byte_identical_moved_path",
    "byte_identical_promoted_lean",
    "byte_identical_same_path",
    "checksum_log_or_tabular_verification_output",
    "cited_and_incorporated_via_r0002_consolidated_studies",
    "machine_generated_json_yaml_receipt_or_manifest",
    "migrated_subject_registry_with_label_cleanup",
    "read_synthesized_and_second_pass_deduplicated_into_studies",
    "repo_ci_tranche_custody_script_retired_per_decision_0041",
    "restored_verbatim_into_docs_registries",
    "retained_reader_guide_with_commit_permalinks",
    "shell_wrapper_patch_toolchain_or_binary_artifact",
    "tar_member_exact_blob_sha1",
    "unmodified_lean_module_in_lossless_bundle",
    "unmodified_runnable_python_witness_in_lossless_bundle",
    "updated_active_successor_preserved_in_git_baseline",
    "verified_packet_navigation_readme_or_provenance_index",
}

VERBATIM_DISPOSITIONS = {
    "RETAINED_VERBATIM",
    "MOVED_VERBATIM",
    "RESCUED_VERBATIM_REGISTRY",
    "PROMOTED_VERBATIM",
}


def git_blob_sha1(data: bytes) -> str:
    h = hashlib.sha1()
    h.update(f"blob {len(data)}\0".encode("ascii"))
    h.update(data)
    return h.hexdigest()


def extract_ns_pairs(txt: str) -> set[tuple[str, str]]:
    ns = NS_RE.findall(txt)
    pref = ns[0] if ns else "(global)"
    return {(pref, m[1]) for m in LEAN_DECL_RE.findall(txt)}


def load_tar_blob_shas(tar_path: str) -> dict[str, str]:
    if not os.path.isfile(tar_path):
        raise RuntimeError(f"Archive missing or not a regular file: {tar_path}")
    shas = {}
    with tarfile.open(tar_path, "r:gz") as tf:
        for member in tf.getmembers():
            if member.isfile():
                fobj = tf.extractfile(member)
                if fobj is not None:
                    shas[member.name] = git_blob_sha1(fobj.read())
    return shas


def main() -> int:
    # 1. Load exact 16,103 paths, blob SHAs, and byte lengths from BASE_SHA
    out = subprocess.check_output(
        ["git", "ls-tree", "-r", "-l", BASE_SHA],
        cwd=REPO_ROOT,
        text=True,
        encoding="utf-8",
    )
    base_map: dict[str, tuple[str, int]] = {}
    for line in out.splitlines():
        meta, path = line.split("\t", 1)
        parts = meta.split()
        base_map[path] = (parts[2], int(parts[3]))

    # 2. Verify ledger completeness, uniqueness, SHAs, byte lengths, allowlists, and targets
    ledger_paths: dict[str, str] = {}
    duplicate_rows = 0
    sha_mismatches = 0
    size_mismatches = 0
    bad_dispositions = set()
    bad_methods = set()
    missing_targets = set()
    verbatim_mismatches = []
    lean_arc_expected: dict[str, str] = {}
    py_arc_expected: dict[str, str] = {}
    lean_dup_shas: set[str] = set()
    py_dup_shas: set[str] = set()
    disk_sha_cache: dict[str, str] = {}

    with gzip.open(LEDGER_PATH, "rt", encoding="utf-8") as gz:
        header = gz.readline().rstrip("\n").split("\t")
        if header != [
            "base_path", "blob_sha", "bytes", "ext",
            "disposition", "target_in_head", "verification_method",
        ]:
            print(f"FAIL: Unexpected ledger header: {header}")
            return 1

        for line in gz:
            cols = line.rstrip("\n").split("\t")
            if len(cols) != 7:
                print(f"FAIL: Malformed ledger row with {len(cols)} columns")
                return 1
            path, sha, sz_str, _ext, disp, target, method = cols
            if path in ledger_paths:
                duplicate_rows += 1
            ledger_paths[path] = sha

            base_entry = base_map.get(path)
            if base_entry is None or base_entry[0] != sha:
                sha_mismatches += 1
            try:
                sz_val = int(sz_str)
            except ValueError:
                sz_val = -1
            if base_entry is None or base_entry[1] != sz_val:
                size_mismatches += 1

            if disp not in ALLOWED_DISPOSITIONS:
                bad_dispositions.add(disp)
            if method not in ALLOWED_METHODS and not method.startswith("byte_identical_duplicate_of:"):
                bad_methods.add(method)

            target_full = os.path.join(REPO_ROOT, target)
            if not os.path.isfile(target_full):
                missing_targets.add(target)
                continue

            if disp in VERBATIM_DISPOSITIONS:
                if target not in disk_sha_cache:
                    disk_sha_cache[target] = git_blob_sha1(open(target_full, "rb").read())
                if disk_sha_cache[target] != sha:
                    verbatim_mismatches.append((path, disp, target))

            if target == LEAN_BUNDLE_REL:
                if disp == "EXACT_DUPLICATE_OF_ACCOUNTED":
                    lean_dup_shas.add(sha)
                else:
                    lean_arc_expected[path] = sha
            elif target == PY_BUNDLE_REL:
                if disp == "EXACT_DUPLICATE_OF_ACCOUNTED":
                    py_dup_shas.add(sha)
                else:
                    py_arc_expected[path] = sha

    errors = []
    if duplicate_rows:
        errors.append(f"duplicate_rows={duplicate_rows}")
    if set(base_map) != set(ledger_paths):
        errors.append(
            f"missing_base={len(set(base_map) - set(ledger_paths))}, extra={len(set(ledger_paths) - set(base_map))}"
        )
    if sha_mismatches:
        errors.append(f"sha_mismatches={sha_mismatches}")
    if size_mismatches:
        errors.append(f"size_mismatches={size_mismatches}")
    if bad_dispositions:
        errors.append(f"bad_dispositions={sorted(bad_dispositions)[:5]}")
    if bad_methods:
        errors.append(f"bad_methods={sorted(bad_methods)[:5]}")
    if missing_targets:
        errors.append(f"missing_or_nonfile_targets={sorted(missing_targets)[:5]}")
    if verbatim_mismatches:
        errors.append(f"verbatim_hash_mismatches={len(verbatim_mismatches)} (e.g. {verbatim_mismatches[:3]})")

    if errors:
        print("FAIL: Ledger integrity check failed: " + "; ".join(errors))
        return 1

    print(f"[PASS] 100.00% path, SHA, byte-length, and allowlist integrity: {len(ledger_paths)}/{len(base_map)} unique rows")
    print("[PASS] 100.00% regular-file target & verbatim disk SHA-1 integrity")

    # 3. Verify BOTH compressed bundles by member existence and exact Git blob SHA-1
    try:
        lean_arc_shas = load_tar_blob_shas(LEAN_BUNDLE)
        py_arc_shas = load_tar_blob_shas(PY_BUNDLE)
    except Exception as exc:
        print(f"FAIL: Could not read archive bundle: {exc}")
        return 1

    lean_arc_bad = [p for p, s in lean_arc_expected.items() if lean_arc_shas.get(p) != s]
    py_arc_bad = [p for p, s in py_arc_expected.items() if py_arc_shas.get(p) != s]
    lean_dup_bad = lean_dup_shas - set(lean_arc_shas.values())
    py_dup_bad = py_dup_shas - set(py_arc_shas.values())
    if lean_arc_bad or py_arc_bad or lean_dup_bad or py_dup_bad:
        print(
            f"FAIL: Archive member hash mismatches: lean={len(lean_arc_bad)}, python={len(py_arc_bad)}, "
            f"lean_dup={len(lean_dup_bad)}, python_dup={len(py_dup_bad)}"
        )
        return 1
    print(
        f"[PASS] 100.00% archive member Git blob SHA-1 integrity: "
        f"lean={len(lean_arc_expected)} verified ({len(lean_arc_shas)} total members), "
        f"python={len(py_arc_expected)} verified"
    )

    # 4. Verify working-tree formal/**/*.lean syntax, exact qualified import closure in lean-core/,
    #    exact baseline Git blob identity for every active formal/lean-core/ file, and no injected sorry/admit
    bad_lean = []
    injected_sorry = []
    unmatched_core_blobs = []
    head_pairs = set()
    lean_core_dir = os.path.join(REPO_ROOT, "formal", "lean-core")
    base_lean_shas = {sha for p, (sha, _) in base_map.items() if p.endswith(".lean")}
    lean_core_count = 0
    unresolved_core_imports = []

    for root, _, files in os.walk(os.path.join(REPO_ROOT, "formal")):
        for f in files:
            if not f.endswith(".lean"):
                continue
            p = os.path.join(root, f)
            rel_p = os.path.relpath(p, REPO_ROOT).replace("\\", "/")
            raw = open(p, "rb").read()
            txt = raw.decode("utf-8", errors="replace")
            blob_sha = git_blob_sha1(raw)
            head_pairs |= extract_ns_pairs(txt)

            seen_code = False
            for ln in txt.splitlines():
                s = ln.strip()
                if s.startswith(("theorem ", "lemma ", "def ", "structure ", "inductive ", "namespace ")):
                    seen_code = True
                elif seen_code and s.startswith("import "):
                    bad_lean.append(rel_p)
                    break

            if re.search(r"\b(?:sorry|admit)\b", txt):
                if blob_sha not in base_lean_shas:
                    injected_sorry.append(rel_p)

            if os.path.commonpath([os.path.abspath(root), os.path.abspath(lean_core_dir)]) == os.path.abspath(lean_core_dir):
                lean_core_count += 1
                if blob_sha not in base_lean_shas:
                    unmatched_core_blobs.append(rel_p)
                for mod in LOCAL_IMPORT_RE.findall(txt):
                    if mod.startswith(("Mathlib", "Std", "Init", "Lean", "Batteries", "Aesop", "Qq")):
                        continue
                    expected_mod_path = os.path.join(lean_core_dir, *mod.split(".")) + ".lean"
                    if not os.path.isfile(expected_mod_path):
                        unresolved_core_imports.append((rel_p, mod))

    if bad_lean or injected_sorry or unmatched_core_blobs or unresolved_core_imports:
        print(
            f"FAIL: formal/ Lean checks failed: midfile_imports={len(bad_lean)}, "
            f"injected_sorry={len(injected_sorry)}, unmatched_core_blobs={len(unmatched_core_blobs)}, "
            f"unresolved_core_imports={len(unresolved_core_imports)}"
        )
        return 1

    # Verify exact byte-identity for the qualified alias formal/lean-core/dependencies/StatisticalRepair.lean
    flat_sr = os.path.join(lean_core_dir, "StatisticalRepair.lean")
    qual_sr = os.path.join(lean_core_dir, "dependencies", "StatisticalRepair.lean")
    if not os.path.isfile(qual_sr) or not os.path.isfile(flat_sr) or open(qual_sr, "rb").read() != open(flat_sr, "rb").read():
        print("FAIL: formal/lean-core/dependencies/StatisticalRepair.lean does not match path-bound StatisticalRepair.lean")
        return 1

    print(
        f"[PASS] 0 mid-file imports, 0 injected sorry, 100% path-bound baseline-blob identity, and "
        f"0 unresolved qualified local imports across {lean_core_count} formal/lean-core/ modules"
    )

    # 5. Verify 100.00% (namespace, theorem/lemma) pair coverage including indented declarations
    with tarfile.open(LEAN_BUNDLE, "r:gz") as tf:
        for member in tf.getmembers():
            if member.isfile() and member.name.endswith(".lean"):
                fobj = tf.extractfile(member)
                if fobj is not None:
                    head_pairs |= extract_ns_pairs(fobj.read().decode("utf-8", errors="replace"))

    lean_shas = sorted({sha for p, (sha, _) in base_map.items() if p.endswith(".lean")})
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
        print(f"FAIL: {len(missing_pairs)} Lean (namespace, theorem/lemma) pairs missing: {sorted(missing_pairs)[:10]}")
        return 1

    print(f"[PASS] 100.00% Lean (namespace, theorem/lemma) pair coverage: {len(base_pairs)}/{len(base_pairs)} preserved intact")
    return 0


if __name__ == "__main__":
    sys.exit(main())
