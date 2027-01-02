"""Ruled ¹⁴C braid word: closure components, writhe, linking numbers, Z-dependence.

Integers only. Preregistration: preregistration.md (same directory).
Letters are (generator index i, sign ±1) meaning σ_i^{±1}; σ_i crosses positions i, i+1.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json
import sys
from pathlib import Path


def V(s):
    return [(s, 1), (s + 1, -1)]


def ruled_atom_word(A, Z):
    """Ruled chain word on 3A strands. Z is accepted and, by the rulings, unused."""
    del Z
    w = []
    for k in range(A):
        w += V(3 * k) * 3
    for k in range(A - 1):
        w += V(3 * k + 2) * 3
    return w


def analyse(w, n):
    pos = list(range(n))  # pos[p] = strand currently at position p
    link = {}
    writhe = 0
    for i, e in w:
        a, b = pos[i], pos[i + 1]
        writhe += e
        key = (min(a, b), max(a, b))
        link[key] = link.get(key, 0) + e
        pos[i], pos[i + 1] = b, a
    perm_identity = pos == list(range(n))
    # components of the closure = cycles of the permutation
    seen, comps = set(), 0
    for s in range(n):
        if s not in seen:
            comps += 1
            t = s
            while t not in seen:
                seen.add(t)
                t = pos[t]
    nonzero_lk = {k: v // 2 for k, v in link.items() if v != 0}
    odd = [k for k, v in link.items() if v % 2]
    return {
        "strands": n,
        "crossings": len(w),
        "writhe": writhe,
        "permutation_identity": perm_identity,
        "components": comps,
        "pairs_that_cross": len(link),
        "nonzero_linking_numbers": {f"{a}-{b}": v for (a, b), v in nonzero_lk.items()},
        "odd_crossing_sums": len(odd),
    }


def main():
    A = 14
    words = {Z: ruled_atom_word(A, Z) for Z in (6, 7, 8)}
    same = words[6] == words[7] == words[8]
    r = analyse(words[6], 3 * A)
    checks = {
        "E1_identity_42_components": r["permutation_identity"] and r["components"] == 42,
        "E2_writhe_0": r["writhe"] == 0,
        "E2_all_linking_0": not r["nonzero_linking_numbers"] and r["odd_crossing_sums"] == 0,
        "E3_word_independent_of_Z": same,
        "length_162": r["crossings"] == 162,
    }
    out = {"q0Anchor": "independent",
           "q0AnchorReason": "integer braid combinatorics only; no q, no trace, no q0 read",
           "A": A, "isobars_Z": [6, 7, 8], "result": r, "checks": checks,
           "word_14C": [[i, e] for i, e in words[6]]}
    for k, v in checks.items():
        print(f"{'PASS' if v else 'FAIL'}  {k}")
    print(json.dumps({k: v for k, v in r.items()}, indent=1))
    Path(__file__).with_name("ruled-atom-word-14c.witness.json").write_text(
        json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine=None, q0_anchor=False), indent=1) + "\n")
    sys.exit(0 if all(checks.values()) else 1)


if __name__ == "__main__":
    main()
