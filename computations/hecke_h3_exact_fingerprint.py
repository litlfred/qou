#!/usr/bin/env python3
# polynomial_q_not_applicable: exact Laurent polynomials in an indeterminate q; no numeric q.
"""
Exact fingerprint of a B_3 braid word: its image in the Iwahori–Hecke
algebra H_3 over Z[q, q⁻¹], written in the T_w basis (w ∈ S_3).

Normalisation matches `r5_full_canonical_knot_solver.hoefsmit_h3_blocks`:
T_i² = (q − q⁻¹) T_i + 1 (eigenvalues q, −q⁻¹), T_i⁻¹ = T_i − (q − q⁻¹).

Two words have equal fingerprints iff they have the same image in
H_3(Z[q^±1]); that is a complete invariant of the generic Hecke image,
computed with integer arithmetic only.  It is offered as an exact
drop-in for `chi_fingerprint` (q₀ numerics rounded to 8 decimals) in
`klr_canonical_basis_filter`; `compare_with_current_filter` checks that
the two give the same classes before anything is switched.

@module computations/hecke_h3_exact_fingerprint
"""
from __future__ import annotations

from typing import Sequence

# S_3 elements as reduced words in s1, s2
S3 = ((), (1,), (2,), (1, 2), (2, 1), (1, 2, 1))
_PERM = {}


def _perm(word):
    p = [0, 1, 2]
    for s in word:
        p[s - 1], p[s] = p[s], p[s - 1]
    return tuple(p)


for w in S3:
    _PERM[_perm(w)] = w


def _mul_s(w, s):
    """(w·s as reduced word, length went up?)."""
    ws = _PERM[_perm(w + (s,))]
    return ws, len(ws) > len(w)


def _padd(a: dict, b: dict, k: int = 1, shift: int = 0):
    for e, c in b.items():
        a[e + shift] = a.get(e + shift, 0) + k * c
        if a[e + shift] == 0:
            del a[e + shift]


def right_mul_T(x: dict, s: int, inverse: bool = False) -> dict:
    """x · T_s (or x · T_s⁻¹); x = {w: {exp: int}}."""
    out: dict = {}
    for w, poly in x.items():
        ws, up = _mul_s(w, s)
        if up:
            _padd(out.setdefault(ws, {}), poly)
        else:                                   # T_w T_s = T_{ws} + (q − q⁻¹) T_w
            _padd(out.setdefault(ws, {}), poly)
            _padd(out.setdefault(w, {}), poly, 1, 1)
            _padd(out.setdefault(w, {}), poly, -1, -1)
        if inverse:                             # T_s⁻¹ = T_s − (q − q⁻¹)
            _padd(out.setdefault(w, {}), poly, -1, 1)
            _padd(out.setdefault(w, {}), poly, 1, -1)
    return {w: p for w, p in out.items() if p}


def hecke_image(word: Sequence[int]) -> dict:
    x = {(): {0: 1}}
    for g in word:
        x = right_mul_T(x, abs(g), inverse=g < 0)
    return x


def exact_fingerprint(word: Sequence[int]) -> tuple:
    img = hecke_image(word)
    return tuple((w, tuple(sorted(img[w].items()))) for w in S3 if w in img)


def compare_with_current_filter(L_max: int = 8) -> dict:
    """Partition the filter's candidate words by both fingerprints and
    compare the partitions (not just the counts)."""
    import time

    import r5_full_canonical_knot_solver as r5

    words = list(r5.enumerate_b3_words(L_max))
    blocks = r5.hoefsmit_h3_blocks(r5.Q0)

    t0 = time.perf_counter_ns()
    cur = {w: r5.chi_fingerprint(r5.evaluate_b3_braid(w, r5.Q0, blocks=blocks)) for w in words}
    cem_cur = r5.build_cemetery_for_b3(L_max, r5.Q0)
    t1 = time.perf_counter_ns()
    exa = {w: exact_fingerprint(w) for w in words}
    cem_exa = {exact_fingerprint(())} | {exact_fingerprint((g,) * k)
                                         for g in r5.B3_LETTERS for k in range(1, L_max + 1)}
    t2 = time.perf_counter_ns()

    def classes(fp, cem):
        cls: dict = {}
        for w in words:
            if fp[w] in cem:
                continue
            cls.setdefault(fp[w], []).append(w)
        return {frozenset(v) for v in cls.values()}

    c_cur, c_exa = classes(cur, cem_cur), classes(exa, cem_exa)
    killed_cur = {w for w in words if cur[w] in cem_cur}
    killed_exa = {w for w in words if exa[w] in cem_exa}
    return {
        "L_max": L_max,
        "n_words": len(words),
        "n_classes_current": len(c_cur),
        "n_classes_exact": len(c_exa),
        "same_partition": c_cur == c_exa,
        "same_cemetery_kills": killed_cur == killed_exa,
        "n_cemetery_killed": len(killed_cur),
        "ns_current": t1 - t0,
        "ns_exact": t2 - t1,
    }


if __name__ == "__main__":
    import json
    import sys
    # sanity: braid relation and quadratic relation hold exactly
    assert exact_fingerprint((1, 2, 1)) == exact_fingerprint((2, 1, 2))
    assert exact_fingerprint((1, -1)) == exact_fingerprint(())
    assert exact_fingerprint((2, -2, 1)) == exact_fingerprint((1,))
    Ls = [int(a) for a in sys.argv[1:] if a.isdigit()] or [6]
    res = [compare_with_current_filter(L) for L in Ls]
    print(json.dumps(res, indent=1))
    if "--witness" in sys.argv:
        from pathlib import Path
        for r in res:
            r.pop("ns_current", None)
            r.pop("ns_exact", None)
        out = Path(__file__).resolve().parent / "hecke-h3-exact-fingerprint.witness.json"
        for _anc in Path(__file__).resolve().parents:
            if (_anc / "tools" / "qou-substrate" / "python").is_dir():
                if str(_anc / "tools" / "qou-substrate" / "python") not in sys.path:
                    sys.path.insert(0, str(_anc / "tools" / "qou-substrate" / "python"))
                break
        from qou_substrate.witness import WitnessBuilder as _WB
        _payload = {
            "module": "computations/hecke_h3_exact_fingerprint.py",
            "compares": "computations/r5_full_canonical_knot_solver.chi_fingerprint (q0, 8 decimals)",
            "arithmetic": "exact integers (Laurent coefficients)",
            # the exact fingerprint is q-free; the comparison evaluates the current
            # filter at r5's q0 (proton anchor), so the witness carries that anchor
            "q0Anchor": "proton",
            "q0Value": __import__("mpmath").nstr(__import__("r5_full_canonical_knot_solver").Q0, 50),
            "results": res,
        }
        _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine=None, q0_anchor="proton")
        out.write_text(json.dumps(_payload, indent=1) + "\n")
        print("wrote", out)
