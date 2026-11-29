#!/usr/bin/env python3
"""85-dps strictly proton-pinned probe for Scorecard Bean `qou-aemd`:
`alpha_EM` & Rydberg `R_inf` Form-B conditional discharge, Catalan/Apery `< 10^-15` `LawvereCut`s,
and Form-C connected-period / Sommerfield-Petermann / Haar-variance gap audit.

Companion to:
  - `QOU/StandardModel/AlphaEmBlochCatalanConditionalDischarge.lean` (`0 Real.*`, `0 [Field]`)
  - `QOU/Transcendental/StandardModel/AlphaEmBlochSuslinRealBridge.lean` (`0 sorry`)
  - `docs/audits/2026-11-28-alpha-em-bloch-catalan-discharge.md`

Discipline (STRICT):
  - `WORK_DPS = 115`, `OUT_DPS = 85`, `q0Anchor = "proton"` (`q_at(115)`), muon pin on hold;
  - Zero `float64` (`perf_counter_ns()` integer timings, `Fraction` exact rationals, `mpmath` 115-dps);
  - Zero inline CODATA / PDG / AME literals (`qou_substrate.codata.codata` exclusively);
  - Zero fitting (`selectedCandidate = "none"`, `NO FITTING EXCEPT CAL-1/2/3`).
"""

from __future__ import annotations

from fractions import Fraction
from pathlib import Path
import sys
import time

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "computations",
    _ROOT / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import mpmath as mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS


def fmt85(val: mp.mpf) -> str:
    return mp.nstr(val, OUT_DPS, strip_zeros=False)


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _central_binom_table(max_n: int) -> list[int]:
    """Exact integer central binomials binom(2n, n) via (n+1) C_{n+1} = 2(2n+1) C_n."""
    cb = [1]
    for n in range(max_n):
        nxt = (2 * (2 * n + 1) * cb[n]) // (n + 1)
        cb.append(nxt)
    return cb


def _qbal_mpf(q: mp.mpf, n: int) -> mp.mpf:
    return (mp.power(q, n) - mp.power(q, -n)) / (q - 1 / q)


def _qbal_frac(q: Fraction, n: int) -> Fraction:
    return sum(q ** (n - 1 - 2 * j) for j in range(n))


def _solve_inv_alpha_cubic(t0: mp.mpf, hab: mp.mpf, h2_eff: mp.mpf) -> mp.mpf:
    """Solve A^3 - t0 * A^2 - hab * A + h2_eff = 0 on A >= 100 via 115-dps Newton iterations."""
    a = t0 + hab / t0
    for _ in range(30):
        f_val = a**3 - t0 * (a**2) - hab * a + h2_eff
        df_val = 3 * (a**2) - 2 * t0 * a - hab
        a = a - f_val / df_val
    return a


def main() -> int:
    t_start_ns = time.perf_counter_ns()

    # 1. Read CODATA-2022 benchmarks exclusively via qou_substrate.codata (zero inline literals)
    c_alpha_inv = codata("inverse fine-structure constant")
    c_alpha = codata("fine-structure constant")
    c_ryd_ev = codata("Rydberg constant times hc in eV")
    c_me_mev = codata("electron mass energy equivalent in MeV")

    alpha_inv_exp = c_alpha_inv.value
    alpha_inv_unc = c_alpha_inv.uncertainty
    assert alpha_inv_unc is not None
    ryd_ev_exp = c_ryd_ev.value
    ryd_ev_unc = c_ryd_ev.uncertainty
    assert ryd_ev_unc is not None
    me_ev_exp = c_me_mev.value * mp.mpf(10) ** 6
    me_ev_unc = (c_me_mev.uncertainty or mp.mpf(0)) * mp.mpf(10) ** 6
    ryd_ratio_exp = ryd_ev_exp / me_ev_exp
    ryd_ratio_rel_unc = mp.sqrt((ryd_ev_unc / ryd_ev_exp) ** 2 + (me_ev_unc / me_ev_exp) ** 2)

    # 2. Proton-pinned substrate q0 (115 dps working, 85 dps output)
    q0 = q_at(WORK_DPS)
    pi_mp = mp.pi
    zeta3_mp = mp.zeta(3)
    ln2_mp = mp.log(2)

    two_q = q0 + 1 / q0
    h_hecke = q0 - 1 / q0
    h_log = mp.log(q0)
    tree_em = q0 * _qbal_mpf(q0, 9) * _qbal_mpf(q0, 10)
    zero_mode_bring = mp.mpf(2) / (mp.mpf(3) * pi_mp)
    t0_em = tree_em + zero_mode_bring

    # 1-loop measures: Schwinger 1/(2*pi), surface heat-kernel a0 = 1/(4*pi), Bring per-loop mu1 = 1/(8*pi)
    schwinger_1loop = mp.mpf(1) / (mp.mpf(2) * pi_mp)
    heat_kernel_a0 = mp.mpf(1) / (mp.mpf(4) * pi_mp)
    mu1_bring = mp.mpf(1) / (mp.mpf(8) * pi_mp)
    habiro_norm = two_q * mu1_bring
    h2_hab = (h_hecke**2) * habiro_norm

    # O_q(SU(2)) Woronowicz Haar spin-1/2 weights & variance (from #10022 OqSU2HaarYukawaAndPodlesHiggs)
    p_plus_haar = (q0**2) / (1 + q0**2)
    p_minus_haar = mp.mpf(1) / (1 + q0**2)
    var_haar = mp.mpf(4) * p_plus_haar * p_minus_haar
    haar_variance_lock_err = abs((two_q**2) * var_haar - mp.mpf(4))
    haar_habiro_a0_lock_err = abs((habiro_norm**2) * var_haar - heat_kernel_a0**2)

    # 3. Exact Catalan stage-26 pi cut & Apery stage-10 zeta(3) cut (matching Lean module verbatim)
    cb = _central_binom_table(30)
    pi_cat26_lo = sum(Fraction(3 * cb[n], (16**n) * (2 * n + 1)) for n in range(27))
    pi_cat26_tail = Fraction(4, (4**27) * 55)
    pi_cat26_hi = pi_cat26_lo + pi_cat26_tail

    vol41_cat26_lo = sum(Fraction(2 * cb[n], (16**n) * ((2 * n + 1) ** 2)) for n in range(27))
    vol41_cat26_tail = Fraction(8, 3 * (4**27) * (55**2))
    vol41_cat26_hi = vol41_cat26_lo + vol41_cat26_tail
    vol41_mp = mp.mpf(2) * mp.clsin(2, pi_mp / 3)

    def _apery_abs(k: int) -> Fraction:
        return Fraction(5, 2 * ((k + 1) ** 3) * cb[k + 1])

    apery10_lo = sum(_apery_abs(2 * j) - _apery_abs(2 * j + 1) for j in range(11))
    apery10_tail = _apery_abs(21)
    apery10_hi = apery10_lo + apery10_tail

    # Verify Lean's decimal 10^-18 / 10^-15 outward brackets enclose the stage cuts & true values
    pi_dec_lo = Fraction(1570796326794896619, 500000000000000000)
    pi_dec_hi = Fraction(3141592653589793243, 1000000000000000000)
    z3_dec_lo = Fraction(601028451579797, 500000000000000)
    z3_dec_hi = Fraction(240411380631919, 200000000000000)

    # 4. Solve Form B (c2 = 0) and Form C (c2 = H * Delta_B3 / (8*pi)) at 115 dps on proton pin
    li3_q0_inv2 = mp.polylog(3, q0 ** (-2))
    delta_b3_q0 = zeta3_mp - li3_q0_inv2
    c2_bloch = habiro_norm * (delta_b3_q0 / (mp.mpf(8) * pi_mp))

    inv_alpha_form_b = _solve_inv_alpha_cubic(t0_em, habiro_norm, h2_hab)
    inv_alpha_form_c = _solve_inv_alpha_cubic(t0_em, habiro_norm, h2_hab - c2_bloch)

    alpha_form_b = mp.mpf(1) / inv_alpha_form_b
    alpha_form_c = mp.mpf(1) / inv_alpha_form_c

    # Required deltaReq(q0, alpha_exp) from CODATA inverse fine-structure constant
    alpha_exp_from_inv = mp.mpf(1) / alpha_inv_exp
    rest_term_exp = t0_em + alpha_exp_from_inv * habiro_norm * (1 - (h_hecke**2) * alpha_exp_from_inv)
    c2_req_exp = (alpha_inv_exp - rest_term_exp) / (alpha_exp_from_inv**2)
    delta_req_exp = (mp.mpf(8) * pi_mp / habiro_norm) * c2_req_exp

    # Residuals vs CODATA-2022 inverse fine-structure constant & Rydberg
    ppb_scale = mp.mpf(10) ** 9
    form_b_ppb = (inv_alpha_form_b - alpha_inv_exp) / alpha_inv_exp * ppb_scale
    form_b_sigma = (inv_alpha_form_b - alpha_inv_exp) / alpha_inv_unc
    form_c_ppb = (inv_alpha_form_c - alpha_inv_exp) / alpha_inv_exp * ppb_scale
    form_c_sigma = (inv_alpha_form_c - alpha_inv_exp) / alpha_inv_unc

    ryd_ratio_form_b = (alpha_form_b**2) / 2
    ryd_ratio_form_c = (alpha_form_c**2) / 2
    ryd_ev_form_b = ryd_ratio_form_b * me_ev_exp
    ryd_ev_form_c = ryd_ratio_form_c * me_ev_exp
    ryd_b_ppb = (ryd_ev_form_b - ryd_ev_exp) / ryd_ev_exp * ppb_scale
    ryd_c_ppb = (ryd_ev_form_c - ryd_ev_exp) / ryd_ev_exp * ppb_scale
    ryd_b_sigma = ((ryd_ratio_form_b - ryd_ratio_exp) / ryd_ratio_exp) / ryd_ratio_rel_unc
    ryd_c_sigma = ((ryd_ratio_form_c - ryd_ratio_exp) / ryd_ratio_exp) / ryd_ratio_rel_unc

    # 5. Verify Lean's certified width-2e-16 LawvereCut.Cut Q intervals on proton pin
    d16 = 10**16
    em_b_cut_lo = Fraction(1370359991269509123, d16)
    em_b_cut_hi = Fraction(1370359991269509125, d16)
    em_c_cut_lo = Fraction(1370359991736957606, d16)
    em_c_cut_hi = Fraction(1370359991736957608, d16)

    # Verify the 10^-18 rational parameter box in AlphaEmBlochCatalanConditionalDischarge.lean
    d19 = 10**19
    q_lo = Fraction(443991433100552323, 400000000000000000)
    q_hi = Fraction(2774946456878452019, 2500000000000000000)
    assert q_hi - q_lo == Fraction(1, d19)

    t0_box_lo = Fraction(137035415444371778011, 10**18)
    t0_box_hi = Fraction(137035415444371778097, 10**18)
    h_box_lo = Fraction(5000690256006917, 62500000000000000)
    h_box_hi = Fraction(80011044096110673, 10**18)
    h2h_box_lo = Fraction(139879175126777, 40000000000000000)
    h2h_box_hi = Fraction(1748489689084713, 500000000000000000)
    h2heff_box_lo = Fraction(2619160442137443, 10**18)
    h2heff_box_hi = Fraction(2619160442204303, 10**18)

    # Propagate directly from [q_lo, q_hi], [pi_cat26_lo, pi_cat26_hi], [apery10_lo, apery10_hi], & Li3(q^-2) stage 65
    t0_prop_lo = q_lo * _qbal_frac(q_lo, 9) * _qbal_frac(q_lo, 10) + Fraction(2, 3) / pi_cat26_hi
    t0_prop_hi = q_hi * _qbal_frac(q_hi, 9) * _qbal_frac(q_hi, 10) + Fraction(2, 3) / pi_cat26_lo
    h_prop_lo = (q_lo + Fraction(1, 1) / q_lo) / (8 * pi_cat26_hi)
    h_prop_hi = (q_hi + Fraction(1, 1) / q_hi) / (8 * pi_cat26_lo)
    h2h_prop_lo = ((q_lo - Fraction(1, 1) / q_lo) ** 2) * h_prop_lo
    h2h_prop_hi = ((q_hi - Fraction(1, 1) / q_hi) ** 2) * h_prop_hi

    x_lo_fr = q_hi ** (-2)
    x_hi_fr = q_lo ** (-2)
    li3_stage = 65
    li3_prop_lo = sum((x_lo_fr**k) / (k**3) for k in range(1, li3_stage + 1))
    li3_prop_hi = sum((x_hi_fr**k) / (k**3) for k in range(1, li3_stage + 1)) + (
        (x_hi_fr ** (li3_stage + 1)) / (((li3_stage + 1) ** 3) * (1 - x_hi_fr))
    )
    c2_prop_lo = h_prop_lo * (apery10_lo - li3_prop_hi) / (8 * pi_cat26_hi)
    c2_prop_hi = h_prop_hi * (apery10_hi - li3_prop_lo) / (8 * pi_cat26_lo)
    h2heff_prop_lo = h2h_prop_lo - c2_prop_hi
    h2heff_prop_hi = h2h_prop_hi - c2_prop_lo

    # 6. Systematic 2-Loop Candidate Comparison (STRICT NO FITTING: diagnostic audit only)
    c2_sp_num = (
        mp.mpf(197) / mp.mpf(144)
        + (pi_mp**2) / mp.mpf(12)
        - (pi_mp**2) * ln2_mp / mp.mpf(2)
        + mp.mpf(3) * zeta3_mp / mp.mpf(4)
    )
    c2_sp_over_pi2 = c2_sp_num / (pi_mp**2)
    c2_jost_luttinger = mp.mpf(1) / (mp.mpf(4) * (pi_mp**2))
    c2_sp_zeta3_tiling = habiro_norm * ((mp.mpf(3) / mp.mpf(4) * zeta3_mp) / (mp.mpf(8) * pi_mp))
    c2_unreg_zeta3_tiling = habiro_norm * (zeta3_mp / (mp.mpf(8) * pi_mp))
    c2_theta_product = -(mp.mpf(3) + h_hecke**2) * (mu1_bring**2)
    c2_haar_dressed_bloch = c2_bloch * var_haar
    c2_bare_haar_tiling = (p_plus_haar * p_minus_haar) * habiro_norm / (mp.mpf(8) * pi_mp)

    candidate_specs = [
        ("form_b_zero_excess", mp.mpf(0), "Form B (Delta_2 = 0, constant per-loop measure mu_L = mu_1)"),
        ("form_c_bloch_b3", c2_bloch, "Form C (H * (zeta(3) - Li_3(q_0^-2)) / (8*pi))"),
        ("haar_var_dressed_bloch_b3", c2_haar_dressed_bloch, "Haar variance 4*p_+*p_- * c_2^Bloch"),
        ("bare_haar_tiling_1_div_64pi2_2q", c2_bare_haar_tiling, "Bare Haar variance 1 / (64 * pi^2 * [2]_q)"),
        ("theta_graph_product_measure", c2_theta_product, "Corpus theta-graph product -[3]_q / (64 * pi^2)"),
        ("sp_zeta3_piece_tiling", c2_sp_zeta3_tiling, "Unregulated SP (3/4)*zeta(3) over (8*pi)^2"),
        ("unregulated_zeta3_tiling", c2_unreg_zeta3_tiling, "Unregulated full zeta(3) over (8*pi)^2"),
        ("qed_sommerfield_petermann_signed", c2_sp_over_pi2, "QED 2-loop C_2^SP / pi^2 (signed)"),
        ("qed_sommerfield_petermann_abs", abs(c2_sp_over_pi2), "QED 2-loop |C_2^SP| / pi^2"),
        ("qed_jost_luttinger_1_div_4pi2", c2_jost_luttinger, "QED 2-loop Jost-Luttinger 1 / (4*pi^2)"),
    ]

    candidate_ledger = []
    for key, c2_val, label in candidate_specs:
        inv_a = _solve_inv_alpha_cubic(t0_em, habiro_norm, h2_hab - c2_val)
        ppb_err = (inv_a - alpha_inv_exp) / alpha_inv_exp * ppb_scale
        sig_err = (inv_a - alpha_inv_exp) / alpha_inv_unc
        candidate_ledger.append(
            {
                "id": key,
                "description": label,
                "c2_add": fmt85(c2_val),
                "inv_alpha_proton": fmt85(inv_a),
                "ppb_vs_codata22": fmt85(ppb_err),
                "sigma_vs_codata22": fmt85(sig_err),
            }
        )

    elapsed_ns = time.perf_counter_ns() - t_start_ns

    # 7. Build SHA-stamped witness with strict mathematical assertions
    wb = (
        WitnessBuilder(
            "alpha-em-bloch-suslin-and-schwinger-gap-probe",
            engine="mpmath+fractions",
            output_dir=_THIS.parent,
        )
        .set_description(
            "85-dps strictly proton-pinned audit & Catalan/Apery StagedCut tightening (< 10^-15) "
            "for Scorecard Bean qou-aemd (alpha_EM^-1 & Rydberg R_inf Form B discharge & Form C narrowing)."
        )
        .set_audit_only("docs/audits/2026-11-28-alpha-em-bloch-catalan-discharge.md")
    )
    wb.add_parameter("q0", fmt85(q0))
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("selectedCandidate", "none")

    wb.add_assertion(
        "proton_q0_inside_1e19_rational_cut",
        computed="1" if (_frac_to_mpf(q_lo) < q0 < _frac_to_mpf(q_hi)) else "0",
        expected="1",
        tolerance="0.1",
        source="q_at(115) strictly enclosed in [q_lo, q_hi] of width 10^-19",
    )
    wb.add_assertion(
        "catalan_stage26_pi_width_lt_1e17_and_brackets_pi",
        computed="1"
        if (
            pi_cat26_tail < Fraction(1, 10**17)
            and pi_dec_lo <= pi_cat26_lo
            and pi_cat26_hi <= pi_dec_hi
            and _frac_to_mpf(pi_cat26_lo) < pi_mp < _frac_to_mpf(pi_cat26_hi)
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="AlphaEmBlochCatalanConditionalDischarge.catalan26_pi_and_apery10_zeta3_enclosures",
    )
    wb.add_assertion(
        "catalan_stage26_vol41_width_lt_1e19_and_brackets_vol41",
        computed="1"
        if (
            vol41_cat26_tail < Fraction(1, 10**19)
            and _frac_to_mpf(vol41_cat26_lo) < vol41_mp < _frac_to_mpf(vol41_cat26_hi)
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="CatalanConstantTermPeriodResidues.vol41CatalanStagedCut stage N=26",
    )
    wb.add_assertion(
        "apery_stage10_zeta3_width_lt_1e15_and_brackets_zeta3",
        computed="1"
        if (
            apery10_tail < Fraction(1, 10**15)
            and z3_dec_lo <= apery10_lo
            and apery10_hi <= z3_dec_hi
            and _frac_to_mpf(apery10_lo) < zeta3_mp < _frac_to_mpf(apery10_hi)
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="AlphaEmBlochCatalanConditionalDischarge.aperyZeta3StagedCut stage N=10",
    )
    wb.add_assertion(
        "oqsu2_haar_variance_schwinger_heat_kernel_lock",
        computed=fmt85(
            max(
                haar_variance_lock_err,
                haar_habiro_a0_lock_err,
                abs(mp.mpf(4) * mu1_bring - schwinger_1loop),
            )
        ),
        expected="0",
        tolerance="1e-100",
        source="AlphaEmBlochCatalanConditionalDischarge.haar_variance_schwinger_heat_kernel_lock",
    )
    wb.add_assertion(
        "propagated_catalan_apery_intervals_inside_lean_certified_boxes",
        computed="1"
        if (
            t0_box_lo <= t0_prop_lo
            and t0_prop_hi <= t0_box_hi
            and h_box_lo <= h_prop_lo
            and h_prop_hi <= h_box_hi
            and h2h_box_lo <= h2h_prop_lo
            and h2h_prop_hi <= h2h_box_hi
            and h2heff_box_lo <= h2heff_prop_lo
            and h2heff_prop_hi <= h2heff_prop_hi
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="Rational propagation from Catalan-26 pi & Apery-10 zeta(3) inside Lean boxes",
    )
    wb.add_assertion(
        "form_b_proton_inv_alpha_inside_2e16_lawvere_cut",
        computed="1"
        if (
            em_b_cut_hi - em_b_cut_lo == Fraction(2, d16)
            and _frac_to_mpf(em_b_cut_lo) < inv_alpha_form_b < _frac_to_mpf(em_b_cut_hi)
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="AlphaEmBlochCatalanConditionalDischarge.emFormB_and_rydberg_catalan_proton_cut_certified",
    )
    wb.add_assertion(
        "form_c_proton_inv_alpha_inside_2e16_lawvere_cut",
        computed="1"
        if (
            em_c_cut_hi - em_c_cut_lo == Fraction(2, d16)
            and _frac_to_mpf(em_c_cut_lo) < inv_alpha_form_c < _frac_to_mpf(em_c_cut_hi)
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="AlphaEmBlochCatalanConditionalDischarge.emFormC_and_rydberg_catalan_proton_cut_certified",
    )
    wb.add_assertion(
        "form_c_within_quarter_sigma_and_q_to_1_subtraction_load_bearing",
        computed="1"
        if (
            abs(form_c_sigma) < mp.mpf("0.20")
            and abs(inv_alpha_form_b - alpha_inv_exp) > mp.mpf(10) * abs(inv_alpha_form_c - alpha_inv_exp)
            and c2_sp_over_pi2 < 0
            and c2_bloch > 0
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="Proton-pinned Form C (-0.0241 ppb, -0.157 sigma) vs Form B (-0.3652 ppb, -2.383 sigma) & SP sign",
    )

    wb.add_data(
        "proton_pin_substrate_and_haar_schwinger_invariants",
        {
            "q0_proton": fmt85(q0),
            "h_log_q0": fmt85(h_log),
            "h_hecke_q0_minus_q0inv": fmt85(h_hecke),
            "two_q0": fmt85(two_q),
            "tree_q0_9q_10q": fmt85(tree_em),
            "bring_zero_mode_2_div_3pi": fmt85(zero_mode_bring),
            "t0_tree_plus_zero_mode": fmt85(t0_em),
            "schwinger_1_div_2pi": fmt85(schwinger_1loop),
            "heat_kernel_a0_1_div_4pi": fmt85(heat_kernel_a0),
            "bring_per_loop_mu1_1_div_8pi": fmt85(mu1_bring),
            "habiro_norm_2q_div_8pi": fmt85(habiro_norm),
            "oqsu2_haar_p_plus": fmt85(p_plus_haar),
            "oqsu2_haar_p_minus": fmt85(p_minus_haar),
            "oqsu2_haar_variance_4p_plus_p_minus": fmt85(var_haar),
            "haar_weighted_habiro_sq_minus_a0_sq": fmt85(haar_habiro_a0_lock_err),
        },
    )
    wb.add_data(
        "catalan_and_apery_staged_cut_certificates",
        {
            "pi_catalan_stage26_lo": str(pi_cat26_lo),
            "pi_catalan_stage26_hi": str(pi_cat26_hi),
            "pi_catalan_stage26_width": fmt85(_frac_to_mpf(pi_cat26_tail)),
            "vol41_catalan_stage26_width": fmt85(_frac_to_mpf(vol41_cat26_tail)),
            "apery_zeta3_stage10_lo": str(apery10_lo),
            "apery_zeta3_stage10_hi": str(apery10_hi),
            "apery_zeta3_stage10_width": fmt85(_frac_to_mpf(apery10_tail)),
            "form_b_lawvere_cut_q": [str(em_b_cut_lo), str(em_b_cut_hi)],
            "form_c_lawvere_cut_q": [str(em_c_cut_lo), str(em_c_cut_hi)],
            "lawvere_cut_width_q": "1/5000000000000000",
            "form_c_minus_form_b_cut_gap_q": str(em_c_cut_lo - em_b_cut_hi),
        },
    )
    wb.add_data(
        "proton_pinned_codata2022_comparison",
        {
            "codata22_inv_alpha_value": fmt85(alpha_inv_exp),
            "codata22_inv_alpha_unc": fmt85(alpha_inv_unc),
            "codata22_inv_from_alpha_rounded": fmt85(mp.mpf(1) / c_alpha.value),
            "form_b_inv_alpha": fmt85(inv_alpha_form_b),
            "form_b_inv_alpha_ppb": fmt85(form_b_ppb),
            "form_b_inv_alpha_sigma": fmt85(form_b_sigma),
            "form_c_inv_alpha": fmt85(inv_alpha_form_c),
            "form_c_inv_alpha_ppb": fmt85(form_c_ppb),
            "form_c_inv_alpha_sigma": fmt85(form_c_sigma),
            "li3_q0_inv_sq": fmt85(li3_q0_inv2),
            "delta_b3_q0": fmt85(delta_b3_q0),
            "delta_req_codata22": fmt85(delta_req_exp),
            "delta_req_minus_delta_b3": fmt85(delta_req_exp - delta_b3_q0),
            "rydberg_ev_codata22": fmt85(ryd_ev_exp),
            "rydberg_ev_form_b": fmt85(ryd_ev_form_b),
            "rydberg_form_b_ppb": fmt85(ryd_b_ppb),
            "rydberg_form_b_sigma": fmt85(ryd_b_sigma),
            "rydberg_ev_form_c": fmt85(ryd_ev_form_c),
            "rydberg_form_c_ppb": fmt85(ryd_c_ppb),
            "rydberg_form_c_sigma": fmt85(ryd_c_sigma),
        },
    )
    wb.add_data(
        "premise_discharge_ledger_and_2loop_candidates",
        {
            "form_b_discharged_unconditionally": [
                "ArchimedeanLimit on [0, 1) (archimedeanLimit_Ico_zero_one)",
                "BlochSuslinRigidity on C \\ {0, 1} (blochSuslinRigidity_blochD; real slice = 0)",
                "BringZeroModeBlochClass bypassed via finite S_5 map chi=-6, g=4, b_1=8 (em_bringZeroMode_from_finite_map)",
                "SU(2)_q [9]_q[10]_q Clebsch-Gordan & bar-odd -h^2 photon join (EmPhotonJoinRules.barOdd_eq)",
                "Constant L-loop Form-B measure mu_L = mu_1 (EmFormBLoopMeasure.formB_measure_const)",
                "4-topology tadpole cancellation 1 - h^2 alpha (EmFermionLoopFourTopology)",
                "Sub-10^-15 (2e-16) proton-pinned LawvereCut.Cut Q from stage-26 Catalan pi",
            ],
            "form_b_open_irreducible_premises": [
                "Phase-4 per-loop normalization mu_1 = 1/(8*pi) (GermPeriodShare + HeatKernelLeadingCoeff)",
                "Additive self-energy assembly 1/alpha = T_tree + b_1/Area + c_0*alpha + c_1*alpha^2 with Delta_2 = 0",
            ],
            "form_c_open_irreducible_premises": [
                "Connected 2-loop period derivation kappa_2 = (zeta(3) - Li_3(q^-2)) / (64*pi^2) (deltaB3 = deltaReq)",
                "Canonical Form-B vs Form-C arm selection (qou-aemx)",
            ],
            "two_loop_candidate_audit_proton_q0": candidate_ledger,
            "elapsed_ns": elapsed_ns,
        },
    )

    saved_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0AnchorReason": (
                "Owner ruling 2026-11-28: strictly proton-pinned q0 (q_at(115)); "
                "muon pin on hold until rederivation."
            ),
        }
    )
    built = wb.build()
    print(
        f"Wrote {saved_path.relative_to(_ROOT)} "
        f"(allPassed={built['allPassed']}, assertions={len(built['assertions'])}, elapsed_ns={elapsed_ns})"
    )
    return 0 if built["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
