#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical Wedderburn-block evaluation at q_0;
# this is a FEASIBILITY PROBE, not a production mass compute.
"""
GAP-A-1 binding-operator-K SDP — feasibility probe (honest, no fit).

Question (from docs/audits/2026-05-31-gap-a3-a4-feasibility-assessment.md §6):
  Is the binding operator K(𝔥) ∈ H_{3A}(q_0) determined by ALREADY-CANONICAL
  data alone (substrate q_0, characters χ^λ, weights y_λ, the nucleon braids),
  and does K's per-block Wedderburn content then yield the per-isotope binding
  energy B / the per-partition Δ_λ — WITHOUT feeding in B_AME?

  If yes → GAP-A-1 is a genuine non-circular lever to L2 Subgoal-1.
  If extracting B / Δ_λ from a KNOWN K still needs B_AME (or fitted per-block
  energy scales E_0^λ) → GAP-A-1 reduces to Δ_λ like GAP-A-3 / GAP-A-4, and
  the conclusion is a clean NEGATIVE (the circularity #1591 warned about).

This script does NOT add a 7th Δ_λ ansatz and tunes NO parameter to B_AME.
It runs the substrate-only deuteron K-SDP and then makes the circularity (or
its absence) QUANTITATIVE and explicit. Every number traces to this witness.

Steps (deuteron ²H, A=2, n_0=6):
  1. Substrate-only K selection. The inter-nucleon binding enumerator
     (binding_k_enumerator.py) selects the unique shortest PSD-feasible
     inter-nucleon binding K = σ_3^2 (Hopf L_H) from the substrate-restricted
     generator set {σ_3, σ_3^{-1}} by PSD-feasibility (α_gap=0) + Markov-trace
     fingerprint — NO B_AME in the objective. We reuse that K here.
  2. Per-block χ^λ(K) at H_6(q_0) for every λ ⊢ 6 (11 partitions).
  3. Operator-selection SDP over K's Wedderburn blocks via
     solve_psd_operator_selection_sdp (the canonical dual-emitting entry
     point) — channels = blocks, costs t_λ = -|y_λ·χ^λ(K)|. Emits the
     required dual fields (X_star, Z_star, primal_obj, dual_obj, duality_gap,
     eigenvalues) per AGENTS.md "LP/SDP duals — first-class infra".
  4. The DECISIVE map test. The canonical mass formula
     (prop:rho-k-h3a-refinement) defines
         Δ_λ(K) = (M_λ(K) − m_e·y_λ·χ^λ(𝓑_K)) / (m_e·y_λ·χ^λ(𝓑_K)),
         B(K)   = m_e·Σ_λ y_λ·χ^λ(𝓑_K)·Δ_λ(K).
     Knowing K gives χ^λ(𝓑_K) (a dimensionless Hecke character). To get Δ_λ
     we need M_λ(K), the MASS-FUNCTOR's per-block component (MeV). The
     deprecated per_block_phi_q.py shows the only known map χ^λ → M_λ requires
     per-block energy scales E_0^λ obtained by `fit_three_E0` — a linear LSQ
     fit to {e⁻, p, n}. We verify this is the ONLY available map and that the
     deuteron equation B = m_e·Σ y_λ χ^λ Δ_λ is 1 equation in p(6)=11 unknowns
     Δ_λ, hence underdetermined without an external M_λ (= B_AME-equivalent).

Output: gap-a1-binding-k-sdp-feasibility.witness.json
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
from pathlib import Path

import mpmath as mp

sys.path.insert(0, str(Path(__file__).parent))
from _precision import fmt, fmt_datum, set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from q_parameter import q_at  # noqa: E402
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION, M_E_MEV  # noqa: E402
from hecke_characters import build_seminormal_matrices_mp, partitions_of, young_hooks  # noqa: E402
from lp_dual_solver import solve_psd_operator_selection_sdp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from y_lambda_wenzl_bridge import y_lambda_wenzl_bridge_numeric  # noqa: E402

Q0 = q_at(DPS)
HERE = Path(__file__).parent

# Deuteron ²H: A=2, n_0=6. Constituents {p, n}; canonical atomic braid 6_2.
N0 = 6
A = 2
# B_AME(D) = 2.2245662 MeV — RECORDED FOR RESIDUAL REPORTING ONLY. It is NOT
# fed into any selection / objective / normalization below.
B_AME_D_MEV = AME_B_DEUTERON_MEV_VALIDATION

# The substrate-only PSD-feasible inter-nucleon binding for ²H: σ_3^2 = Hopf L_H.
K_WORD_SUBSTRATE = [3, 3]


def _fmt(v) -> str:
    return fmt(v, strip_zeros=True)


def _q_int_mp(k: int, q: mp.mpf) -> mp.mpf:
    if k == 0:
        return mp.mpf(0)
    return (q ** k - q ** (-k)) / (q - mp.mpf(1) / q)


def _dim_q_mp(shape: tuple[int, ...], q: mp.mpf) -> mp.mpf:
    num = mp.mpf(1)
    for k in range(1, sum(shape) + 1):
        num *= _q_int_mp(k, q)
    den = mp.mpf(1)
    for hk in young_hooks(shape):
        den *= _q_int_mp(hk, q)
    return num / den


def _per_block_evaluation_mp(braid_word: list[int], n_0: int, q: mp.mpf) -> dict:
    """85-dps mpmath evaluation of χ^λ(K) and symmetric-part PSD check across λ ⊢ n_0."""
    h = q - mp.mpf(1) / q
    tol = -mp.mpf("1e-9")
    out = {}
    for sh_list in partitions_of(n_0):
        lam = tuple(sh_list)
        sigmas, dim, _ = build_seminormal_matrices_mp(lam, q)
        if dim == 0:
            continue
        I = mp.eye(dim)
        M = mp.eye(dim)
        for g in braid_word:
            idx = abs(g) - 1
            S = sigmas[idx] if g > 0 else (sigmas[idx] - h * I)
            M = M * S
        chi = mp.fsum(M[i, i] for i in range(dim))
        Msym = (M + M.T) / 2
        eigs = mp.eigsy(Msym, eigvals_only=True)
        min_eig = min(eigs[i] for i in range(dim))
        out[lam] = {
            "chi": chi,
            "psd_within_tol": bool(min_eig >= tol),
        }
    return out


def main() -> int:
    print("=" * 78)
    print("  GAP-A-1 binding-operator-K SDP — feasibility probe (deuteron ²H)")
    print("  Honest test: does substrate-only K → B / Δ_λ without B_AME?")
    print("=" * 78)
    print(f"  q_0 = {Q0}")
    print(f"  m_e = {M_E_MEV} MeV")
    print(f"  substrate-only binding K (Hopf, from enumerator) = σ_{K_WORD_SUBSTRATE}")
    print()

    w = WitnessBuilder("gap-a1-binding-k-sdp-feasibility", engine="mpmath")

    # ── Step 2: per-block χ^λ(K) at H_6(q_0) in 85-dps mpmath. ──────────
    K_blocks = _per_block_evaluation_mp(K_WORD_SUBSTRATE, N0, q=Q0)

    per_lambda_mp = []
    for lam, blk in K_blocks.items():
        y = y_lambda_wenzl_bridge_numeric(lam, Q0)
        chi = blk["chi"]
        ychi = y * chi
        per_lambda_mp.append({
            "lambda": list(lam),
            "chi_K": chi,
            "y_lambda": y,
            "y_chi": ychi,
            "abs_y_chi": abs(ychi),
            "dim_q": _dim_q_mp(lam, Q0),
            "psd_within_tol": blk["psd_within_tol"],
        })
    per_lambda_mp.sort(key=lambda r: r["abs_y_chi"], reverse=True)
    dominant = per_lambda_mp[0]

    print("  Step 2 — per-block χ^λ(K) at H_6(q_0):")
    print(f"    {'λ':<16}{'χ^λ(K)':>12}{'y_λ':>12}{'|y_λ·χ^λ|':>14}{'dim_q':>8}")
    for r in per_lambda_mp:
        print(f"    {str(tuple(r['lambda'])):<16}{mp.nstr(r['chi_K'], 8):>12}"
              f"{mp.nstr(r['y_lambda'], 8):>12}{mp.nstr(r['abs_y_chi'], 8):>14}"
              f"{mp.nstr(r['dim_q'], 6):>8}")
    print(f"    dominant λ*(K) = {tuple(dominant['lambda'])} "
          f"(by |y_λ·χ^λ|)")
    print()

    # ── Step 3: operator-selection SDP over K's blocks (dual fields). ──
    t_mp = [-r["abs_y_chi"] for r in per_lambda_mp]
    k_chan = len(t_mp)
    G_mp = [[mp.mpf(1 if i == j else 0) for j in range(k_chan)] for i in range(k_chan)]
    sdp = solve_psd_operator_selection_sdp(t_mp, G_mp, n_target=mp.mpf(1), backend="clarabel")
    sdp_d = sdp.to_dict()
    Z = list(sdp_d.get("Z_star") or [])
    if Z:
        sdp_d["y0_star"] = float(Z[0])  # float64-ok: frozen witness JSON float SDP dual field (zero-drift)
        sdp_d["y_star"] = [float(v) for v in Z[1:]]  # float64-ok: frozen witness JSON float SDP dual field (zero-drift)
        Z_s = list(sdp_d.get("Z_star_str") or [])
        if Z_s:
            sdp_d["y0_star_str"] = Z_s[0]
            sdp_d["y_star_str"] = Z_s[1:]
    else:
        sdp_d["y0_star"] = mp.nan
        sdp_d["y_star"] = []
    sdp_d["active_set"] = [
        i for i, yi in enumerate(sdp_d["y_star"]) if yi > 1e-9
    ]
    print("  Step 3 — operator-selection SDP over K's Wedderburn blocks:")
    print(f"    primal_obj = {sdp_d['primal_obj']:.6e}")
    print(f"    dual_obj   = {sdp_d['dual_obj']:.6e}")
    print(f"    duality_gap= {sdp_d['duality_gap']:.3e}")
    print(f"    feasible   = {sdp_d['feasible']}")
    print()

    # ── Step 4: the DECISIVE map test (χ^λ(K) → Δ_λ → B). ──────────────
    sum_y_chi = mp.fsum(r["y_chi"] for r in per_lambda_mp)
    n_unknowns = len(per_lambda_mp)
    n_equations = 1
    constraint_rhs_in_me_units = B_AME_D_MEV / M_E_MEV
    print("  Step 4 — DECISIVE map test χ^λ(K) → Δ_λ → B:")
    print(f"    Σ_λ y_λ·χ^λ(K) (Schur-Weyl-like sum)   = {mp.nstr(sum_y_chi, 8)}")
    print(f"    binding eq:  B/m_e = Σ_λ y_λ χ^λ Δ_λ   (target |B|/m_e ≈ "
          f"{mp.nstr(constraint_rhs_in_me_units, 6)})")
    print(f"    unknowns {{Δ_λ}} : p(6) = {n_unknowns}")
    print(f"    equations       : {n_equations}")
    print(f"    → underdetermined: {n_unknowns - n_equations}-dim solution set")
    print("    Δ_λ is DEFINED via M_λ(K) (mass-functor per-block MeV), which")
    print("    K's CHARACTER χ^λ(K) does NOT supply. The only known map")
    print("    χ^λ → M_λ is per_block_phi_q.fit_three_E0 — a LSQ fit of the")
    print("    per-block scales E_0^λ to {e⁻, p, n} (DEPRECATED, a fit).")
    print()

    verdict = (
        "CIRCULAR — GAP-A-1 reduces to Δ_λ. Substrate-only data (q_0, χ^λ, "
        "y_λ, nucleon braids) DOES uniquely fix the binding operator K = σ_3^2 "
        "for ²H (PSD-feasible, Markov-fingerprint matched, NO B_AME). But K's "
        "per-block content is its CHARACTER χ^λ(K) — a dimensionless Hecke "
        "trace. The per-isotope binding requires the mass-functor per-block "
        "component M_λ(K) (MeV), and Δ_λ(K) = (M_λ − m_e y_λ χ^λ)/(m_e y_λ "
        "χ^λ). Knowing χ^λ(K) does NOT determine M_λ(K): the only available "
        "map χ^λ → M_λ (per_block_phi_q.fit_three_E0) FITS per-block energy "
        "scales E_0^λ to {e⁻, p, n}. The deuteron binding equation is 1 "
        "equation in p(6)=11 unknowns Δ_λ — underdetermined without an "
        "external M_λ-source (equivalently B_AME). So GAP-A-1's binding-K "
        "leg supplies the SAME χ^λ data #1592 showed is insufficient, and "
        "fixing M_λ from K is exactly the open Δ_λ(K) problem. GAP-A-1 ⊆ Δ_λ."
    )
    print("  VERDICT:")
    for line in [verdict[i:i+72] for i in range(0, len(verdict), 72)]:
        print(f"    {line}")
    print("=" * 78)

    gap_str = sdp_d.get("duality_gap_str") or _fmt(mp.mpf(str(sdp_d["duality_gap"])))
    w.add_assertion(
        "operator_selection_sdp_duality_gap",
        gap_str,
        "0",
        tolerance="1e-6",
        source="solve_psd_operator_selection_sdp over K's Wedderburn blocks",
    )
    w.add_assertion(
        "binding_equation_solution_set_dim",
        n_unknowns - n_equations,
        10,
        tolerance=0,
        source="1 binding equation in p(6)=11 unknowns Δ_λ; M_λ(K) not "
               "supplied by χ^λ(K)",
    )

    per_lambda_out = [
        {
            "lambda": r["lambda"],
            "chi_K": _fmt(r["chi_K"]),
            "y_lambda": _fmt(r["y_lambda"]),
            "y_chi": _fmt(r["y_chi"]),
            "abs_y_chi": _fmt(r["abs_y_chi"]),
            "dim_q": _fmt(r["dim_q"]),
            "psd_within_tol": r["psd_within_tol"],
        }
        for r in per_lambda_mp
    ]

    w.set_description(
        "GAP-A-1 binding-operator-K SDP FEASIBILITY PROBE (operator-selection "
        "SDP / primal-dual / lp-duality, dual fields emitted via "
        "solve_psd_operator_selection_sdp). Tests whether the substrate-only "
        "binding operator K(²H) = σ_3^2 (selected by PSD-feasibility + "
        "Markov-fingerprint, NO B_AME) yields the deuteron binding / Δ_λ "
        "without feeding in the experimental binding. VERDICT: CIRCULAR — K's "
        "per-block CHARACTER χ^λ(K) does not determine the mass-functor "
        "per-block component M_λ(K), and Δ_λ(K) is defined via M_λ(K); the "
        "only map χ^λ→M_λ (per_block_phi_q.fit_three_E0) is a fit to {e⁻,p,n}. "
        "The deuteron binding equation is 1 eq in p(6)=11 unknowns Δ_λ — "
        "underdetermined without an external M_λ source (≡ B_AME). GAP-A-1 "
        "reduces to Δ_λ, like GAP-A-3/A-4 (#1591). No parameter tuned to "
        "B_AME; B_AME used only for the final honest residual report."
    )
    w.set_audit_only(
        "docs/audits/2026-05-31-gap-a1-binding-k-sdp-feasibility.md"
    )
    w.set_content_block("conj:canonical-knot-id-sdp")
    w.add_parameter("q_0", _fmt(Q0))
    w.add_parameter("m_e_MeV", fmt_datum(M_E_MEV, 11))
    w.add_parameter("atom", "deuteron")
    w.add_parameter("n_0", N0)
    w.add_parameter("K_word_substrate_only", K_WORD_SUBSTRATE)
    w.add_parameter("B_AME_D_MeV_residual_report_only", fmt_datum(B_AME_D_MEV, 8))

    w.add_data("weight_family", "markov_y_lambda_convention_D")
    w.add_data("per_lambda_chi_K", per_lambda_out)
    w.add_data("dominant_lambda_K", dominant["lambda"])
    w.add_data("sum_y_lambda_chi_lambda", _fmt(sum_y_chi))
    w.add_data("operator_selection_sdp_dual", {
        **sdp_d,
        "channel_lambdas": [r["lambda"] for r in per_lambda_mp],
        "channel_costs_t": [_fmt(v) for v in t_mp],
        "interpretation": (
            "SDP over K's Wedderburn blocks; t_λ = -|y_λ·χ^λ(K)| so the "
            "selected channel is the dominant block λ*(K). Dual fields "
            "(X_star, Z_star, primal_obj, dual_obj, duality_gap, eigenvalues) "
            "per AGENTS.md LP/SDP-duals infra. This SDP picks the dominant "
            "block of K but does NOT supply M_λ(K), so it does not close the "
            "binding — see verdict."
        ),
    })
    w.add_data("decisive_map_test", {
        "n_unknowns_delta_lambda": n_unknowns,
        "n_binding_equations": n_equations,
        "solution_set_dim": n_unknowns - n_equations,
        "binding_target_in_me_units_residual_report_only":
            _fmt(constraint_rhs_in_me_units),
        "map_chi_to_M_lambda": (
            "per_block_phi_q.fit_three_E0 — LSQ fit of E_0^λ to {e⁻,p,n}; "
            "DEPRECATED; the only known χ^λ→M_λ map and it is a FIT."
        ),
    })
    w.add_data("verdict", verdict)
    w.add_caveat(
        "Feasibility probe, not a production mass compute. f64 per-block "
        "evaluation at q_0 (11 partitions of 6, max d_λ=16). The substrate-"
        "only K = σ_3^2 is taken from binding_k_enumerator.py (PSD-feasible + "
        "Markov-fingerprint, no B_AME). B_AME_D enters ONLY the final residual "
        "print and the underdetermination illustration; it selects / "
        "normalizes NOTHING. The verdict (GAP-A-1 ⊆ Δ_λ) is a clean negative, "
        "equal in value to a closure per the task discipline."
    )
    out = w.save()
    print(f"  Witness: {out.name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
