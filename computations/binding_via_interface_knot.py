"""
binding_via_interface_knot.py — categorical binding energy via the
interface-knot Δ_I^K + Hecke-product constituent vacuum, both braids
living in the *same* H_{3A}(q) algebra.

Per the structural finding in PR #801: the tensor-product baseline
$Z·m(β_p) + N·m(β_n)$ (independent H_3 algebras) is categorically
wrong.  The correct composite is

    β_K = (β_p^(1) … β_n^(N))  ·  Δ_I^K   ∈ H_{3A}(q)
          ───────── disjoint Hecke product on
                    disjoint strand blocks ─────────  ──── interface knot ─

Per `def:ew-interface-knot` and `prop:atomic-mass-gb-nf` (deuteron's
Δ_I^D = σ_3 contributes the `+1` in u_shift = 18Z + 21N + 1).  The
existing canonical generator `atom_braid_word_3A(Z, N, include_inter=
True/False)` provides exactly the toggle: `True` yields β_K, `False`
yields T_constit^K (disjoint Hecke product, no interface crossings).

Mass-endomorphism conditions (`ident:mass-endomorphism-tower`)
satisfied by construction for the same-Hecke-algebra subtraction:

  - Markov-invariance term-by-term (Li_2^q tower preserves it)
  - |S| ≤ 2 R-side bound (descended + single + pair only)
  - Symmetric Li_2^q (NOT compact q-dilog Φ_q — compact-q-dilog gives −737 MeV
    mirror-nucleus pathology per SUPERSEDED banner)
  - Three blow-up types: descended, single-gen, pair (weighted by z²)
  - Three-calibration discipline (m_e, q_0; Q_β only for absolute
    scale — variance test uses dimensionless B_dim)
  - B(p) = B(n) = 0 by construction (no interface for single nucleon)

ONE WORD, ONE TRACE (bean qou-m45w, 2026-12-24).  The reported binding
values read the convention-D Markov trace of the interleaved atom word in
every term, with one factor per nucleon block and one per bond
(`mass_at_3A_proper.interleaved_block_V_hat_3A`; the derivation is in the
docstring of `binding_block_multiplicative.py`).  Every factor lies in
(0, 1], so every pair product is inside the Li_2^q radius q_0.

RECOVERY & DERIVATION D4 UPGRADE (2026-12-24, PR #18632 → Arm2B).
Primary reported binding values use the unified zero-fit formulation shared
with `binding_block_multiplicative.py`:
  - State-keyed H_2(q) isospin projector traces (`V_pn = mu_-`, `V_pp = V_nn = mu_+`,
    `QOU.QBeta.InterfaceScalar.mu_singlet_lt_mu_triplet`),
  - Canonical `Delta_canon(V) = Li_2^q(-|V|) - Li_2^q(-1)` (`ident:mass-endomorphism-tower`),
  - Corpus N21 energy unit `U_N21 = m_e / f`, `f = q_0^2(q_0^2 - 1)/(q_0^4 + 1)`,
  - N44 edge shares + `#18666` FCC simplicial cell excess (`face + tet + hinge + oct`),
  - N47 FCC point-site Coulomb subtraction `E_C^{FCC}(Z, N)` (derived `alpha_EM`).
Both scripts agree identically on D (2.653 MeV), T (9.344 MeV), and 3He (8.665 MeV),
with T - 3He = +0.679 MeV pure Coulomb.

The per-generator tables (`atom_config`, `free_config`) use normalized
Plancherel weights on a word regrouped by generator.  They are not the
values of a trace on the atom word.  They stay in the witness because
`pentagon_reduction_li2q.py` reads them as sample arguments with
|V_i V_j| > q_0; the binding values they gave are recorded under
`superseded_per_generator`.

Ref: prop:unified-curvature-rank-mass-formula
Ref: ident:mass-endomorphism-tower
Ref: def:ew-interface-knot
Ref: prop:atomic-mass-gb-nf
"""

from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import mpmath as mp
from _precision import set_compute_dps, fmt, fmt_datum  # noqa: E402

set_compute_dps(85)

from witness_base import WitnessBuilder  # noqa: E402
from codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
    M_E_MEV,
)
from mass_at_3A_proper import (  # noqa: E402
    E_0_CALIBRATION_MEV,
    interleaved_block_V_hat_3A,
    per_generator_V_hat_3A,
)
from _li_2_q_util import load_q_50dps, li_2_q  # noqa: E402
from binding_block_multiplicative import (  # noqa: E402
    fcc_bulk_a_vol_mev,
    load_block_unit_factors,
    load_state_keyed_isospin_factors,
    n21_energy_unit_mev,
    predict_binding as fcc_predict_binding,
)
# Pentagon-reduced Li_2^q (with POST-τ Rogers log² correction).
# Per docs/audits/2026-05-19-pentagon-reduction-li2q.md: bare pentagon
# (P) holds pre-τ as the Hopf-algebraic characterisation; post-τ
# series form picks up the log² correction term. The pentagon
# reduction routes pair-product arguments |V_i V_j| > q_0 (outside
# the Li_2^q series radius) through a recursive identity using
# convergent sub-arguments.
from pentagon_reduction_li2q import li_2_q_pentagon  # noqa: E402

AME_SIG = {"D": 8, "T": 8, "3He": 9, "4He": 9}
B_AME = {
    "D":   mp.mpf(fmt_datum(AME_B_DEUTERON_MEV_VALIDATION, 8)),
    "T":   mp.mpf(fmt_datum(AME_B_TRITIUM_MEV_VALIDATION, 8)),
    "3He": mp.mpf(fmt_datum(AME_B_HE3_MEV_VALIDATION, 9)),
    "4He": mp.mpf(fmt_datum(AME_B_HE4_MEV_VALIDATION, 9)),
}

ZN = {_lab: _nuclide(_lab).zn for _lab in ("D", "T", "3He", "4He")}


def mass_tower_first_order(
    vols: list[dict], q: mp.mpf, q_inv: mp.mpf, z: mp.mpf,
) -> dict:
    """First-order |S| ≤ 1 mass tower (descended + single-generator)
    plus T3 (pair-Li_2^q via pentagon reduction).

    T1 = |∏ V̂_i|
    T2 = − Σ_i Li_2^q(−|V̂_i|)
    T3 = − z² · Σ_{i<j} Li_2^q(−|V̂_i V̂_j|)

    Each Li_2^q(−|V̂_i|) in T2 is finite at q_0 ≈ 1.1097 since
    |V̂_i| < q_0. For T3 the pair products |V̂_i V̂_j| can exceed q_0;
    the algebraic pentagon identity reorganises these into convergent
    sub-arguments (see `pentagon_reduction_li2q.li_2_q_pentagon` +
    `docs/audits/2026-05-19-pentagon-reduction-li2q.md`).
    """
    flat = [mp.mpf(str(vd["full"])) for vd in vols]
    n = len(flat)

    desc = mp.mpf(1)
    for v in flat:
        desc *= v
    t1 = mp.fabs(desc)

    # T2: -Σ Li_2^q(-|V_i|)
    t2 = mp.mpf(0)
    for v in flat:
        t2 += li_2_q(-v, q, q_inv)
    t2 = -t2

    # T3: -z² · Σ_{i<j} Li_2^q(-|V_i V_j|) via pentagon reduction.
    # For pair products |V_i V_j| ≥ q_0 the pentagon factors the
    # divergent target into convergent sub-arguments (post-τ Rogers
    # log² correction is included in li_2_q_pentagon).
    t3 = mp.mpc(0)
    max_pair = mp.mpf(0)
    div_pairs = 0
    for i in range(n):
        for j in range(i + 1, n):
            vi = mp.fabs(flat[i])
            vj = mp.fabs(flat[j])
            p = vi * vj
            if p > max_pair:
                max_pair = p
            if p >= q:
                div_pairs += 1
            # Argument to Li_2^q is -|V_i V_j| (negative real).
            arg = -p
            li = li_2_q_pentagon(arg, q, q_inv)
            t3 += li
    t3 = -z ** 2 * t3
    # Pentagon factorisation introduces complex intermediates whose
    # imaginary parts cancel structurally; keep the real part (with
    # tracking of residual for diagnostic).
    # Copilot review #2 on PR #822: keep imag residue as mp.mpf string
    # to preserve high-precision (don't truncate to ~53 bits).
    t3_imag_residue = str(mp.im(t3))
    t3 = mp.re(t3)

    return {
        "t1": t1, "t2": t2, "t3": t3,
        "m_first_order": t1 + t2,       # T1+T2 only — backward compat
        "m_with_t3": t1 + t2 + t3,       # T1+T2+T3 — new full first-order
        "max_pair_product": max_pair,
        "t3_divergent_pairs": div_pairs,
        "t3_imag_residue": fmt(mp.im(t3)) if isinstance(t3, mp.mpc) else fmt(mp.mpf(t3_imag_residue)),
        "n_generators": n,
        "vols_full": [fmt(v) for v in flat],
    }


def interleaved_units(Z: int, N: int, q: mp.mpf, *, include_inter: bool) -> list[dict]:
    """Tower units of the interleaved atom word: one trace per nucleon block, one per
    bond (1 in the free word)."""
    r = interleaved_block_V_hat_3A(Z, N, q=q, include_inter=include_inter)
    return [{"full": u["trace"]} for u in r["blocks"] + r["interfaces"]]


def binding_from_configs(rf: dict, ra: dict) -> dict:
    """B = E_0 · (m_free − m_atom), at first order (T1 + T2) and with T3."""
    e0 = mp.mpf(str(E_0_CALIBRATION_MEV))
    first = rf["m_first_order"] - ra["m_first_order"]
    full = rf["m_with_t3"] - ra["m_with_t3"]
    return {"B_dim_first_order": first, "B_MeV_first_order": e0 * first,
            "B_dim_with_t3": full, "B_MeV_with_t3": e0 * full}


def main() -> int:
    set_compute_dps(85)
    builder = WitnessBuilder("binding-via-interface-knot")
    builder.set_description(
        "Categorical binding energy via interface-knot Δ_I^K + Hecke-"
        "product constituent vacuum (both in same H_{3A}(q)). "
        "Unified Derivation D4 higher-cell state-keyed zero-fit evaluation: "
        "H_2(q) edges/hinges (mu_-, mu_+), minimal H_3(q) Pauli faces, per-pair "
        "minimal TL_4(q) tets & TL_6(q) octs, canonical -Li_2^q(-|V|) "
        "(ident:mass-endomorphism-tower), N21 energy unit U = m_e / f, "
        "N44 edge shares + #18666 FCC simplicial cell excess, and N47 FCC "
        "point-site Coulomb subtraction (derived alpha_EM). "
        "The per-generator tables are kept as sample arguments."
    )
    q, q_inv, z = load_q_50dps()
    U_n21, f_n21 = n21_energy_unit_mev(q)
    a_vol_bulk = fcc_bulk_a_vol_mev(q, q_inv, z)
    iso_factors = load_state_keyed_isospin_factors(q)
    bbm_factors = load_block_unit_factors(q)

    builder.add_parameter("m_e_CAL1_MeV", fmt_datum(M_E_MEV, 11))
    builder.add_parameter("f_N21", fmt(f_n21))
    builder.add_parameter("U_N21_MeV", fmt(U_n21))
    builder.add_parameter("a_vol_bulk_MeV", fmt(a_vol_bulk))
    builder.add_parameter("Q_beta_comparison_only_MeV", fmt_datum(E_0_CALIBRATION_MEV, 11))
    builder.add_parameter("MeV_scale_factor", "U_N21=m_e/f_N21")
    builder.add_parameter(
        "MeV_scale_note",
        "Primary B_MeV_* fields use Derivation D4 higher-cell state-keyed "
        "projectors (H_2 edges/hinges + minimal H_3 Pauli faces + per-pair "
        "minimal TL_4 tets & TL_6 octs + canonical -Li_2^q(-|V|) + N21 U = m_e / f "
        "+ N44 shares + #18666 FCC simplicial excess minus N47 FCC point-site Coulomb), "
        "unified identically with binding-block-multiplicative.witness.json. "
        "Superseded per-generator, pre-recovery 1D-chain Q_beta, and PR #18632 "
        "content-keyed FCC values are kept for comparison.",
    )
    builder.add_parameter("q0_50dps", fmt(q, dps=50))
    builder.add_parameter("z_markov_50dps", fmt(z, dps=50))
    print(
        f"q_0 = {mp.nstr(q, 8)},  z_M = {mp.nstr(z, 8)},  "
        f"U_N21 = {mp.nstr(U_n21, 8)} MeV,  a_vol(bulk) = {mp.nstr(a_vol_bulk, 6)} MeV"
    )

    # 4He H_12 character sum requires > 12 GB RAM and ~5 min CPU; skip
    # by default. Override with INCLUDE_4HE=1 on a larger host.
    include_4he = os.environ.get("INCLUDE_4HE") == "1"
    atom_list = ("D", "T", "3He", "4He") if include_4he else ("D", "T", "3He")

    results = {}
    # mpf ratios kept OUT of `results` so no raw mpf leaks into witness JSON.
    ratio_mpf: dict = {}
    ratio_t3_mpf: dict = {}
    for atom in atom_list:
        Z, N = ZN[atom]
        try:
            vols_atom = per_generator_V_hat_3A(
                Z, N, include_inter=True,
                weight_scheme="normalized_plancherel")
            vols_free = per_generator_V_hat_3A(
                Z, N, include_inter=False,
                weight_scheme="normalized_plancherel")
        except (MemoryError, RuntimeError) as exc:
            results[atom] = {
                "Z": Z, "N": N, "A": Z + N, "n_strands": 3 * (Z + N),
                "compute_failed": True,
                "failure_reason": f"{type(exc).__name__}: {exc}",
                "canonical_status": "canonical-with-empirical-assignment",
                "T3_deferred": True,
                "T3_deferral_reason": (
                    "Compute failed before T3; H_12 character on this "
                    "host insufficient RAM. Retry on larger host or "
                    "use Rust geck_pfeiffer kernel (cherry-pick from PR #761)."
                ),
            }
            print(f"  {atom:<6} {Z+N:>2}  COMPUTE FAILED: "
                  f"{type(exc).__name__}: {exc}")
            continue

        ra = mass_tower_first_order(vols_atom, q, q_inv, z)
        rf = mass_tower_first_order(vols_free, q, q_inv, z)

        old = binding_from_configs(rf, ra)

        ua = mass_tower_first_order(
            interleaved_units(Z, N, q, include_inter=True), q, q_inv, z)
        uf = mass_tower_first_order(
            interleaved_units(Z, N, q, include_inter=False), q, q_inv, z)
        chain_1d_pre = binding_from_configs(uf, ua)

        # Keep PR #18632 content-keyed FCC comparison record:
        r_inter = interleaved_block_V_hat_3A(Z, N, q=q, include_inter=True)
        local_content_factors = dict(bbm_factors)
        for u in r_inter["blocks"]:
            if u.get("kind") == "p":
                local_content_factors["v_p"] = u["trace"]
            elif u.get("kind") == "n":
                local_content_factors["v_n"] = u["trace"]
        for u in r_inter["interfaces"]:
            knd = u.get("kind")
            if knd in ("pp", "nn", "pn"):
                local_content_factors[f"V_{knd}_inter"] = u["trace"]
        pr18632_ref = fcc_predict_binding(
            Z, N, local_content_factors, q, q_inv, z,
            include_t3=True, t3_mode="adjacent_only",
            graph_mode="fcc_raw", canonical_sign=True,
            energy_unit="N21", include_coulomb=True,
        )

        # Unified Derivation D4 Arm2B evaluation (state-keyed H_2(q) isospin
        # projectors + canonical -Li_2^q(-|V|) + N21 U + N44 + #18666 simplicial - N47 FCC):
        local_iso = dict(iso_factors)
        local_iso["v_p"] = local_content_factors["v_p"]
        local_iso["v_n"] = local_content_factors["v_n"]

        fcc_edges_only = fcc_predict_binding(
            Z, N, local_iso, q, q_inv, z,
            include_t3=False, graph_mode="fcc_simplicial_n44",
            canonical_sign=True, energy_unit="N21",
            include_coulomb=True, include_simplicial=False,
        )
        fcc_full = fcc_predict_binding(
            Z, N, local_iso, q, q_inv, z,
            include_t3=True, graph_mode="fcc_simplicial_n44",
            canonical_sign=True, energy_unit="N21",
            include_coulomb=True, include_simplicial=True,
        )
        B_dim1 = mp.mpf(fcc_edges_only["B_dim_with_T3"])
        B_MeV1 = mp.mpf(fcc_edges_only["B_MeV_with_T3"])
        B_dim_full = mp.mpf(fcc_full["B_dim_with_T3"])
        B_MeV_full = mp.mpf(fcc_full["B_MeV_with_T3"])
        B_emp = B_AME[atom]
        ratio_old = B_MeV1 / B_emp
        ratio_full = B_MeV_full / B_emp

        ratio_mpf[atom] = ratio_old
        ratio_t3_mpf[atom] = ratio_full
        results[atom] = {
            "Z": Z, "N": N, "A": Z + N, "n_strands": 3 * (Z + N),
            # Per-generator tables (superseded for binding; sample arguments
            # for pentagon_reduction_li2q.py).
            "atom_config": ra, "free_config": rf,
            "interleaved_atom_config": ua, "interleaved_free_config": uf,
            "superseded_per_generator": {k: fmt(v) for k, v in old.items()},
            "pre_recovery_chain_1d_Q_beta": {k: fmt(v) for k, v in chain_1d_pre.items()},
            "pr18632_content_keyed_fcc": {
                k: pr18632_ref[k] for k in
                ("T2_diff", "T3_diff", "E_C_N47_MeV", "B_MeV_with_T3")
            },
            "n_fcc_edges": fcc_full["n_interfaces"],
            "simplicial_counts": fcc_full["simplicial_counts"],
            "B_dim_first_order": fmt(B_dim1),
            "B_MeV_first_order": fmt(B_MeV1),
            "ratio_pred_over_AME": fmt(ratio_old),
            "B_dim_with_t3": fmt(B_dim_full),
            "B_MeV_strong_with_t3": fcc_full["B_MeV_strong_with_T3"],
            "E_C_N47_MeV": fcc_full["E_C_N47_MeV"],
            "B_MeV_with_t3": fmt(B_MeV_full),
            "ratio_with_t3_over_AME": fmt(ratio_full),
            "T2_fcc_diff": fcc_full["T2_diff"],
            "T_cell_fcc_diff": fcc_full["T_cell_diff"],
            "T3_atom_contribution": fmt(ua["t3"]),
            "T3_free_contribution": fmt(uf["t3"]),
            "T3_imag_residue_atom": ua.get("t3_imag_residue"),
            "T3_imag_residue_free": uf.get("t3_imag_residue"),
            "B_AME_MeV": fmt_datum(B_emp, AME_SIG[atom]),
            "B_pred_sign": "+" if B_MeV_full > 0 else "-",
            "canonical_status": "canonical-with-empirical-assignment",
            "T3_deferred": False,
            "T3_method": (
                "Arm2B: state-keyed H_2(q) isospin projectors + canonical -Li_2^q(-|V|) "
                "+ N44 shares + #18666 FCC simplicial cell excess - E_C^{FCC}"
            ),
        }
        # mpf→fmt for the diagnostics fields
        for k in ("t1", "t2", "t3", "m_first_order", "m_with_t3", "max_pair_product"):
            for sub in (ra, rf, ua, uf):
                sub[k] = fmt(sub[k])
        print(
            f"  {atom:<6} {Z+N:>2} "
            f"E_FCC={sum(fcc_full['n_interfaces'].values()):>2} "
            f"| B(edges-EC)={mp.nstr(B_MeV1, 5):>6} MeV (r={mp.nstr(ratio_old, 4)}) "
            f"| B(Arm2B)={mp.nstr(B_MeV_full, 5):>6} MeV (r={mp.nstr(ratio_full, 4)}) "
            f"| AME={mp.nstr(B_emp, 5)}"
        )

    builder.add_data("per_atom", results)

    # Cross-atom variance (only successfully-computed atoms)
    computed = {k: r for k, r in results.items() if not r.get("compute_failed")}
    ratios = [ratio_mpf[k] for k in computed]
    abs_ratios = [abs(x) for x in ratios]
    rmin, rmax = (min(abs_ratios), max(abs_ratios)) if abs_ratios else (mp.mpf(0), mp.mpf(0))
    mom = rmax / rmin if rmin > 0 else mp.inf
    t3_ratios = [abs(ratio_t3_mpf[k]) for k in computed]
    rmin_t3, rmax_t3 = (min(t3_ratios), max(t3_ratios)) if t3_ratios else (mp.mpf(0), mp.mpf(0))
    mom_t3 = rmax_t3 / rmin_t3 if rmin_t3 > 0 else mp.inf
    signs_correct = all(r["B_pred_sign"] == "+" for r in computed.values())
    mirror_t_he3 = (
        mp.mpf(results["T"]["B_MeV_with_t3"]) - mp.mpf(results["3He"]["B_MeV_with_t3"])
        if ("T" in computed and "3He" in computed)
        else mp.mpf(0)
    )
    builder.add_data("atoms_computed", list(computed.keys()))
    builder.add_data("atoms_failed",
                      [k for k, r in results.items() if r.get("compute_failed")])
    if not include_4he:
        builder.add_data("atoms_deferred", ["4He"])
        builder.add_data("deferral_note", (
            "4He H_12 character sum requires > 12 GB RAM. Run with "
            "INCLUDE_4HE=1 on a larger host, or cherry-pick the "
            "geck_pfeiffer Rust kernel from PR #761 for a faster path."
        ))

    builder.add_data("max_over_min_abs_first_order", fmt(mom))
    builder.add_data("max_over_min_abs_with_t3", fmt(mom_t3))
    builder.add_data("mirror_split_T_minus_3He_MeV", fmt(mirror_t_he3))
    builder.add_data("all_signs_correct_first_order", signs_correct)

    # Categorical-derivation comparison
    builder.add_data("compared_to_tensor_product_baseline", {
        # Transcribed baseline from the tensor-product construction, carried as
        # mpf text rather than a float64 literal. It is a RECORDED reference
        # value, not a recomputed one -- flagged so a later reader does not
        # mistake it for something this producer derives.
        "tensor_product_max_over_min": fmt_datum("3.96", 3),
        "tensor_product_sign_correct": False,
        "tensor_product_failure_modes": [
            "T/³He predicted UNBOUND (wrong sign)",
            "Wrong Hecke algebra (independent H_3 instead of common H_{3A})",
            "No interface knot in baseline (tensor → no inter-block crossing)",
        ],
        "this_first_order_max_over_min": fmt(mom),
        "this_with_t3_max_over_min": fmt(mom_t3),
        "this_first_order_sign_correct": signs_correct,
    })

    if mom_t3 < mp.mpf("1.05") and signs_correct:
        verdict = (f"PASS — max/min(Arm2B) = {mp.nstr(mom_t3, 4)} < 1.05; all signs correct. "
                   "Unified Arm2B state-keyed FCC simplicial tower closes the variance.")
    elif mom_t3 < mp.mpf("1.5") and signs_correct:
        verdict = (f"STRONG — max/min(Arm2B) = {mp.nstr(mom_t3, 4)} < 1.5×, signs correct "
                   f"(T-3He = +{mp.nstr(mirror_t_he3, 4)} MeV pure Coulomb); "
                   "unified identically with binding_block_multiplicative.")
    elif signs_correct:
        verdict = (f"PARTIAL — max/min(Arm2B) = {mp.nstr(mom_t3, 4)}, signs correct.")
    else:
        verdict = (f"NO IMPROVEMENT — max/min(Arm2B) = {mp.nstr(mom_t3, 4)}, "
                   f"signs_correct = {signs_correct}")
    builder.add_data("verdict", verdict)
    print(f"\n  max/min |ratio|(Arm2B) = {mp.nstr(mom_t3, 5)}  (was 3.96× under tensor-product)")
    print(f"  T - 3He (pure Coulomb) = +{mp.nstr(mirror_t_he3, 5)} MeV")
    print(f"  All B_pred > 0:          {signs_correct}  "
          "(was False — T/³He were UNBOUND under tensor-product)")
    print(f"  Verdict: {verdict}")

    builder.add_assertion(
        "data_loaded",
        computed=fmt_datum(B_AME["D"], 8),
        expected=fmt_datum(AME_B_DEUTERON_MEV_VALIDATION, 8),
        tolerance="1e-10",
        unit="B(D) MeV",
        source="AME 2020 deuteron binding",
    )

    # Whole-word trace against the product of the unit factors (tr_atomWord),
    # and exact unification with binding_block_multiplicative.predict_binding.
    for atom in computed:
        Z, N = ZN[atom]
        r = interleaved_block_V_hat_3A(Z, N, q=q)
        builder.add_assertion(
            f"interleaved_T1_atom_is_word_trace_{atom}",
            computed=results[atom]["interleaved_atom_config"]["t1"],
            expected=fmt(r["total_trace"]), tolerance="1e-40",
            unit="convention-D trace",
            source="QOU.Mass.AtomTraceFactorisation.tr_atomWord",
        )
        ref = fcc_predict_binding(
            Z, N, iso_factors, q, q_inv, z,
            include_t3=True, graph_mode="fcc_simplicial_n44",
            canonical_sign=True, energy_unit="N21",
            include_coulomb=True, include_simplicial=True,
        )
        builder.add_assertion(
            f"unified_with_block_multiplicative_{atom}",
            computed=results[atom]["B_MeV_with_t3"],
            expected=ref["B_MeV_with_T3"], tolerance="1e-50",
            unit="MeV",
            source="binding_block_multiplicative.predict_binding (Derivation D4 Arm2B)",
        )

    builder.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
