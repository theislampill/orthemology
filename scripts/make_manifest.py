#!/usr/bin/env python3
"""Regenerate or verify docs/provenance/RELEASE-MANIFEST.sha256 over all git-tracked files
(the manifest itself excluded). Deterministic: sorted paths, LF lines.

Pass --check to verify that the committed manifest matches the tracked tree exactly
(zero missing, extra, or mismatched entries)."""
import hashlib
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MANIFEST = os.path.join(ROOT, "docs", "provenance", "RELEASE-MANIFEST.sha256")


def build_expected() -> tuple[list[str], str]:
    out = subprocess.run(["git", "ls-files"], cwd=ROOT, capture_output=True, text=True, check=True)
    paths = sorted(p for p in out.stdout.splitlines()
                   if p and p != "docs/provenance/RELEASE-MANIFEST.sha256")
    lines = []
    for p in paths:
        fp = os.path.join(ROOT, p)
        h = hashlib.sha256(open(fp, "rb").read()).hexdigest()
        lines.append("%s  %s" % (h, p))
    return lines, "\n".join(lines) + "\n"


def main() -> int:
    check_mode = "--check" in sys.argv[1:]
    lines, expected = build_expected()
    if check_mode:
        if not os.path.isfile(MANIFEST):
            print("FAIL: docs/provenance/RELEASE-MANIFEST.sha256 is missing")
            return 1
        actual = open(MANIFEST, "r", encoding="utf-8").read()
        if actual != expected:
            exp_map = dict(ln.split("  ", 1)[::-1] for ln in lines)
            act_map = {}
            for ln in actual.splitlines():
                if "  " in ln:
                    h, p = ln.split("  ", 1)
                    act_map[p] = h
            missing = sorted(set(exp_map) - set(act_map))
            extra = sorted(set(act_map) - set(exp_map))
            mismatched = sorted(p for p in set(exp_map) & set(act_map) if exp_map[p] != act_map[p])
            print(
                f"FAIL: RELEASE-MANIFEST.sha256 drift detected "
                f"(missing={len(missing)}, extra={len(extra)}, mismatched={len(mismatched)})"
            )
            return 1
        print(f"[PASS] docs/provenance/RELEASE-MANIFEST.sha256 matches all {len(lines)} tracked files")
        return 0

    with open(MANIFEST, "w", encoding="utf-8", newline="\n") as f:
        f.write(expected)
    print("wrote %d entries" % len(lines))
    return 0


if __name__ == "__main__":
    sys.exit(main())
