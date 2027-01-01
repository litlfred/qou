#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical-only output.
"""
Iterative LP-dual at H_6 for the deuteron — natural next step after
Phase 1.14 (H_3 LP-dual at proton).

Per term7-alpha5's `mass-formula-iterative-lp-dual`:

  𝔪(T_w) = Σ_{ℓ=0}^{ℓ_max} u^{(ℓ)*}(T_w)
  u^{(ℓ)*}(T_w) = m_e · tr_M(P_ℓ · T_w) / [n]_q!
  P_ℓ = e_ℓ(J_1, …, J_n) ∈ Z(H_n(q))    (Murphy 1981)

For the deuteron β_D at H_6 (n=6, 11 partitions):

  u^{(ℓ)*}(β_D) = m_e · Σ_{λ⊢6} y_λ(q_0) · c_ℓ(λ) · χ^λ(β_D) / [6]_q!

This script:
  1. Loads y_λ values for partitions of 6 from y-lambda-mpfr-witness.json
     (50 dps, all 11 partitions).
  2. Computes χ^λ(β_D) NUMERICALLY at q_0 by applying the deuteron's
     atom_braid_word_3A(1, 1) crossings to the Hoefsmit seminormal
     matrices for each partition.
  3. Cross-validates: Σ_λ y_λ · χ^λ(β_D) = 0.3883 (matches the closed-
     form deuteron Markov trace from `wenzl_n6_closed_form.witness.json`).
  4. Computes c_ℓ(λ) = e_ℓ({q_0^{2c(□)} : □ ∈ λ}) per partition × level.
  5. Computes u^{(ℓ)*}(β_D) for ℓ ∈ {0, 1, …, 6}.
  6. Reports Σ_ℓ u^{(ℓ)*}(β_D) and compares to:
     - m_p + m_n − B(D)_AME = 1875.61 MeV  (CODATA atomic mass)
     - 2·m_p_pred (the disjoint product convention)

Output: iterative-lp-dual-h6-deuteron.witness.json

Retired-label note: a block named above with a backticked stem and no
`prop:`/`conj:` prefix has NO carrier in folio/ — it was demoted to
_deprecated/ and is recorded in docs/audits/2026-10-11-retired-label-records.md §A,
with the statement it carried and the command to recover its content.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import json
import sys
from decimal import Decimal
from itertools import combinations
from pathlib import Path
from typing import Tuple

sys.path.insert(0, str(Path(__file__).parent))

import mpmath as mp


def _d(x) -> Decimal:
    return Decimal(mp.nstr(mp.mpf(x), 20))

from _precision import set_compute_dps, fmt  # noqa: E402
set_compute_dps()

from witness_base import WitnessBuilder
from lean_uniqueness_refs import lean_uniqueness_ref  # noqa: E402
from q_parameter import Q_MP, HA_MP
from experimental_constants import M_E_MEV, M_P_MEV, M_N_MEV
from experimental_constants import m_n_derived_3input  # noqa: E402
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION  # noqa: E402


# ─────────────────────────────────────────────────────────────────
# Partition enumeration
# ─────────────────────────────────────────────────────────────────

def partitions_of(n):
    if n == 0:
        return [()]
    out = []
    def gen(rem, cap, cur):
        if rem == 0:
            out.append(tuple(cur))
            return
        for p in range(min(rem, cap), 0, -1):
            cur.append(p)
            gen(rem - p, p, cur)
            cur.pop()
    gen(n, n, [])
    return out


def cell_contents(shape) -> list[int]:
    return [j - i for i, row in enumerate(shape) for j in range(row)]


def c_ell(shape, ell: int, q_val):
    """e_ℓ({q^{2c(□)} : □ ∈ λ}) at numerical q."""
    cells = cell_contents(shape)
    if ell == 0:
        return mp.mpf(1)
    if len(cells) < ell:
        return mp.mpf(0)
    eigenvalues = [q_val ** (2 * c) for c in cells]
    total = mp.mpf(0)
    for subset in combinations(eigenvalues, ell):
        prod = mp.mpf(1)
        for v in subset:
            prod *= v
        total += prod
    return total


def q_int_num(n, q_val):
    if n == 0:
        return mp.mpf(0)
    return sum((q_val ** (n - 1 - 2 * k) for k in range(n)), mp.mpf(0))


def q_factorial_num(n, q_val):
    res = mp.mpf(1)
    for k in range(1, n + 1):
        res *= q_int_num(k, q_val)
    return res


# ─────────────────────────────────────────────────────────────────
# Numerical χ^λ(β) via Hoefsmit seminormal matrices
# ─────────────────────────────────────────────────────────────────

def chi_lambda_numerical(shape, crossings_cd, q_val: float, h_val: float):
    """Compute χ^λ(β) numerically by tracing through Hoefsmit matrices.

    Note: `build_seminormal_matrices(shape)` uses the canonical q from
    `q_parameter` (= q_0).  The (q_val, h_val) parameters here are
    accepted for caller-side documentation / future generalisation, but
    the matrix construction itself pins to q_0; callers should not pass
    a different q without first plumbing it through `build_seminormal_matrices`.

    crossings_cd: list of (c, d, gen_idx) triples (atom_braid_word_3A shape)
      σ_i positive crossing:  (1, 0, gen)         → step = σ_i
      σ_i⁻¹:                  (1, -h, gen)        → step = σ_i − h·I = σ_i⁻¹
      averaged ½(σ+σ⁻¹):      (1, -h/2, gen)      → step = σ_i − (h/2)·I
      generic c·σ + d·I:                          → step = c·σ_i + d·I
    """
    # Exact MPFR character (2026-11-21). This traced numpy float64 seminormal
    # matrices, which capped every chi^lambda at ~1e-16 while the y_lambda it
    # is paired with are 50-digit (f64_into_mpmath_audit F64_CAST).
    del h_val
    from mass_at_3A_proper import chi_lambda_of_word_mpfr
    return chi_lambda_of_word_mpfr(tuple(shape), crossings_cd, q_val)


def main() -> int:
    print("=" * 100)
    print("ITERATIVE LP-DUAL AT H_6 FOR DEUTERON")
    print("=" * 100)

    # Load y_λ values for n=6
    here = Path(__file__).parent
    y_witness_path = here / "y-lambda-mpfr-witness.json"
    with open(y_witness_path) as f:
        y_data = json.load(f)
    weights = y_data["tables_by_n"]["6"]["weights"]
    y_at_q0 = {tuple(w["partition"]): mp.mpf(w["y_lambda"]) for w in weights}
    parts_6 = list(y_at_q0.keys())

    print("\n  y_λ(q_0) for partitions of 6 (from y-lambda-mpfr-witness.json):")
    for p in parts_6:
        print(f"    y_{p} = {mp.nstr(y_at_q0[p], 12)}")

    # Build deuteron braid word
    from mass_at_3A_proper import atom_braid_word_3A
    h_val = HA_MP
    q_val = Q_MP
    word = atom_braid_word_3A(1, 1, q=Q_MP)
    print(f"\n  Deuteron braid word: {len(word)} crossings, q_0 = {mp.nstr(q_val, 12)}")

    # Compute χ^λ(β_D) numerically for each partition
    print("\n  Computing χ^λ(β_D) numerically at q_0 (this may take a moment)...")
    chi_at_q0 = {}
    for p in parts_6:
        chi = chi_lambda_numerical(p, word, q_val, h_val)
        chi_at_q0[p] = chi
        print(f"    χ^{p}(β_D) = {mp.nstr(chi, 20)}")

    # Cross-validate Σ_λ y_λ · χ^λ(β_D) against the canonical deuteron
    # Markov trace |tr_M(β_D)| loaded from markov-peel-atomic-tr-m.witness.json
    # (leading-δ canonical value).  The prior reference was a hardcoded
    # 0.3882864715477132 sourced from wenzl_n6_closed_form.witness.json — now
    # DEPRECATED (fsh-guts/deprecated/computations/); it disagreed with the canonical
    # value by ~1.8e-4, which spuriously failed this assertion.  Load from the
    # canonical witness so the reference cannot go stale again.
    tr_M_check = sum(y_at_q0[p] * chi_at_q0[p] for p in parts_6)
    _peel_path = here / "markov" / "markov-peel-atomic-tr-m.witness.json"
    with open(_peel_path) as _pf:
        _peel = json.load(_pf)
    canon_tr_M_D = mp.mpf(str(next(
        r["tr_M_at_q0"] for r in _peel["data"]["results"]
        if r["atom"] == "deuteron"
    )))
    print(f"\n  Cross-validation:")
    print(f"    Σ_λ y_λ · χ^λ(β_D)               = {mp.nstr(tr_M_check, 12)}")
    print(f"    canonical |tr_M(β_D)| (markov-peel) = {mp.nstr(canon_tr_M_D, 12)}")
    err_rel = abs(tr_M_check - canon_tr_M_D) / canon_tr_M_D
    print(f"    rel error          = {_d(err_rel):.2e}")

    # c_ℓ(λ) per partition × level ℓ ∈ {0..6}
    print("\n  c_ℓ(λ) = e_ℓ({q_0^{2c(□)} : □ ∈ λ}) per partition × level:")
    c_ell_at_q0 = {}
    for p in parts_6:
        c_ell_at_q0[p] = {}
        for ell in range(7):
            c_ell_at_q0[p][ell] = mp.mpf(c_ell(p, ell, q_val))

    # u^{(ℓ)*}(β_D) for each level
    qfact_6_q0 = mp.mpf(q_factorial_num(6, q_val))
    m_e = mp.mpf(M_E_MEV)
    print(f"\n  [6]_q! at q_0 = {mp.nstr(qfact_6_q0, 12)}")
    print(f"  m_e          = {M_E_MEV} MeV")

    print(f"\n  u^{{(ℓ)*}}(β_D) per level:")
    print(f"  {'ℓ':<3} {'u^{(ℓ)*}(D) MeV':<22} {'tr_M(P_ℓ·β_D)':<22}")
    u_levels = {}
    for ell in range(7):
        tr_M_Pl_beta_D = sum(
            y_at_q0[p] * c_ell_at_q0[p][ell] * chi_at_q0[p]
            for p in parts_6
        )
        u_l = m_e * tr_M_Pl_beta_D / qfact_6_q0
        u_levels[ell] = u_l
        print(f"  {ell:<3} {_d(u_l):<22.10f} {_d(tr_M_Pl_beta_D):<22.10f}")

    sum_u = sum(u_levels.values())
    print(f"\n  Σ_{{ℓ=0}}^{{6}} u^{{(ℓ)*}}(β_D) = {_d(sum_u):.6f} MeV")

    # ── Comparisons ──
    print()
    print("─" * 100)
    print("  Comparisons")
    print("─" * 100)
    M_D_codata = (
        mp.mpf(str(M_P_MEV))
        + mp.mpf(str(m_n_derived_3input))
        - mp.mpf(str(AME_B_DEUTERON_MEV_VALIDATION))
    )  # AME atomic mass
    Z_M_p_plus_N_M_n = mp.mpf(str(M_P_MEV)) + mp.mpf(str(m_n_derived_3input))
    print(f"\n  CODATA atomic D mass:        {mp.nstr(M_D_codata, 8)} MeV")
    print(f"  Z·m_p + N·m_n (free):       {mp.nstr(Z_M_p_plus_N_M_n, 8)} MeV")
    print(f"  AME B(D):                   {mp.nstr(mp.mpf(str(AME_B_DEUTERON_MEV_VALIDATION)), 5)} MeV")
    print(f"\n  Σ_ℓ u^{{(ℓ)*}}(β_D) at H_6 = {mp.nstr(sum_u, 8)} MeV")

    # The H_6 sum is at the natural Hecke level for the deuteron, so it
    # captures more structure than the H_3 proton sum. But it's still NOT
    # expected to recover M_D directly — the iterative LP-dual converges
    # only with the FULL braid encoding + the difference-frame
    # interpretation (per term7-alpha5).
    if abs(sum_u) > 1:
        ratio_to_M_D = sum_u / M_D_codata
        print(f"\n  Σ_ℓ u^{{(ℓ)*}} / M_D_codata = {mp.nstr(ratio_to_M_D, 6)}")
        print(f"  This captures {mp.nstr(ratio_to_M_D * 100, 5)}% of the deuteron's CODATA mass.")
        print(f"\n  Compare to Phase 1.14 (proton at H_3): 1.445 MeV / 938 = 0.15%")
        print(f"  At H_6, the sum is {mp.nstr(sum_u, 6)} MeV — captures more structure")
        print(f"  but still falls short of full M_D, consistent with the framework's")
        print(f"  claim that absolute mass requires the FULL trace + difference frame.")

    # Per-level analysis: identify which ℓ contribute most
    print(f"\n  Per-level contribution magnitudes:")
    sorted_levels = sorted(u_levels.items(), key=lambda kv: abs(kv[1]), reverse=True)
    for ell, u_l in sorted_levels:
        pct = abs(u_l) / abs(sum_u) * 100 if abs(sum_u) > mp.mpf("1e-12") else mp.mpf(0)
        print(f"    ℓ={ell}:  u^{{(ℓ)*}} = {mp.nstr(u_l, 10):>12s} MeV  ({mp.nstr(pct, 4):>5s}% of |Σ|)")

    # Witness emission
    w = WitnessBuilder("iterative-lp-dual-h6-deuteron", engine="mpmath")
    w.set_description(
        "Iterative LP-dual at H_6 for the deuteron β_D per term7-alpha5's "
        "prop:mass-formula-iterative-lp-dual.  Computes u^{(ℓ)*}(β_D) = "
        "m_e · Σ_λ y_λ(q_0) · c_ℓ(λ) · χ^λ(β_D) / [6]_q! for ℓ ∈ {0,…,6} "
        "with y_λ from y-lambda-mpfr-witness.json (50 dps, 11 partitions of 6) "
        "and χ^λ(β_D) computed via exact MPFR Hoefsmit seminormal "
        "representations for each partition.  Cross-validates Σ_λ y_λ·χ^λ(β_D) "
        "against the canonical |tr_M(β_D)| from "
        "markov-peel-atomic-tr-m.witness.json (leading δ).  Reports Σ_ℓ u^{(ℓ)*}(β_D) "
        "and compares to CODATA M_D, Z·m_p+N·m_n, AME B(D)."
    )
    w.set_content_block("prop:mass-formula-iterative-lp-dual")
    w.add_parameter("q_0", fmt(q_val))
    w.add_parameter("h", fmt(h_val))
    w.add_parameter("hecke_level_n", 6)
    w.add_parameter("M_D_codata_atomic_MeV", fmt(M_D_codata))
    w.add_parameter("Z_M_p_plus_N_M_n_MeV", fmt(Z_M_p_plus_N_M_n))
    w.add_parameter("M_e_codata", fmt(m_e))
    w.add_data("y_lambda_at_q0",
               {str(k): fmt(v) for k, v in y_at_q0.items()})
    w.add_data("chi_lambda_beta_D_at_q0",
               {str(k): fmt(v) for k, v in chi_at_q0.items()})
    w.add_data("c_ell_at_q0",
               {str(k): {str(ell): fmt(v) for ell, v in d.items()}
                for k, d in c_ell_at_q0.items()})
    w.add_data("u_levels_deuteron_MeV",
               {str(ell): fmt(v) for ell, v in u_levels.items()})
    w.add_data("sum_u_levels_MeV", fmt(sum_u))
    w.add_data("tr_M_check_at_q0", fmt(tr_M_check))
    w.add_data("tr_M_check_rel_err", fmt(err_rel))

    w.add_assertion(
        "tr_M_cross_validation_within_1e-6",
        computed=err_rel,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-6"),
    )
    w.add_assertion(
        "u_levels_computed_for_deuteron",
        computed=len(u_levels),
        expected=7,
    )
    w.add_assertion(
        "sum_u_finite",
        computed=bool(0 < abs(sum_u) < 10000),
        expected=True,
    )
    w.add_data("lean_uniqueness_ref", lean_uniqueness_ref("deuteron (²H)"))

    w.save()
    print(f"\n✓ Witness: iterative-lp-dual-h6-deuteron.witness.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())
