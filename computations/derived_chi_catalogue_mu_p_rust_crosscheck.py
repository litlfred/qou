#!/usr/bin/env python3
"""derived_chi_catalogue_mu_p_rust_crosscheck.py — port gate for the μ_p kernel.

Bean `qou-bi43`. Cross-checks the Rust kernel
`pyhecke_native.chi_mu_p_contributions_exact` (hecke-engine
`seminormal_exact::chi_mu_p_contributions_exact`, one FFI call per
(shape, split word), exact `BigRational` at a rational q) against the
pure-sympy reference `chi_lambda_mu_p_contributions` in
`derived_chi_catalogue_matrix_m.py`, on the split words that file's
Tests 5-7 use:

  * Test 5:  n = 6, β = σ_1σ_2 · σ_3 · σ_4σ_5
  * Test 6:  the production deuteron word atom_braid_word_3A(1, 1), 23 crossings
  * Test 7:  n = 9, β = σ_1σ_2 · σ_3 · σ_4…σ_8

For each case and each partition with dim V_λ ≤ MAX_DIM_PY, every μ_p
contribution must agree EXACTLY (equal rationals) at each evaluation point:
the substrate q₀ as the exact rational of Q_50_DIGIT_STR, plus small
rationals. The two sides use differently normalised natural seminormal
forms; they differ by one global diagonal similarity, and a trace of a
product of diagonal sub-blocks is invariant under it, so exact agreement is
the expected outcome, not a coincidence.

Agreement at more than (degree + 1) distinct points would make the
Laurent-polynomial identity a proof; this gate checks equality at the
listed points only and does not claim that.

Precision: exact rationals end to end. No float, no mpmath arithmetic on
the compared values.
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import _path_bridge  # noqa: E402, F401

import sympy as sp  # noqa: E402

from derived_chi_catalogue_matrix_m import (  # noqa: E402
    _shape_partitions_of,
    _word_for_braid_word_3a,
    chi_lambda_mu_p_contributions,
    standard_young_tableaux,
)
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

MAX_DIM_PY = 9
POINTS = [
    ("q0", sp.Rational(Q_50_DIGIT_STR)),
    ("3/2", sp.Rational(3, 2)),
    ("7/5", sp.Rational(7, 5)),
]


def _cases() -> list[tuple[str, int, list, int, list, int]]:
    cases = [("test5_n6", 6, [(1, 1), (1, 2)], 1, [(1, 4), (1, 5)], 3)]
    _, deut = _word_for_braid_word_3a(1, 1)
    left = [t for t in deut if t[1] <= 2]
    bridge = [t for t in deut if t[1] == 3]
    right = [t for t in deut if t[1] >= 4]
    assert left + bridge + right == deut and bridge == [(1, 3)]
    cases.append(("test6_deuteron_23", 6, left, 1, right, 3))
    a3 = [(1, g) for g in range(1, 9)]
    cases.append(("test7_a3_n9", 9, [t for t in a3 if t[1] <= 2], 1,
                  [t for t in a3 if t[1] >= 4], 3))
    return cases


def main() -> int:
    import pyhecke_native as ph

    if not hasattr(ph, "chi_mu_p_contributions_exact"):
        print("pyhecke_native has no chi_mu_p_contributions_exact; build "
              "crates/pyhecke-native >= 0.10.0 with maturin.")
        return 2
    q_sym = sp.Symbol("q", positive=True)
    wb = WitnessBuilder("derived-chi-catalogue-mu-p-rust-crosscheck", engine="python")
    wb.set_description(
        "Port gate for the Rust mu_p kernel (bean qou-bi43): "
        "pyhecke_native.chi_mu_p_contributions_exact vs the sympy "
        "chi_lambda_mu_p_contributions, per mu_p, exact rational equality at "
        "q0 and two small rationals, on the Test 5-7 split words."
    )
    records: list[dict] = []
    t_py = t_rs = 0.0
    for name, n, left, sign, right, k in _cases():
        print(f"\n{name}: n={n}, |left|={len(left)}, |right|={len(right)}")
        for shape in _shape_partitions_of(n):
            dim = len(standard_young_tableaux(shape))
            if dim > MAX_DIM_PY:
                continue
            t0 = time.perf_counter()
            ref = chi_lambda_mu_p_contributions(shape, left, sign, right, k, q_sym)
            t_py += time.perf_counter() - t0
            ok_all = True
            for pname, qv in POINTS:
                t0 = time.perf_counter()
                rs = ph.chi_mu_p_contributions_exact(
                    list(shape), left, sign, right, k, str(qv.p), str(qv.q))
                t_rs += time.perf_counter() - t0
                rs_d = {tuple(mu): sp.Rational(v) for mu, v in rs}
                py_d = {tuple(mu): sp.Rational(sp.cancel(e.subs(q_sym, qv)))
                        for mu, e in ref.items()}
                ok = rs_d == py_d
                ok_all &= ok
                records.append({"case": name, "shape": list(shape), "dim": dim,
                                "point": pname, "n_mu_p": len(rs_d), "equal": ok})
            print(f"  {'ok ' if ok_all else 'BAD'} λ={list(shape)} dim={dim} "
                  f"μ_p blocks={len(ref)}")
    n_eq = sum(r["equal"] for r in records)
    print(f"\nexact per-mu_p agreement: {n_eq}/{len(records)} "
          f"(sympy {t_py:.1f}s symbolic, Rust {t_rs:.2f}s over {len(POINTS)} points)")
    wb.add_assertion(
        "rust_mu_p_contributions_equal_sympy_reference",
        computed=(n_eq == len(records)),
        expected=True,
        source="Every mu_p contribution from the Rust kernel equals the sympy "
               "reference evaluated at the same exact rational q, for every "
               "case, shape (dim <= 9) and evaluation point.",
    )
    wb.add_data("max_dim_pure_python", MAX_DIM_PY)
    wb.add_data("points", [[p, str(v)] for p, v in POINTS])
    wb.add_data("n_checks", len(records))
    wb.add_data("n_equal", n_eq)
    wb.add_data("records", records)
    out = wb.save(extra={"q0Anchor": "proton"})
    print(f"witness: {out.name}")
    return 0 if n_eq == len(records) else 1


if __name__ == "__main__":
    sys.exit(main())
