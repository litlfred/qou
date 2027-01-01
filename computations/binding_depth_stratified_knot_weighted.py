"""
binding_depth_stratified_knot_weighted.py — per-knot ideal-restricted
Wedderburn weight at low k (k=1, 2, 3) for the depth-stratified binding.

PER-DEPTH DIAGNOSIS (2026-05-19, see audit
docs/audits/2026-05-19-variance-per-depth-diagnosis.md):

The 1.82× variance on D/T/³He/⁴He via uniform Wedderburn weight
~w_λ = dim_q²(λ)/[n]_q! at all depths suggests the formula is
missing a per-knot enhancement at low k.

Per `plancherel-term-7-formulation` (retired; record docs/audits/2026-10-11-retired-label-records.md §E) §"Why universal at k≥4":
  "At low strata k ≤ 3 the restricted Frobenius integral
   ∫_{A_λ} ρ(β_K) · T factors through specific hyperbolic-knot
   ideals (e.g. 6_1 at k=3, the chirality channel)."

This script tests a "knot-magnitude-weighted" refinement:
  ~w_λ^{knot-weighted}(K) = |χ^λ(β_K)|^β · ~w_λ / Z(β, K)

with normalization Z(β, K) = Σ_{λ': depth=k} |χ^{λ'}(β_K)|^β · ~w_{λ'}
and exponent β ∈ {0, 1, 2}. β=0 recovers uniform.

The hypothesis: low-k strata should weight toward partitions where
the closure knot's Hecke character is large (the "support" of the
knot ideal), and away from partitions where it's small (negligible
chirality / curvature-rank contribution).

USAGE:
    python3 binding_depth_stratified_knot_weighted.py [BETA]
    BETA = 0  (uniform, baseline)
    BETA = 1  (|χ^λ|-weighted)
    BETA = 2  (|χ^λ|²-weighted)
    default: tests all three.

Ref: `plancherel-term-7-formulation` (retired; record docs/audits/2026-10-11-retired-label-records.md §E)
Ref: docs/audits/2026-05-19-variance-per-depth-diagnosis.md
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import mpmath as mp

from _precision import set_compute_dps, fmt
from witness_base import WitnessBuilder
from codata_constants import (
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
    M_E_MEV)
from mass_at_3A_proper import dim_q, qfac
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
# q is read as the 50-digit string and made an mpf at the working precision
# (bean qou-09lg). Both names used to be the Python float Q (17 digits), so
# dim_q and qfac returned float64 however high dps was set.


def _q0() -> mp.mpf:
    return mp.mpf(Q_50_DIGIT_STR)


B_AME = {
    "D":   AME_B_DEUTERON_MEV_VALIDATION,
    "T":   AME_B_TRITIUM_MEV_VALIDATION,
    "3He": AME_B_HE3_MEV_VALIDATION,
    "4He": AME_B_HE4_MEV_VALIDATION,
}

ZN = {_lab: _nuclide(_lab).zn for _lab in ("D", "T", "3He", "4He")}


def alpha_k(k: int) -> mp.mpf:
    """α_0 = α_1 = α_3 = 1; α_2 = z²; α_{k≥4} = m_e · 8G."""
    Q0 = _q0()
    z_mark = Q0**3 / (Q0**2 + 1)
    G = mp.catalan
    if k in (0, 1, 3):
        return mp.mpf(1)
    if k == 2:
        return z_mark ** 2
    return mp.mpf(str(M_E_MEV)) * 8 * G


def phi_k_knot_weighted(
    by_partition: list, n_strands: int, k: int, beta: float,
    closure_chi: list,  # χ^λ(β_K) for all λ — used for knot weight
) -> mp.mpf:
    """Φ_k with knot-magnitude-weighted ~w_λ at low k only.

    At low k (k ≤ 3): ~w_λ^{knot} = |χ^λ(β_K)|^β · ~w_λ / Z(β, K)
    At high k (k ≥ 4): uniform ~w_λ = dim_q²/[n]_q!

    Z(β, K) ensures Σ ~w_λ^{knot} = Σ ~w_λ within each depth k stratum
    (renormalisation, not absolute reweighting).
    """
    Q0_PROTON = _q0()
    qfact = qfac(n_strands, Q0_PROTON)
    closure_chi_map = {tuple(c["partition"]): mp.mpf(str(c["chi_lambda"]))
                       for c in closure_chi}

    is_low_k = k <= 3
    if is_low_k and beta > 0:
        Z_norm_uniform = mp.mpf(0)
        Z_norm_weighted = mp.mpf(0)
        for p in by_partition:
            shape = tuple(p["partition"])
            if len(shape) - 1 != k:
                continue
            dq = dim_q(shape, Q0_PROTON)
            w = mp.mpf(str(dq * dq)) / qfact
            Z_norm_uniform += w
            chi_K = mp.fabs(closure_chi_map.get(shape, mp.mpf(0)))
            Z_norm_weighted += w * (chi_K ** beta)
        if Z_norm_weighted < mp.mpf("1e-30"):
            renorm = mp.mpf(1)
        else:
            renorm = Z_norm_uniform / Z_norm_weighted
    else:
        renorm = mp.mpf(1)

    total = mp.mpf(0)
    for p in by_partition:
        shape = tuple(p["partition"])
        if len(shape) - 1 != k:
            continue
        chi = mp.mpf(str(p["chi_lambda"]))
        dq = dim_q(shape, Q0_PROTON)
        magnitude = mp.fabs(chi) * dq
        if magnitude < mp.mpf("1e-30"):
            continue
        w_base = mp.mpf(str(dq * dq)) / qfact
        if is_low_k and beta > 0:
            chi_K = mp.fabs(closure_chi_map.get(shape, mp.mpf(0)))
            w = w_base * (chi_K ** beta) * renorm
        else:
            w = w_base
        total += w * mp.log(magnitude)
    return total


def compute_atom_binding(atom: str, beta: float) -> dict:
    """Apply knot-weighted depth-stratified formula to atom (Z, N)."""
    Z, N = ZN[atom]
    A = Z + N
    n_strands = 3 * A
    w_path = HERE / f"atom-chi-rust-{atom.lower()}.witness.json"
    if not w_path.exists():
        return {"deferred": True}
    w = json.loads(w_path.read_text())
    atom_data = w["data"]["atom"]
    free_data = w["data"]["free"]

    # closure_chi = atom's chi (the closure of the atomic braid IS β_K)
    closure_chi = atom_data["by_partition"]

    delta_phi_total = mp.mpf(0)
    per_depth = {}
    for k in range(n_strands):
        phi_atom = phi_k_knot_weighted(
            atom_data["by_partition"], n_strands, k, beta, closure_chi)
        phi_free = phi_k_knot_weighted(
            free_data["by_partition"], n_strands, k, beta, closure_chi)
        delta = phi_free - phi_atom
        ak = alpha_k(k)
        contrib = ak * delta
        if mp.fabs(delta) > mp.mpf("1e-12"):
            per_depth[k] = {
                "alpha_k": fmt(ak), "delta_phi": fmt(delta),
                "contrib": fmt(contrib),
            }
        delta_phi_total += contrib

    return {
        "Z": Z, "N": N, "A": A, "n_strands": n_strands,
        "beta": beta,
        "per_depth": per_depth,
        "B_MeV": fmt(delta_phi_total),
        "B_pred_sign": "+" if delta_phi_total > 0 else "-",
        "canonical_status": "canonical-with-empirical-assignment",
    }


def main() -> int:
    set_compute_dps()
    builder = WitnessBuilder("binding-depth-stratified-knot-weighted")
    builder.set_description(
        "Per-knot ideal-restricted depth-stratified binding test. "
        "Replaces uniform Wedderburn weight ~w_λ at low k (≤3) with "
        "|χ^λ(β_K)|^β · ~w_λ / Z(β, K) for β ∈ {0, 1, 2}. β=0 "
        "recovers uniform; β=1, 2 test the per-knot enhancement "
        "hypothesis from prop:plancherel-term-7-formulation."
    )
    builder.add_parameter("m_e_CAL1_MeV", str(M_E_MEV))

    betas = [0.0, 1.0, 2.0]
    if len(sys.argv) >= 2:
        betas = [mp.mpf(sys.argv[1])]

    all_results = {}
    for beta in betas:
        print(f"\n=== β = {beta} ===")
        print(f"{'atom':<6} {'A':>3} {'B_MeV':>10} {'B_AME':>10} {'ratio':>8}")
        results = {}
        for atom in ("D", "T", "3He", "4He"):
            r = compute_atom_binding(atom, beta)
            if r.get("deferred"):
                continue
            B_pred = mp.mpf(r["B_MeV"])
            B_emp = B_AME[atom]
            ratio = B_pred / B_emp if B_emp > 0 else mp.mpf("nan")
            r["B_AME_MeV"] = fmt(B_emp)
            r["ratio_pred_over_AME"] = ratio
            results[atom] = r
            print(f"  {atom:<6} {r['A']:>3} "
                  f"{mp.nstr(B_pred, 6):>10s} {mp.nstr(B_emp, 6):>10s} "
                  f"{mp.nstr(ratio, 5):>8s}")

        ratios = [abs(r["ratio_pred_over_AME"]) for r in results.values()]
        rmin, rmax = (min(ratios), max(ratios)) if ratios else (0, 0)
        mom = rmax / rmin if rmin > 0 else mp.inf
        signs_correct = all(r["B_pred_sign"] == "+" for r in results.values())
        print(f"  max/min = {mp.nstr(mom, 6)}, signs +: {signs_correct}")
        all_results[f"beta_{beta}"] = {
            "per_atom": results,
            "max_over_min": mom,
            "all_signs_correct": signs_correct,
        }

    def _ser(o):
        if isinstance(o, mp.mpf):
            return fmt(o)
        if isinstance(o, dict):
            return {k: _ser(v) for k, v in o.items()}
        return o
    builder.add_data("per_beta", _ser(all_results))
    # Find best β by variance
    best_beta = min(
        all_results.keys(),
        key=lambda k: all_results[k]["max_over_min"]
        if all_results[k]["all_signs_correct"] else mp.inf)
    builder.add_data("best_beta", best_beta)
    builder.add_data("best_max_over_min",
                      fmt(all_results[best_beta]["max_over_min"]))
    print(f"\n  Best β: {best_beta} (max/min = "
          f"{mp.nstr(all_results[best_beta]["max_over_min"], 6)})")

    builder.add_assertion(
        "data_loaded", computed=B_AME["D"], expected=_NI.AME2020_B_H2_MEV,
        tolerance="1e-10", unit="B(D) MeV", source="AME 2020",
    )
    import q_parameter as _qp  # anchor of the q this run read (qou-po7i)
    _Q0_STAMP = {"q0Anchor": "muon" if _qp._anchor in ("ideal", "muon") else "proton",
                 "q0Value": _qp.Q_50_DIGIT_STR, "q0AnchorReason": "reads q through q_parameter"}
    builder.save(_Q0_STAMP)
    return 0


if __name__ == "__main__":
    sys.exit(main())
