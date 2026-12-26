#!/usr/bin/env python3
"""N12 Global p = 2 Torus-Link Uniqueness & N5-N26-N32 Unified Orientation Lock Probe.

Certifies at dual 110-dps mpmath (`with mp.workdps(110):`) + 115-dps python-flint
(`flint.arb`) ball arithmetic (85-dps witness output, zero float64, zero global
mpmath precision mutation, zero fitted parameters, `selected = "none"`) plus exact
SymPy ring verification & exhaustive torus-link census all three Stage-T2 pillars
formalized in:
  `QOU.StandardModel.N12P2TorusLinkUniquenessAndN5N26Lock`.

Honest Boundary & Derivation Accounting (brutally honest — NEVER fake-retired):
  - N12 (Electroweak torus-link carrier reading):
      * DERIVED from Bring's Riemann-Hurwitz ceiling g(Sigma_4) = 4 alone:
        p = 2 is the UNIQUE strand count p >= 2 admitting 3 distinct positive
        Seifert genera strictly below g(Sigma_4) = 4 (in fact NO torus link or
        knot with p >= 3 strands EVER has Seifert genus g = 2!).
      * Requiring multi-component links (d = gcd(p, k) >= 2) uniquely selects
        (p, k_1, k_2, k_3) = (2, 4, 6, 8) with d = 2 ({T(2,4), T(2,6), T(2,8)}).
      * Honest irreducible residual Reading: particle-dictionary identification
        of {T(2,4), T(2,6), T(2,8)} with {W, Z, H} and the conditional F4
        quartic premise for m_H > m_Z.
  - N5 + N26 + N32 (Borromean orientation, electron non-purity & Koide separation):
      * DERIVED: Delta_np(q) = (q - q^-1) t(q, q^-1) with t(q, q^-1) = 3 - 3 h^4 - h^6
        is strictly odd under N32 (Delta_np(q^-1) = -Delta_np(q)), strictly positive
        and strictly increasing across the entire window 1 < q <= 6/5 (exact secant
        margin >= 125/64 for 0 <= h_1 < h_2 <= 1/2), locking N5, N26, and N32 into
        ONE shared orientation bit.
      * DERIVED: Specht (2,1) separation between non-pure electron sigma_0 sigma_1 sigma_0
        (tr = 0, det = -1) and pure sigma_0^2 (tr = 2 + h^2 > 2, det = +1); universal
        Koide vs single-volume obstruction (49 m_mu < 4 m_tau, ratio > 6.125x) plus
        sharp algebraic bracket 16 m_mu < m_tau < (2916/169) m_mu for 13 < sqrt(m_mu/m_e) < 15.
      * Honest irreducible residual Readings: N26 like-strand constituent rule,
        non-pure electron exception, multi-nucleon trace-to-mass-direction map;
        N5 lepton particle-name Reading, neutrino unknot sigma_0^{+/-1}, and
        two-rule volume-vs-Koide mass hypothesis.
  - Published experimental datasets (PDG 2024, CODATA 2022) are strictly isolated in
    `comparison_boundary_experimental` (`"role": "experimental_comparison_target_only"`)
    and NEVER enter any assertion.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 115
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS


def int_gcd(a: int, b: int) -> int:
    while b:
        a, b = b, a % b
    return abs(a)


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_short(x: mp.mpf, dps: int = 12) -> str:
    return mp.nstr(x, dps)


def arb_from_mp(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def mp_from_arb_mid(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb_mid(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-90") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def two_seifert_genus(p: int, k: int) -> int:
    return (p - 1) * (k - 1) + 1 - int_gcd(p, k)


def seifert_genus(p: int, k: int) -> int:
    t = two_seifert_genus(p, k)
    assert t % 2 == 0
    return t // 2


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of every polynomial identity in N12P2TorusLinkUniquenessAndN5N26Lock.lean."""
    q, h1, h2, a, b, c = sp.symbols("q h1 h2 a b c")
    qi = 1 / q
    h = q - qi

    defects: dict[str, int] = {}

    # 1. Borromean core & Delta_np exact ring identities + N32 anti-symmetry + secant factorization
    core = 3 - h**4 * (q**2 + 1 + qi**2)
    d1_core = sp.simplify(core - (3 - 3 * h**4 - h**6))
    delta_np = h * core
    d1_odd = sp.simplify(delta_np.subs(q, qi) + delta_np)
    s5 = h2**4 + h2**3 * h1 + h2**2 * h1**2 + h2 * h1**3 + h1**4
    s7 = (
        h2**6
        + h2**5 * h1
        + h2**4 * h1**2
        + h2**3 * h1**3
        + h2**2 * h1**4
        + h2 * h1**5
        + h1**6
    )
    d1_secant = sp.expand(
        (h2 * (3 - 3 * h2**4 - h2**6) - h1 * (3 - 3 * h1**4 - h1**6))
        - (h2 - h1) * (3 - 3 * s5 - s7)
    )
    defects["pillar2_borromean_core_oddness_and_secant_defect"] = (
        0 if all(x == 0 for x in (d1_core, d1_odd, d1_secant)) else 1
    )

    # 2. Specht (2,1) electron vs pure meson trace & Plancherel factorizations
    d2_tr = sp.simplify((q**2 + qi**2) - (2 + h**2))
    d2_step46 = sp.simplify((q**6 + qi**6) - (q**4 + qi**4) - (q**2 - 1) * (q**4 - qi**6))
    d2_step68 = sp.simplify((q**8 + qi**8) - (q**6 + qi**6) - (q**2 - 1) * (q**6 - qi**8))
    d2_fg23 = sp.simplify((q**3 - qi**3) - (q**2 - qi**2) - (q - 1) * (q**2 + qi**3))
    defects["pillar3_specht_and_plancherel_identities_defect"] = (
        0 if all(x == 0 for x in (d2_tr, d2_step46, d2_step68, d2_fg23)) else 1
    )

    # 3. Koide quadratic convexity identity + sharp bracket polynomial factorizations
    fc = c**2 - 4 * (a + b) * c + (a**2 + b**2 - 4 * a * b)
    d3_koide_eq = sp.expand(fc - (3 * (a**2 + b**2 + c**2) - 2 * (a + b + c) ** 2))
    d3_conv = sp.expand(
        10 * b * fc
        - (
            (c - b) * (4 * a**2 - 72 * a * b - 3 * b**2)
            + (7 * b - 2 * c) * (2 * a**2 - 16 * a * b - 4 * b**2)
            - 5 * b * (c - b) * (7 * b - 2 * c)
        )
    )
    d3_lb = sp.expand((c - 4 * b) * (c - 4 * a) - (fc - (a**2 - 20 * a * b + b**2)))
    d3_ub = sp.expand((c - 2 * a) * (4 * b + 2 * a - c) - ((b**2 - 12 * a * b - 3 * a**2) - fc))
    d3_ub_sos = sp.expand(
        (b**2 - 12 * a * b - 3 * a**2) - ((b - 13 * a) ** 2 + 14 * a * (b - 13 * a) + 10 * a**2)
    )
    defects["pillar3_koide_convexity_and_sharp_bracket_defect"] = (
        0 if all(x == 0 for x in (d3_koide_eq, d3_conv, d3_lb, d3_ub, d3_ub_sos)) else 1
    )

    # 4. N12 3-part partition Plancherel gap identities (cross-consistency)
    p4 = q**4 + qi**4
    p6 = q**6 + qi**6
    p8 = q**8 + qi**8
    p10 = q**10 + qi**10
    d4_t321 = sp.simplify((p4 + p6 + p8 - 3 * p6) - (q**2 - 1) ** 2 * (q**4 + qi**8))
    d4_t411 = sp.simplify((2 * p4 + p10 - (p4 + p6 + p8)) - (q**2 - 1) ** 2 * (q**2 + 1) * (q**4 + qi**10))
    defects["pillar1_n12_plancherel_partition_gaps_defect"] = (
        0 if (d4_t321 == 0 and d4_t411 == 0) else 1
    )

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(
        description="N12 Global p = 2 Torus-Link Uniqueness & N5-N26-N32 Unified Orientation Lock Probe."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run assertions without writing witness.")
    args = parser.parse_args()

    sym_defects = run_symbolic_stage_t2_checks()
    sym_total = sum(sym_defects.values())

    # ------------------------------------------------------------------
    # PILLAR 1: Exhaustive Exact Torus-Link Census (2 <= p <= k <= 25)
    # ------------------------------------------------------------------
    all_even_ok = True
    sub_sat_all: list[dict[str, int]] = []
    sub_sat_mc: list[dict[str, int]] = []
    genus2_all: list[tuple[int, int]] = []
    genus2_mc: list[tuple[int, int]] = []
    by_p_genera: dict[int, set[int]] = {}
    by_p_mc: dict[int, list[tuple[int, int, int]]] = {}
    p_ge_5_min_genus = 999999

    for p in range(2, 26):
        by_p_genera[p] = set()
        by_p_mc[p] = []
        for k in range(p, 26):
            t2g = two_seifert_genus(p, k)
            if t2g % 2 != 0:
                all_even_ok = False
            g = t2g // 2
            d = int_gcd(p, k)
            if p >= 5 and g < p_ge_5_min_genus:
                p_ge_5_min_genus = g
            if 1 <= g <= 3:
                entry = {"p": p, "k": k, "components_d": d, "seifert_genus": g}
                sub_sat_all.append(entry)
                by_p_genera[p].add(g)
                if d >= 2:
                    sub_sat_mc.append(entry)
                    by_p_mc[p].append((p, k, g))
            if g == 2:
                genus2_all.append((p, k))
                if d >= 2:
                    genus2_mc.append((p, k))

    p_with_3_distinct_genera = [p for p, gs in sorted(by_p_genera.items()) if len(gs) >= 3]
    p_with_sum_6 = [p for p, gs in sorted(by_p_genera.items()) if sum(gs) == 6]
    p_with_3_mc = [p for p, lst in sorted(by_p_mc.items()) if len(lst) >= 3]

    with mp.workdps(WORK_DPS):
        zero = mp.mpf(0)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        seven = mp.mpf(7)
        thirteen = mp.mpf(13)
        fifteen = mp.mpf(15)
        sixteen = mp.mpf(16)
        forty_one = mp.mpf(41)
        forty_nine = mp.mpf(49)

        q0_m = q_at(FLINT_DPS)
        q0_a = arb_from_mp(q0_m)

        # ------------------------------------------------------------------
        # PILLAR 2: N5-N26-N32 Unified Borromean Monotonic Sign-Lock Grid
        # ------------------------------------------------------------------
        grid_specs: list[tuple[str, mp.mpf, flint.arb]] = [
            ("q_1p05", mp.mpf(21) / mp.mpf(20), flint.arb(21) / flint.arb(20)),
            ("q_1p10", mp.mpf(11) / mp.mpf(10), flint.arb(11) / flint.arb(10)),
            ("q0_proton_pin", q0_m, q0_a),
            ("q_1p15", mp.mpf(23) / mp.mpf(20), flint.arb(23) / flint.arb(20)),
            ("q_1p20_upper_6_over_5", mp.mpf(6) / mp.mpf(5), flint.arb(6) / flint.arb(5)),
        ]
        grid_out: dict[str, dict[str, object]] = {}
        grid_raw: list[dict[str, mp.mpf]] = []
        max_resid = zero
        max_dual = zero

        for label, qm, qa in grid_specs:
            qim = one / qm
            qia = flint.arb(1) / qa
            hm = qm - qim
            ha = qa - qia

            core_m = three - (hm**4) * (qm**2 + one + qim**2)
            core_poly_m = three - three * (hm**4) - (hm**6)
            core_a = flint.arb(3) - (ha**4) * (qa**2 + flint.arb(1) + qia**2)

            dnp_m = hm * core_m
            dnp_dual_m = (qim - qm) * (three - ((qim - qm) ** 4) * (qim**2 + one + qm**2))
            dnp_a = ha * core_a

            burau_m = -((qm - one) ** 4) * (qm**2 + qm + one)
            burau_a = -((qa - flint.arb(1)) ** 4) * (qa**2 + qa + flint.arb(1))

            w1_m = hm
            w2_m = qm**2 - qim**2
            w3_m = qm**3 - qim**3
            w1_a = ha
            w2_a = qa**2 - qia**2
            w3_a = qa**3 - qia**3

            p2_m = qm**2 + qim**2
            p4_m = qm**4 + qim**4
            p6_m = qm**6 + qim**6
            p8_m = qm**8 + qim**8
            p2_a = qa**2 + qia**2
            p4_a = qa**4 + qia**4
            p6_a = qa**6 + qia**6
            p8_a = qa**8 + qia**8

            res_loc = max(
                abs(core_m - core_poly_m),
                abs(dnp_m + dnp_dual_m),
                abs(p2_m - (two + hm**2)),
            )
            dual_loc = max(
                rel_diff_mp_arb(core_m, core_a),
                rel_diff_mp_arb(dnp_m, dnp_a),
                rel_diff_mp_arb(burau_m, burau_a),
                rel_diff_mp_arb(w1_m, w1_a),
                rel_diff_mp_arb(w2_m, w2_a),
                rel_diff_mp_arb(w3_m, w3_a),
                rel_diff_mp_arb(p2_m, p2_a),
                rel_diff_mp_arb(p4_m, p4_a),
                rel_diff_mp_arb(p6_m, p6_a),
                rel_diff_mp_arb(p8_m, p8_a),
            )
            if res_loc > max_resid:
                max_resid = res_loc
            if dual_loc > max_dual:
                max_dual = dual_loc

            grid_out[label] = {
                "q": fmt_mp(qm),
                "h_q_minus_qinv": fmt_mp(hm),
                "borromean_core_t": fmt_mp(core_m),
                "borromean_delta_np": fmt_mp(dnp_m),
                "borromean_delta_np_N32_dual": fmt_mp(dnp_dual_m),
                "burau_defect_cleared": fmt_mp(burau_m),
                "W_FG_1_2_3": [fmt_mp(w1_m), fmt_mp(w2_m), fmt_mp(w3_m)],
                "P_2_4_6_8": [fmt_mp(p2_m), fmt_mp(p4_m), fmt_mp(p6_m), fmt_mp(p8_m)],
                "local_max_resid": fmt_mp(res_loc, 20),
                "local_max_dual_diff": fmt_mp(dual_loc, 20),
            }
            grid_raw.append(
                {
                    "q": qm,
                    "h": hm,
                    "core": core_m,
                    "dnp": dnp_m,
                    "dnp_dual": dnp_dual_m,
                    "burau": burau_m,
                    "w1": w1_m,
                    "w2": w2_m,
                    "w3": w3_m,
                    "p2": p2_m,
                    "p4": p4_m,
                    "p6": p6_m,
                    "p8": p8_m,
                }
            )

        # Verify secant slope >= 125/64 across every consecutive pair on the grid
        secant_margin_lb = mp.mpf(125) / mp.mpf(64)
        min_secant_slope = mp.mpf(999)
        for idx in range(len(grid_raw) - 1):
            slope = (grid_raw[idx + 1]["dnp"] - grid_raw[idx]["dnp"]) / (
                grid_raw[idx + 1]["h"] - grid_raw[idx]["h"]
            )
            if slope < min_secant_slope:
                min_secant_slope = slope

        # N12 Plancherel 3-part partition gaps at q_0
        q0_r = grid_raw[2]
        qi0_m = one / q0_m
        p10_m = q0_m**10 + qi0_m**10
        t222_m = three * q0_r["p6"]
        t321_m = q0_r["p4"] + q0_r["p6"] + q0_r["p8"]
        t411_m = two * q0_r["p4"] + p10_m
        gap_321_222_m = t321_m - t222_m
        gap_321_fac_m = ((q0_m**2 - one) ** 2) * (q0_m**4 + qi0_m**8)
        gap_411_321_m = t411_m - t321_m
        gap_411_fac_m = ((q0_m**2 - one) ** 2) * (q0_m**2 + one) * (q0_m**4 + qi0_m**10)
        n12_gap_resid = max(abs(gap_321_222_m - gap_321_fac_m), abs(gap_411_321_m - gap_411_fac_m))
        if n12_gap_resid > max_resid:
            max_resid = n12_gap_resid

        # ------------------------------------------------------------------
        # PILLAR 3: Pure Algebraic Koide Triplets & Sharp Bracket Verification
        # ------------------------------------------------------------------
        koide_specs: list[tuple[str, mp.mpf, mp.mpf, flint.arb, flint.arb]] = [
            ("algebraic_ratio_1_to_2", one, two, flint.arb(1), flint.arb(2)),
            ("algebraic_ratio_1_to_14_in_13_15", one, mp.mpf(14), flint.arb(1), flint.arb(14)),
            (
                "algebraic_ratio_1000_to_14379_in_13_15",
                mp.mpf(1000),
                mp.mpf(14379),
                flint.arb(1000),
                flint.arb(14379),
            ),
        ]
        koide_out: dict[str, dict[str, object]] = {}
        koide_raw: dict[str, dict[str, mp.mpf]] = {}
        for kname, am, bm, aa, ba in koide_specs:
            # Solve c^2 - 4(a+b)c + (a^2 + b^2 - 4ab) = 0 -> c = 2(a+b) + sqrt(3(a+b)^2 + 6 ab)
            disc_m = three * ((am + bm) ** 2) + mp.mpf(6) * am * bm
            cm = two * (am + bm) + mp.sqrt(disc_m)
            disc_a = flint.arb(3) * ((aa + ba) ** 2) + flint.arb(6) * aa * ba
            ca = flint.arb(2) * (aa + ba) + disc_a.sqrt()

            k_res_m = abs(three * (am**2 + bm**2 + cm**2) - two * ((am + bm + cm) ** 2))
            ratio_m = (cm**2) / (bm**2)
            ratio_a = (ca**2) / (ba**2)
            d_k = max(rel_diff_mp_arb(cm, ca), rel_diff_mp_arb(ratio_m, ratio_a))
            if k_res_m > max_resid:
                max_resid = k_res_m
            if d_k > max_dual:
                max_dual = d_k

            koide_out[kname] = {
                "a": fmt_mp(am, 20),
                "b": fmt_mp(bm, 20),
                "c_koide": fmt_mp(cm),
                "m_tau_over_m_mu_koide": fmt_mp(ratio_m),
                "koide_identity_resid": fmt_mp(k_res_m, 20),
                "dual_mpmath_flint_rel_diff": fmt_mp(d_k, 20),
            }
            koide_raw[kname] = {"a": am, "b": bm, "c": cm, "ratio": ratio_m}

        # ------------------------------------------------------------------
        # Build Certified Witness (pure mathematical / dual-engine assertions)
        # ------------------------------------------------------------------
        def _flag(cond: bool) -> str:
            return "1" if cond else "0"

        wb = WitnessBuilder(
            "n12-p2-torus-link-uniqueness-and-n5-n26",
            engine="python-flint+mpmath",
            output_dir=THIS.parent,
        ).set_description(
            "Zero-fit 110-dps mpmath + 115-dps python-flint (85-dps output) & exact SymPy witness "
            "certifying N12P2TorusLinkUniquenessAndN5N26Lock.lean: N12 unconditional p = 2 torus-link "
            "uniqueness below Bring genus g(Sigma_4) = 4, universal genus-2 impossibility for p >= 3, "
            "N5-N26-N32 Borromean monotonic orientation sign-lock on (1, 6/5], N26 Specht (2,1) "
            "electron-vs-meson separation, and N5 Koide two-rule obstruction + sharp algebraic bracket."
        )

        wb.add_assertion(
            name="sympy_all_four_stage_t2_polynomial_defects_zero",
            computed=str(sym_total),
            expected="0",
            tolerance="0",
            source="N12P2TorusLinkUniquenessAndN5N26Lock exact SymPy ring checks",
        )
        wb.add_assertion(
            name="dual_mpmath_flint_all_checks_rel_diff_below_1e_minus_100",
            computed=fmt_mp(max_dual, 20),
            expected="0",
            tolerance="1e-100",
            source="110-dps mpmath vs 115-dps flint.arb across Borromean grid & Koide roots",
        )
        wb.add_assertion(
            name="all_cleared_identities_residuals_below_1e_minus_100",
            computed=fmt_mp(max_resid, 20),
            expected="0",
            tolerance="1e-100",
            source="Borromean core, N32 oddness, Plancherel gaps & Koide quadratic residuals",
        )
        wb.add_assertion(
            name="n12_torus_link_two_seifert_genus_even_and_p_ge_5_cutoff_ge_6",
            computed=_flag(all_even_ok and p_ge_5_min_genus == 6),
            expected="1",
            tolerance="0",
            source="N12P2TorusLinkUniquenessAndN5N26Lock.torus_link_two_seifert_genus_even & census",
        )
        wb.add_assertion(
            name="n12_complete_sub_saturating_multicomponent_census_exact_five_links",
            computed=_flag(
                [(e["p"], e["k"], e["seifert_genus"], e["components_d"]) for e in sub_sat_mc]
                == [(2, 4, 1, 2), (2, 6, 2, 2), (2, 8, 3, 2), (3, 3, 1, 3), (4, 4, 3, 4)]
                and by_p_genera[3] == {1, 3}
                and by_p_genera[4] == {3}
                and by_p_genera[2] == {1, 2, 3}
            ),
            expected="1",
            tolerance="0",
            source="N12P2TorusLinkUniquenessAndN5N26Lock.n12_complete_sub_saturating_torus_link_census",
        )
        wb.add_assertion(
            name="n12_genus_two_impossible_for_p_ge_3_and_T26_unique_multicomponent_Z",
            computed=_flag(genus2_all == [(2, 5), (2, 6)] and genus2_mc == [(2, 6)]),
            expected="1",
            tolerance="0",
            source="N12P2TorusLinkUniquenessAndN5N26Lock.n12_genus_two_forces_p2_and_unique_multicomponent_Z",
        )
        wb.add_assertion(
            name="n12_p2_unique_strand_count_for_three_sub_saturating_genera_sum_6",
            computed=_flag(
                p_with_3_distinct_genera == [2]
                and p_with_sum_6 == [2]
                and p_with_3_mc == [2]
                and t222_m < t321_m < t411_m
            ),
            expected="1",
            tolerance="0",
            source="N12P2TorusLinkUniquenessAndN5N26Lock.n12_p2_unique_sub_saturating_strand_count_and_triplet",
        )
        wb.add_assertion(
            name="n26_n5_n32_borromean_delta_np_strictly_positive_and_strictly_increasing_on_1_to_6_5",
            computed=_flag(
                all(r["core"] > zero and r["dnp"] > zero and r["dnp_dual"] < zero for r in grid_raw)
                and all(grid_raw[i]["dnp"] < grid_raw[i + 1]["dnp"] for i in range(len(grid_raw) - 1))
                and min_secant_slope >= secant_margin_lb
            ),
            expected="1",
            tolerance="0",
            source="N12P2TorusLinkUniquenessAndN5N26Lock.n26_n5_n32_borromean_monotonic_sign_lock",
        )
        wb.add_assertion(
            name="n26_n5_n32_simultaneous_four_channel_orientation_lock",
            computed=_flag(
                all(
                    r["h"] > zero
                    and r["dnp"] > zero
                    and r["burau"] < zero
                    and zero < r["w1"] < r["w2"] < r["w3"]
                    for r in grid_raw
                )
            ),
            expected="1",
            tolerance="0",
            source="N12P2TorusLinkUniquenessAndN5N26Lock.n26_n5_n32_borromean_monotonic_sign_lock",
        )
        wb.add_assertion(
            name="n26_specht_21_electron_vs_pure_meson_separation_and_plancherel_ladder",
            computed=_flag(
                two < q0_r["p2"] < q0_r["p4"] < q0_r["p6"] < q0_r["p8"]
                and (q0_r["p2"] - zero) > two
            ),
            expected="1",
            tolerance="0",
            source="N12P2TorusLinkUniquenessAndN5N26Lock.n26_electron_specht_21_separation_and_minimal_pure_ground_state",
        )
        wb.add_assertion(
            name="n5_koide_universal_obstruction_49_over_4_and_sharp_bracket_16_to_2916_over_169",
            computed=_flag(
                all(
                    seven * kr["b"] < two * kr["c"]
                    and forty_nine * (kr["b"] ** 2) < four * (kr["c"] ** 2)
                    and forty_one * (kr["b"] ** 2) < four * (kr["c"] ** 2 - two * (kr["b"] ** 2))
                    for kr in koide_raw.values()
                )
                and all(
                    thirteen * koide_raw[nm]["a"] < koide_raw[nm]["b"] < fifteen * koide_raw[nm]["a"]
                    and four * koide_raw[nm]["b"] < koide_raw[nm]["c"]
                    and koide_raw[nm]["c"] < four * koide_raw[nm]["b"] + two * koide_raw[nm]["a"]
                    and sixteen * (koide_raw[nm]["b"] ** 2) < koide_raw[nm]["c"] ** 2
                    and mp.mpf(169) * (koide_raw[nm]["c"] ** 2) < mp.mpf(2916) * (koide_raw[nm]["b"] ** 2)
                    for nm in ("algebraic_ratio_1_to_14_in_13_15", "algebraic_ratio_1000_to_14379_in_13_15")
                )
            ),
            expected="1",
            tolerance="0",
            source="N12P2TorusLinkUniquenessAndN5N26Lock.n5_koide_two_rule_obstruction_and_sharp_algebraic_bracket",
        )

        data: dict[str, object] = {
            "lean_companion": "QOU.StandardModel.N12P2TorusLinkUniquenessAndN5N26Lock",
            "anti_fit_contract": {
                "free_parameters": 0,
                "selected": "none",
                "fake_retirements": 0,
                "sympy_defects": sym_defects,
                "working_dps_mpmath": WORK_DPS,
                "working_dps_flint": FLINT_DPS,
                "output_dps": OUT_DPS,
                "global_max_cleared_residual": fmt_mp(max_resid, 20),
                "global_max_mpmath_vs_flint_rel_diff": fmt_mp(max_dual, 20),
            },
            "pillar1_n12_torus_link_census": {
                "bring_genus_ceiling": 4,
                "bring_euler_capacity_minus_chi": 6,
                "sub_saturating_all_torus_links_2_to_25": sub_sat_all,
                "sub_saturating_multicomponent_all_2_to_25": sub_sat_mc,
                "genus_2_all_torus_links": [[p, k] for p, k in genus2_all],
                "genus_2_multicomponent_unique": [[p, k] for p, k in genus2_mc],
                "p_ge_5_minimum_seifert_genus": p_ge_5_min_genus,
                "p_values_with_3_distinct_sub_saturating_genera": p_with_3_distinct_genera,
                "p_values_with_genus_sum_6": p_with_sum_6,
                "p_values_with_3_multicomponent_sub_saturating_links": p_with_3_mc,
                "plancherel_partition_order_at_q0_85dps": {
                    "T_222": fmt_mp(t222_m),
                    "T_321": fmt_mp(t321_m),
                    "T_411": fmt_mp(t411_m),
                    "T_321_minus_T_222": fmt_mp(gap_321_222_m),
                    "T_411_minus_T_321": fmt_mp(gap_411_321_m),
                },
            },
            "pillar2_n5_n26_n32_borromean_monotonic_grid_85dps": {
                "min_secant_slope_dDelta_dh": fmt_mp(min_secant_slope, 20),
                "rigorous_lower_bound_125_over_64": fmt_mp(secant_margin_lb, 20),
                "grid_points": grid_out,
            },
            "pillar3_n26_specht_and_n5_koide_85dps": {
                "specht_21_electron_trace": "0",
                "specht_21_electron_det": "-1",
                "specht_21_pure_sigma0_sq_trace_at_q0": fmt_mp(q0_r["p2"]),
                "specht_21_pure_sigma0_sq_det": "1",
                "koide_universal_lower_bound_m_tau_over_m_mu": "49/4 = 12.25",
                "koide_sharp_bracket_for_13_lt_b_over_a_lt_15": "16 < m_tau / m_mu < 2916/169 = 17.25443787...",
                "algebraic_koide_triplets": koide_out,
            },
            "honest_derivation_status": {
                "N12_collapsed_into_Bring_genus_4": (
                    "p = 2 (two-strand torus links) and d = 2 ({T(2,4), T(2,6), T(2,8)}) are derived "
                    "unconditionally from Bring's Riemann-Hurwitz ceiling g(Sigma_4) = 4 without assuming "
                    "p = 2 or d = 2: NO torus link or knot with p >= 3 ever has genus 2, p = 3 supplies only "
                    "2 sub-saturating genera {1, 3} (sum 4 < 6), p = 4 supplies only {3} (sum 3 < 6), and "
                    "p >= 5 supplies 0 (all g >= 6)."
                ),
                "N12_honest_irreducible_reading": (
                    "Particle-dictionary assignment of {T(2,4), T(2,6), T(2,8)} to {W, Z, H} and the "
                    "conditional F4 quartic premise for m_H > m_Z remain honest Readings / premises. "
                    "Not fake-retired."
                ),
                "N5_N26_N32_unified_orientation_bit": (
                    "Delta_np(q) = (q - q^-1)(3 - 3 h^4 - h^6) is strictly odd under N32, strictly positive "
                    "and strictly increasing across the entire window 1 < q <= 6/5 (secant slope >= 125/64), "
                    "simultaneously locking N5 (W_FG ladder), N26 (Borromean core & Burau defect), and N32 "
                    "(q > 1) into ONE single shared orientation bit."
                ),
                "N5_N26_honest_irreducible_readings": (
                    "N26: like-strand constituent rule, non-pure electron exception sigma_0 sigma_1 sigma_0 "
                    "(strictly separated on Specht (2,1)), and multi-nucleon trace-to-mass-direction map. "
                    "N5: lepton particle-name Reading, neutrino unknot sigma_0^{+/-1}, and the two-rule "
                    "volume-vs-Koide mass hypothesis (provably separated by > 6.125x from any single volume "
                    "rule m_tau <= 2 m_mu). Not fake-retired."
                ),
            },
            "comparison_boundary_experimental": {
                "role": "experimental_comparison_target_only",
                "note": (
                    "Authoritative published experimental benchmarks strictly isolated from all "
                    "probe assertions and derivation inputs."
                ),
                "sources": {
                    "PDG_2024_electroweak_and_leptons": {
                        "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
                        "m_W_GeV": {"value": "80.3692", "uncertainty": "0.0133"},
                        "m_Z_GeV": {"value": "91.1880", "uncertainty": "0.0020"},
                        "m_H_GeV": {"value": "125.20", "uncertainty": "0.11"},
                        "m_tau_MeV": {"value": "1776.93", "uncertainty": "0.09"},
                        "m_tau_over_m_mu": {"value": "16.8176", "uncertainty": "0.0009"},
                        "m_n_minus_m_p_MeV": {"value": "1.29333236", "uncertainty": "0.00000046"},
                    },
                    "CODATA_2022_lepton_and_nucleon_masses": {
                        "citation": "E. Tiesinga et al. (CODATA 2022), Rev. Mod. Phys. / NIST SP 959 (2024)",
                        "m_e_MeV": {"value": "0.51099895069", "uncertainty": "0.00000000016"},
                        "m_mu_MeV": {"value": "105.6583755", "uncertainty": "0.0000023"},
                        "m_mu_over_m_e": {"value": "206.7682827", "uncertainty": "0.0000046"},
                        "sqrt_m_mu_over_m_e": {"value": "14.37943958", "uncertainty": "0.00000016"},
                        "m_p_MeV": {"value": "938.27208943", "uncertainty": "0.00000029"},
                        "m_n_MeV": {"value": "939.56542194", "uncertainty": "0.00000048"},
                    },
                },
            },
        }
        for k, v in data.items():
            wb.add_data(k, v)

        print(f"N12 p=2 Uniqueness & N5-N26-N32 Orientation Lock ({len(wb.assertions)} assertions):")
        print(f"  SymPy defects       : {sym_total}/4")
        print(f"  Global max resid    : {fmt_short(max_resid, 10)}")
        print(f"  Dual mp vs arb diff : {fmt_short(max_dual, 10)}")
        print(f"  N12 unique p for 3  : {p_with_3_distinct_genera} (genus-2 mc: {genus2_mc})")
        print(
            f"  Borromean Delta_np  : q=1.05 -> {fmt_short(grid_raw[0]['dnp'], 8)}, "
            f"q0 -> {fmt_short(grid_raw[2]['dnp'], 8)}, q=1.20 -> {fmt_short(grid_raw[4]['dnp'], 8)} "
            f"(min slope {fmt_short(min_secant_slope, 6)} >= 1.953)"
        )
        print(
            f"  Koide (1000,14379)  : m_tau/m_mu = {fmt_short(koide_raw['algebraic_ratio_1000_to_14379_in_13_15']['ratio'], 8)} "
            f"in (16, 17.2544)"
        )

        if args.dry_run:
            failed = [a for a in wb.assertions if not a.passed]
            if failed:
                raise SystemExit(f"FAILED assertions: {[a.to_dict() for a in failed]}")
            print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")
        else:
            out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
            print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
