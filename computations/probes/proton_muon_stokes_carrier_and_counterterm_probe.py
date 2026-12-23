#!/usr/bin/env python3
"""85-dps zero-fit probe for the +211.21 ppb proton-muon tension, Stokes A-hat^2 split, & factor-2 bond duality.

Evaluates three coupled zero-fit mathematical/comparison questions at 85 decimal digits
(`output_dps = 50`, canonical proton anchor `q0Anchor = "proton"`, zero empirical fitting beyond
CAL-1/2/3, zero float64 literals):

1. Part A (`qou-2002` / `qou-wp3h` — Figure-Eight Carrier & Euler-Maclaurin `Ahat(ln q)^2` Split):
   - Certifies the exact identity
         Vol(4_1) / hbar_q^2 = Vol(4_1) * (q / (ln q)^2) * Ahat(ln q)^2
     at proton-pinned `q0` (`< 10^-80`), together with the Bernoulli series expansions
         Ahat(t)^(-2) = 1 + t^2/12 + t^4/360 + t^6/20160 + ...
         Ahat(t)^2    = 1 - t^2/12 + t^4/240 - t^6/6048  + ...
     and the cleared-denominator divided-power identity through degree 8.
   - Evaluates all parameter-free `4_1` carrier candidates (discrete Jackson step `Vol/hbar_q^2`,
     mixed Stokes `q Vol/(ln q)^2`, pure log `Vol/(ln q)^2`, Andersen-Kashaev / Dimofte-Garoufalidis
     state integral `-d_{hbar_q} log Z_AK` through 2 loops, and Kashaev invariant `-d_{hbar_q} log J_N`),
     both at fixed proton-pinned `q0` and under proton re-pinning (tracking the induced shift on
     derived Form B `alpha_EM^{-1}(q)`).

2. Part B (`qou-wp3h` / `qou-2002` — Parameter-Free `H_3` Plancherel, Radiative, & GPMT Counterterms):
   - Uses ONLY the QOU-derived Form B Bring-Schwinger fine-structure root `alpha_q = alpha_EM^{Form B}(q)`
     (with CODATA 2022 `alpha_EM` reported solely as a secondary comparison cross-check).
   - Evaluates all parameter-free subtraction/carrier shifts (`12 -> 12 - delta_k(q)` under Route B-I
     proton re-pinning AND Route B-II free-muon dressing at fixed proton-pinned `q0`):
       * `B1`: Classical `S_3` sign-rep Plancherel `(alpha_q / pi) * (1/6)`
       * `B2`: Asymmetric Iwahori-Hecke `H_3` sign-rep Plancherel `(alpha_q / pi) * q^3 / ((1+q)(1+q+q^2))`
       * `B3`: Bar-dual Iwahori-Hecke `H_3` trivial-rep Plancherel `(alpha_q / pi) * 1 / ((1+q)(1+q+q^2))`
       * `B4`: Quadratic `H_3` sign-rep Plancherel `(alpha_q / pi) * q^6 / ((1+q^2)(1+q^2+q^4))`
       * `B5`: Balanced reciprocal `q`-factorial `(alpha_q / pi) / [3]_q!`
       * `B6`: Borromean 1-loop NZ torsion (`pandey-wong-2023`, `-log 16` constant -> `0` derivative)
       * `B7`: Standard QED 1-loop Schwinger factor `alpha_q / (2 pi)` relative shift.

3. Part C (`qou-9lew` — Site-vs-Bond Handshaking Factor `2` & Light-Nuclear `2H, 3H, 3He, 4He` Evaluation):
   - Verifies exact combinatorial factor `2` (`siteIncidentSum = 2 * unorderedBondSum`) on open
     chains (`A = 2, 3, 4`), triangle `K_3`, tetrahedron `K_4`, and regular lattices in exact
     rational arithmetic (`fractions.Fraction`), plus polyhedral pairing `Vol(B_3) = 8G = 2 V_oct`.
   - Evaluates unordered bond counts (`A - 1` open-chain and `C(A, 2)` tetrahedral clique) versus
     site-summed `2x` counts directly against AME2020 binding energies `B(2H), B(3H), B(3He), B(4He)`
     (never against empirical SEMF `a_V`).

Lean companion: `folio/quantum-observable-universe/lean/QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean`.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
    "computations/probes",
):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at, vol_4_1_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

COMPUTE_DPS = 85
OUTPUT_DPS = 50


def fmt_mp(x: mp.mpf, dps: int = OUTPUT_DPS) -> str:
    """Format an `mpf` to `dps` significant digits with zero float64 conversion."""
    return mp.nstr(x, dps)


def f_bor_mp(q: mp.mpf) -> mp.mpf:
    """Exact Convention-D Borromean Markov factor `F_Bor(q) = tr_M(beta_Bor) * [3]_q! / q^3`."""
    one = mp.mpf(1)
    h = q - one / q
    h2 = h * h
    tr_bor = (mp.mpf(4) + h2 - mp.mpf(3) * (h2 ** 2) - (h2 ** 3)) / (h2 + mp.mpf(4))
    q_fact3 = (q ** 2 + one + q ** (-2)) * (q + one / q)
    return tr_bor * q_fact3 / (q ** 3)


def solve_form_b_alpha_inv(q_val: mp.mpf) -> mp.mpf:
    """Solve QOU Form-B Bring-Schwinger cubic for `alpha_EM^{-1}(q)` at `COMPUTE_DPS`."""
    with mp.workdps(COMPUTE_DPS + 15):
        q = +mp.mpf(q_val)
        one = mp.mpf(1)
        h = q - one / q
        h2 = h * h
        two_q = q + one / q
        q9 = (q ** 9 - q ** (-9)) / h
        q10 = (q ** 10 - q ** (-10)) / h
        t_term = q * q9 * q10 + mp.mpf(2) / (mp.mpf(3) * mp.pi)
        h_term = two_q / (mp.mpf(8) * mp.pi)
        a = (-t_term + mp.sqrt(t_term * t_term + mp.mpf(4) * h_term)) / (
            mp.mpf(2) * h_term
        )
        for _ in range(40):
            fa = -h_term * h2 * (a ** 3) + h_term * (a ** 2) + t_term * a - one
            dfa = (
                -mp.mpf(3) * h_term * h2 * (a ** 2)
                + mp.mpf(2) * h_term * a
                + t_term
            )
            da = fa / dfa
            a -= da
            if abs(da) < mp.mpf(10) ** (-(COMPUTE_DPS + 5)):
                break
        return +(one / a)


def solve_proton_pin_for_carrier_and_k(
    carrier_fn,
    k_sub_fn,
    mp_me_target: mp.mpf,
    q_init: mp.mpf,
) -> mp.mpf:
    """Newton/secant solve of `2 * carrier(q) * F_Bor(q) - k_sub(q) = m_p/m_e` at 85+15 dps."""
    with mp.workdps(COMPUTE_DPS + 15):
        def resid(q_val: mp.mpf) -> mp.mpf:
            return mp.mpf(2) * carrier_fn(q_val) * f_bor_mp(q_val) - k_sub_fn(q_val) - mp_me_target

        q_curr = +q_init
        step = mp.mpf(10) ** (-25)
        for _ in range(45):
            f0 = resid(q_curr)
            if abs(f0) < mp.mpf(10) ** (-(COMPUTE_DPS + 5)):
                break
            df = (resid(q_curr + step) - resid(q_curr - step)) / (mp.mpf(2) * step)
            dq = f0 / df
            q_curr -= dq
            if abs(dq) < mp.mpf(10) ** (-(COMPUTE_DPS + 5)):
                break
        return +q_curr


def load_ame2020_light_nuclei(path: Path) -> dict[str, dict[str, str]]:
    """Load `2H, 3H, 3He, 4He` from `ame2020.json` with `parse_float=str` (zero Python floats)."""
    raw = json.loads(path.read_text(encoding="utf-8"), parse_float=str)
    targets = {(1, 2): "2H", (1, 3): "3H", (2, 3): "3He", (2, 4): "4He"}
    out: dict[str, dict[str, str]] = {}
    for entry in raw["entries"]:
        key = (int(entry["Z"]), int(entry["A"]))
        if key in targets:
            out[targets[key]] = {
                "Z": str(entry["Z"]),
                "A": str(entry["A"]),
                "N": str(entry["N"]),
                "binding_energy_total_keV": str(entry["binding_energy_total_keV"]),
                "binding_energy_per_A_keV": str(entry["binding_energy_per_A_keV"]),
                "binding_energy_per_A_unc_keV": str(entry["binding_energy_per_A_unc_keV"]),
            }
    return out


def verify_divided_power_cleared_denom_exact() -> dict[str, object]:
    """Verify exact cleared-denominator divided-power coefficients through degree 8 over Z."""
    def binom(m: int, n: int) -> int:
        num = 1
        den = 1
        for j in range(1, m + 1):
            num *= n + j
            den *= j
        return num // den

    deg2_lhs = 2 * 210
    deg2_rhs = 210 * binom(1, 1)
    deg4 = (2 * (-35)) * binom(2, 2) + (2 * 210)
    deg6 = (2 * 21) * binom(2, 4) + (2 * (-35)) * binom(4, 2) + (2 * 210)
    deg8 = (
        (2 * (-25)) * binom(2, 6)
        + (2 * 21) * binom(4, 4)
        + (2 * (-35)) * binom(6, 2)
        + (2 * 210)
    )
    return {
        "deg2_coeff_of_gamma2_lhs": deg2_lhs,
        "deg2_coeff_of_gamma2_rhs": deg2_rhs,
        "deg4_coeff_of_gamma4": deg4,
        "deg6_coeff_of_gamma6": deg6,
        "deg8_coeff_of_gamma8": deg8,
        "all_higher_degrees_vanish_through_8": (
            deg2_lhs == deg2_rhs and deg4 == 0 and deg6 == 0 and deg8 == 0
        ),
    }


def main() -> int:
    with mp.workdps(max(COMPUTE_DPS, mp.mp.dps)):
        return _run_main()


def _run_main() -> int:
    t0 = time.time()

    one = mp.mpf(1)
    two = mp.mpf(2)
    six = mp.mpf(6)
    twelve = mp.mpf(12)
    billion = mp.mpf(10) ** 9
    million = mp.mpf(10) ** 6

    # Authoritative CODATA 2022 entries (loaded at 85 dps via string parser, zero float64)
    p_e_entry = codata("proton-electron mass ratio")
    mu_e_entry = codata("muon-electron mass ratio")
    me_mev_entry = codata("electron mass energy equivalent in MeV")
    mmu_mev_entry = codata("muon mass energy equivalent in MeV")
    alpha_inv_entry = codata("inverse fine-structure constant")

    mp_me_exp = p_e_entry.value
    mp_me_unc = p_e_entry.uncertainty
    mmu_me_exp = mu_e_entry.value
    mmu_me_unc = mu_e_entry.uncertainty
    me_mev = me_mev_entry.value
    mmu_mev_exp = mmu_mev_entry.value
    mmu_mev_unc = mmu_mev_entry.uncertainty
    alpha_inv_codata = alpha_inv_entry.value
    alpha_inv_codata_unc = alpha_inv_entry.uncertainty

    # Exact geometric periods and proton-pinned q0 at 85 dps
    vol_4_1 = vol_4_1_at(COMPUTE_DPS + 10)
    catalan_g = +mp.catalan
    vol_b3 = mp.mpf(8) * catalan_g
    vol_oct = mp.mpf(4) * catalan_g

    q0 = q_at(COMPUTE_DPS + 10)
    q_mu = q_muon_at(COMPUTE_DPS + 10)
    q0_50_str = fmt_mp(q0, 50)

    t_log_q0 = mp.log(q0)
    hbar_q0 = one - one / q0
    h_q0 = q0 - one / q0
    f_bor_q0 = f_bor_mp(q0)

    # Derived QOU Form B alpha_EM(q0) — zero empirical alpha_EM input
    alpha_inv_form_b_q0 = solve_form_b_alpha_inv(q0)
    alpha_form_b_q0 = one / alpha_inv_form_b_q0
    alpha_form_b_ppb = (alpha_inv_form_b_q0 - alpha_inv_codata) / alpha_inv_codata * billion
    alpha_form_b_sigma = (alpha_inv_form_b_q0 - alpha_inv_codata) / alpha_inv_codata_unc

    # Baseline proton-pinned muon prediction and exact required k_req
    mmu_me_pred_base = vol_4_1 / (hbar_q0 ** 2)
    mmu_me_rel_ppb_base = (mmu_me_pred_base - mmu_me_exp) / mmu_me_exp * billion
    mmu_me_sigma_ratio_base = (mmu_me_pred_base - mmu_me_exp) / mmu_me_unc
    mmu_mev_pred_base = mmu_me_pred_base * me_mev
    mmu_mev_rel_ppb_base = (mmu_mev_pred_base - mmu_mev_exp) / mmu_mev_exp * billion
    mmu_mev_sigma_base = (mmu_mev_pred_base - mmu_mev_exp) / mmu_mev_unc

    k_req = two * mmu_me_exp * f_bor_q0 - mp_me_exp
    delta_k_req = twelve - k_req
    tension_identity_lhs = (mmu_me_pred_base - mmu_me_exp) / mmu_me_exp
    tension_identity_rhs = delta_k_req / (two * mmu_me_exp * f_bor_q0)
    tension_identity_residual = abs(tension_identity_lhs - tension_identity_rhs)

    # -----------------------------------------------------------------------
    # Part A: Stokes / A-hat(ln q)^2 Identity & Figure-Eight Carrier Candidates
    # -----------------------------------------------------------------------
    ahat_q0 = (t_log_q0 / two) / mp.sinh(t_log_q0 / two)
    ahat_sq_q0 = ahat_q0 ** 2
    ahat_inv_sq_q0 = one / ahat_sq_q0
    stokes_mixed_q0 = vol_4_1 * q0 / (t_log_q0 ** 2)
    carrier_stokes_identity_residual = abs(mmu_me_pred_base - stokes_mixed_q0 * ahat_sq_q0)

    # Bernoulli / Euler-Maclaurin series truncations at t = ln(q0)
    t2 = t_log_q0 ** 2
    ahat_inv_sq_jet6 = (
        one
        + t2 / mp.mpf(12)
        + (t2 ** 2) / mp.mpf(360)
        + (t2 ** 3) / mp.mpf(20160)
    )
    ahat_sq_jet6 = (
        one
        - t2 / mp.mpf(12)
        + (t2 ** 2) / mp.mpf(240)
        - (t2 ** 3) / mp.mpf(6048)
    )
    ahat_inv_sq_jet6_err = abs(ahat_inv_sq_q0 - ahat_inv_sq_jet6)
    ahat_sq_jet6_err = abs(ahat_sq_q0 - ahat_sq_jet6)
    dp_exact = verify_divided_power_cleared_denom_exact()

    # Andersen-Kashaev / Dimofte-Garoufalidis 4_1 state-integral 2-loop coefficient a_1 = 11/(72*sqrt(3))
    a1_ak = mp.mpf(11) / (mp.mpf(72) * mp.sqrt(mp.mpf(3)))

    def carrier_discrete(q_val: mp.mpf) -> mp.mpf:
        hb = one - one / q_val
        return vol_4_1 / (hb ** 2)

    def carrier_mixed_stokes(q_val: mp.mpf) -> mp.mpf:
        tl = mp.log(q_val)
        return vol_4_1 * q_val / (tl ** 2)

    def carrier_pure_log(q_val: mp.mpf) -> mp.mpf:
        tl = mp.log(q_val)
        return vol_4_1 / (tl ** 2)

    def carrier_ak_state_integral_2loop(q_val: mp.mpf) -> mp.mpf:
        # log Z_AK(t) = Vol(4_1)/t - (1/2) ln 3 + (11/(72 sqrt(3))) t + O(t^2)
        # M = -d/d(hbar_q) log Z = -q d/dt log Z = q * (Vol(4_1)/t^2 - a_1)
        tl = mp.log(q_val)
        return q_val * (vol_4_1 / (tl ** 2) - a1_ak)

    def carrier_kashaev_asymptotic(q_val: mp.mpf) -> mp.mpf:
        # Garoufalidis-Zagier Kashaev asymptotic: log J_N ~ Vol/t - (3/2) ln t + const + a_1 t
        # M = -q d/dt log J = q * (Vol/t^2 + 3/(2 t) - a_1)
        tl = mp.log(q_val)
        return q_val * (vol_4_1 / (tl ** 2) + mp.mpf(3) / (two * tl) - a1_ak)

    group_a_specs = [
        (
            "A0_discrete_jackson_step",
            "Vol(4_1) / (1 - q^-1)^2  [active CAL-2 carrier]",
            carrier_discrete,
        ),
        (
            "A1_mixed_stokes_continuum",
            "Vol(4_1) * q / (ln q)^2 = (Vol(4_1)/hbar_q^2) * Ahat(ln q)^(-2)",
            carrier_mixed_stokes,
        ),
        (
            "A2_pure_logarithmic",
            "Vol(4_1) / (ln q)^2",
            carrier_pure_log,
        ),
        (
            "A3_andersen_kashaev_state_integral_2loop",
            "q * (Vol(4_1)/(ln q)^2 - 11/(72*sqrt(3)))  [-d_{hbar_q} log Z_AK, 1-loop ln(3)/2 drops]",
            carrier_ak_state_integral_2loop,
        ),
        (
            "A4_kashaev_gz_asymptotic",
            "q * (Vol(4_1)/(ln q)^2 + 3/(2 ln q) - 11/(72*sqrt(3)))  [kappa = 3/2 prefactor]",
            carrier_kashaev_asymptotic,
        ),
    ]

    group_a_results: list[dict[str, str]] = []
    for cid, formula_desc, c_fn in group_a_specs:
        val_q0 = c_fn(q0)
        rel_ppb_q0 = (val_q0 - mmu_me_exp) / mmu_me_exp * billion
        rel_ppm_q0 = (val_q0 - mmu_me_exp) / mmu_me_exp * million
        sig_ratio_q0 = (val_q0 - mmu_me_exp) / mmu_me_unc

        q_repin = solve_proton_pin_for_carrier_and_k(
            c_fn, lambda _q: twelve, mp_me_exp, q0
        )
        val_repin = c_fn(q_repin)
        rel_ppb_repin = (val_repin - mmu_me_exp) / mmu_me_exp * billion
        q_shift_ppm = (q_repin - q0) / q0 * million
        alpha_inv_repin = solve_form_b_alpha_inv(q_repin)
        alpha_repin_ppm = (alpha_inv_repin - alpha_inv_codata) / alpha_inv_codata * million

        group_a_results.append(
            {
                "id": cid,
                "formula": formula_desc,
                "fixed_q0_mmu_me": fmt_mp(val_q0),
                "fixed_q0_rel_ppb": fmt_mp(rel_ppb_q0, 18),
                "fixed_q0_rel_ppm": fmt_mp(rel_ppm_q0, 18),
                "fixed_q0_sigma_ratio": fmt_mp(sig_ratio_q0, 14),
                "repinned_q": fmt_mp(q_repin),
                "repinned_q_shift_ppm": fmt_mp(q_shift_ppm, 18),
                "repinned_mmu_me_rel_ppb": fmt_mp(rel_ppb_repin, 18),
                "repinned_form_b_alpha_inv": fmt_mp(alpha_inv_repin),
                "repinned_form_b_alpha_inv_rel_ppm": fmt_mp(alpha_repin_ppm, 18),
            }
        )

    # -----------------------------------------------------------------------
    # Part B: Parameter-Free H_3 Plancherel, Radiative, & GPMT Counterterms
    # -----------------------------------------------------------------------
    def alpha_q_over_pi(q_val: mp.mpf) -> mp.mpf:
        return (one / solve_form_b_alpha_inv(q_val)) / mp.pi

    def dk_zero(_q: mp.mpf) -> mp.mpf:
        return mp.mpf(0)

    def dk_classical_s3(q_val: mp.mpf) -> mp.mpf:
        return alpha_q_over_pi(q_val) / six

    def dk_iwahori_sign(q_val: mp.mpf) -> mp.mpf:
        p_sign = (q_val ** 3) / ((one + q_val) * (one + q_val + q_val ** 2))
        return alpha_q_over_pi(q_val) * p_sign

    def dk_iwahori_triv_bar_dual(q_val: mp.mpf) -> mp.mpf:
        p_triv = one / ((one + q_val) * (one + q_val + q_val ** 2))
        return alpha_q_over_pi(q_val) * p_triv

    def dk_quadratic_sign(q_val: mp.mpf) -> mp.mpf:
        q2 = q_val ** 2
        p_quad = (q2 ** 3) / ((one + q2) * (one + q2 + q2 ** 2))
        return alpha_q_over_pi(q_val) * p_quad

    def dk_balanced_qfact3(q_val: mp.mpf) -> mp.mpf:
        qf3 = (q_val ** 2 + one + q_val ** (-2)) * (q_val + one / q_val)
        return alpha_q_over_pi(q_val) / qf3

    def dk_schwinger_half_alpha(q_val: mp.mpf) -> mp.mpf:
        # Equivalent delta_k for a naive multiplicative (1 - alpha/(2 pi)) muon shift
        hb = one - one / q_val
        m0 = vol_4_1 / (hb ** 2)
        return two * f_bor_mp(q_val) * m0 * (alpha_q_over_pi(q_val) / two)

    # Verify exact H_3 Iwahori Plancherel sum = 1 and bar duality at q0
    p_triv_q0 = one / ((one + q0) * (one + q0 + q0 ** 2))
    p_std_q0 = q0 / (one + q0 + q0 ** 2)
    p_sign_q0 = (q0 ** 3) / ((one + q0) * (one + q0 + q0 ** 2))
    plancherel_sum_residual = abs((p_triv_q0 + two * p_std_q0 + p_sign_q0) - one)
    q0_inv = one / q0
    p_sign_q0_inv = (q0_inv ** 3) / ((one + q0_inv) * (one + q0_inv + q0_inv ** 2))
    plancherel_bar_duality_residual = abs(p_sign_q0_inv - p_triv_q0)

    group_b_specs = [
        (
            "B0_unmodified_baseline",
            "delta_k = 0  (k = 12 exact)",
            dk_zero,
        ),
        (
            "B1_classical_S3_sign_plancherel",
            "delta_k = (alpha_FormB(q) / pi) * (1/6)",
            dk_classical_s3,
        ),
        (
            "B2_iwahori_H3_sign_plancherel",
            "delta_k = (alpha_FormB(q) / pi) * q^3 / ((1 + q)(1 + q + q^2))",
            dk_iwahori_sign,
        ),
        (
            "B3_iwahori_H3_trivial_bar_dual",
            "delta_k = (alpha_FormB(q) / pi) * 1 / ((1 + q)(1 + q + q^2))  [q -> q^-1 dual]",
            dk_iwahori_triv_bar_dual,
        ),
        (
            "B4_quadratic_H3_sign_plancherel",
            "delta_k = (alpha_FormB(q) / pi) * q^6 / ((1 + q^2)(1 + q^2 + q^4))",
            dk_quadratic_sign,
        ),
        (
            "B5_balanced_qfact3_inv",
            "delta_k = (alpha_FormB(q) / pi) / [3]_q!",
            dk_balanced_qfact3,
        ),
        (
            "B6_borromean_1loop_torsion_constant",
            "delta_k = 0  (-d_{hbar_q} log |det J_NZ(B_3)|^(1/2) = 0; constant 1-loop torsion)",
            dk_zero,
        ),
        (
            "B7_naive_schwinger_alpha_over_2pi",
            "delta_k equivalent to m_mu -> m_mu * (1 - alpha_FormB(q)/(2 pi))",
            dk_schwinger_half_alpha,
        ),
    ]

    group_b_results: list[dict[str, str]] = []
    for bid, desc, dk_fn in group_b_specs:
        dk_at_q0 = dk_fn(q0)
        k_eff_q0 = twelve - dk_at_q0

        # Route B-I: subtraction shift inside proton equation (re-pinning q0 -> q_repin)
        q_repin = solve_proton_pin_for_carrier_and_k(
            carrier_discrete, lambda qv: twelve - dk_fn(qv), mp_me_exp, q0
        )
        mmu_repin = carrier_discrete(q_repin)
        repin_rel_ppb = (mmu_repin - mmu_me_exp) / mmu_me_exp * billion
        repin_sig_ratio = (mmu_repin - mmu_me_exp) / mmu_me_unc
        repin_sig_mev = (mmu_repin * me_mev - mmu_mev_exp) / mmu_mev_unc
        q_repin_shift_ppb = (q_repin - q0) / q0 * billion
        alpha_inv_repin = solve_form_b_alpha_inv(q_repin)
        alpha_repin_ppb = (alpha_inv_repin - alpha_inv_codata) / alpha_inv_codata * billion

        # Route B-II: free-lepton dressing at fixed proton-pinned q0 (leaving q0 & Form B untouched):
        # m_mu_dressed = Vol(4_1)/hbar_{q0}^2 - dk(q0) / (2 F_Bor(q0))
        mmu_fixed_q0 = mmu_me_pred_base - dk_at_q0 / (two * f_bor_q0)
        fixed_rel_ppb = (mmu_fixed_q0 - mmu_me_exp) / mmu_me_exp * billion
        fixed_sig_ratio = (mmu_fixed_q0 - mmu_me_exp) / mmu_me_unc
        fixed_sig_mev = (mmu_fixed_q0 * me_mev - mmu_mev_exp) / mmu_mev_unc

        # Cross-check with CODATA alpha_EM at fixed q0 (verifies < 10^-3 ppb sensitivity to alpha source)
        dk_codata_alpha = dk_at_q0 * (alpha_inv_form_b_q0 / alpha_inv_codata)
        mmu_fixed_codata_alpha = mmu_me_pred_base - dk_codata_alpha / (two * f_bor_q0)
        codata_vs_formb_diff_ppb = (
            abs(mmu_fixed_q0 - mmu_fixed_codata_alpha) / mmu_me_exp * billion
        )

        group_b_results.append(
            {
                "id": bid,
                "formula": desc,
                "status": "active_baseline" if bid == "B0_unmodified_baseline" else "conditional_unproved",
                "delta_k_at_q0": fmt_mp(dk_at_q0, 30),
                "k_eff_at_q0": fmt_mp(k_eff_q0, 30),
                "delta_k_minus_required": fmt_mp(dk_at_q0 - delta_k_req, 25),
                "route_B1_repinned_q": fmt_mp(q_repin),
                "route_B1_q_shift_ppb": fmt_mp(q_repin_shift_ppb, 16),
                "route_B1_mmu_me": fmt_mp(mmu_repin),
                "route_B1_mmu_rel_ppb": fmt_mp(repin_rel_ppb, 16),
                "route_B1_mmu_sigma_ratio": fmt_mp(repin_sig_ratio, 12),
                "route_B1_mmu_sigma_mev": fmt_mp(repin_sig_mev, 12),
                "route_B1_form_b_alpha_inv_rel_ppb": fmt_mp(alpha_repin_ppb, 16),
                "route_B2_fixed_q0_mmu_me": fmt_mp(mmu_fixed_q0),
                "route_B2_fixed_q0_mmu_rel_ppb": fmt_mp(fixed_rel_ppb, 16),
                "route_B2_fixed_q0_mmu_sigma_ratio": fmt_mp(fixed_sig_ratio, 12),
                "route_B2_fixed_q0_mmu_sigma_mev": fmt_mp(fixed_sig_mev, 12),
                "route_B2_form_b_alpha_inv_rel_ppb": fmt_mp(alpha_form_b_ppb, 16),
                "form_b_vs_codata_alpha_diff_ppb": fmt_mp(codata_vs_formb_diff_ppb, 12),
            }
        )

    # -----------------------------------------------------------------------
    # Part C: Bean `qou-9lew` Exact Site-vs-Bond Factor `2` & Light Nuclei
    # -----------------------------------------------------------------------
    # Exact rational handshaking check on finite graphs
    graph_families = [
        ("2H_dimer_K2", 2, [(0, 1)]),
        ("3H_3He_open_chain_P3", 3, [(0, 1), (1, 2)]),
        ("3H_3He_triangle_K3", 3, [(0, 1), (0, 2), (1, 2)]),
        ("4He_open_chain_P4", 4, [(0, 1), (1, 2), (2, 3)]),
        ("4He_tetrahedron_K4", 4, [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]),
    ]
    handshaking_checks: list[dict[str, object]] = []
    max_handshaking_discrepancy = Fraction(0)
    for gname, n_verts, edges in graph_families:
        w = [[Fraction(0) for _ in range(n_verts)] for _ in range(n_verts)]
        for idx, (u, v) in enumerate(edges):
            wt = Fraction(idx + 3, 2)  # exact non-uniform rational weight
            w[u][v] = wt
            w[v][u] = wt
        site_sum = sum(w[u][v] for u in range(n_verts) for v in range(n_verts))
        bond_sum = sum(w[u][v] for u in range(n_verts) for v in range(u + 1, n_verts))
        disc = abs(site_sum - 2 * bond_sum)
        if disc > max_handshaking_discrepancy:
            max_handshaking_discrepancy = disc
        handshaking_checks.append(
            {
                "graph": gname,
                "A": n_verts,
                "unordered_bond_count": len(edges),
                "site_incident_endpoint_count": 2 * len(edges),
                "exact_site_to_bond_ratio": str(Fraction(site_sum, bond_sum)),
                "bonds_per_site": str(Fraction(len(edges), n_verts)),
                "incident_endpoints_per_site": str(Fraction(2 * len(edges), n_verts)),
            }
        )

    # Derived nuclear scales at proton-pinned q0 (zero empirical SEMF `a_V` fit!)
    e0_step_mev = me_mev / (q0 * (q0 - one))
    alpha_cat_bor_mev = me_mev * vol_b3       # m_e * 8G (2 ideal octahedra)
    alpha_cat_oct_mev = me_mev * vol_oct      # m_e * 4G (1 ideal octahedron = Vol(B_3)/2)
    octahedral_factor_two_residual = abs(vol_b3 / vol_oct - two)

    ame_light = load_ame2020_light_nuclei(_ROOT / "computations" / "data" / "ame2020.json")
    light_nuclei_eval: list[dict[str, str]] = []
    for nuclide, a_int, b_chain, b_clique in [
        ("2H", 2, 1, 1),
        ("3H", 3, 2, 3),
        ("3He", 3, 2, 3),
        ("4He", 4, 3, 6),
    ]:
        b_ame_mev = mp.mpf(ame_light[nuclide]["binding_energy_total_keV"]) / mp.mpf(1000)
        # Unordered bond predictions vs 2x site-overcounted predictions
        pred_clique_e0 = mp.mpf(b_clique) * e0_step_mev
        pred_site_overcount_clique_e0 = mp.mpf(2 * b_clique) * e0_step_mev
        pred_chain_e0 = mp.mpf(b_chain) * e0_step_mev
        pred_clique_cat = mp.mpf(b_clique) * alpha_cat_bor_mev
        pred_clique_oct = mp.mpf(b_clique) * alpha_cat_oct_mev

        light_nuclei_eval.append(
            {
                "nuclide": nuclide,
                "A": str(a_int),
                "Z": ame_light[nuclide]["Z"],
                "B_AME2020_MeV_exact_table_str": str(
                    Fraction(ame_light[nuclide]["binding_energy_total_keV"]) / 1000
                )
                if "." not in ame_light[nuclide]["binding_energy_total_keV"]
                else fmt_mp(b_ame_mev, 10),
                "B_AME2020_keV_table": ame_light[nuclide]["binding_energy_total_keV"],
                "B_per_clique_bond_MeV": fmt_mp(b_ame_mev / mp.mpf(b_clique), 16),
                "B_per_chain_bond_MeV": fmt_mp(b_ame_mev / mp.mpf(b_chain), 16),
                "unordered_clique_bonds_C_A_2": str(b_clique),
                "site_overcounted_2x_clique_endpoints": str(2 * b_clique),
                "unordered_chain_bonds_A_minus_1": str(b_chain),
                "clique_bonds_times_E0_MeV": fmt_mp(pred_clique_e0, 18),
                "clique_bonds_times_E0_rel_pct": fmt_mp(
                    (pred_clique_e0 - b_ame_mev) / b_ame_mev * mp.mpf(100), 10
                ),
                "site_2x_clique_times_E0_MeV": fmt_mp(pred_site_overcount_clique_e0, 18),
                "site_2x_clique_times_E0_rel_pct": fmt_mp(
                    (pred_site_overcount_clique_e0 - b_ame_mev) / b_ame_mev * mp.mpf(100), 10
                ),
                "chain_bonds_times_E0_MeV": fmt_mp(pred_chain_e0, 18),
                "clique_bonds_times_8G_me_MeV": fmt_mp(pred_clique_cat, 18),
                "clique_bonds_times_4G_me_octahedron_MeV": fmt_mp(pred_clique_oct, 18),
            }
        )

    # -----------------------------------------------------------------------
    # Build Stamped Witness (`q0Anchor = "proton"`, 0 raw float64)
    # -----------------------------------------------------------------------
    wb = WitnessBuilder(
        "proton-muon-stokes-carrier-and-counterterm-probe",
        engine="mpmath",
        output_dir=_ROOT / "computations" / "probes",
        start_time=t0,
    )
    wb.set_description(
        "85-dps zero-fit probe for the +211.21 ppb proton-muon tension, "
        "Stokes A-hat(ln q)^2 split, H_3 Plancherel counterterms, and site-vs-bond factor-2 handshaking."
    )
    wb.set_content_block("prop:proton-muon-stokes-ahat-and-factor-two")
    wb.add_parameter("compute_dps", COMPUTE_DPS)
    wb.add_parameter("output_dps", OUTPUT_DPS)
    wb.add_parameter("q0", q0_50_str)

    wb.add_assertion(
        "Exact identity |Vol(4_1)/hbar_q^2 - Vol(4_1)*(q/(ln q)^2)*Ahat(ln q)^2| vanishes at 85 dps",
        computed=fmt_mp(carrier_stokes_identity_residual, 20),
        expected="0",
        tolerance="1e-75",
        source="QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean::q_mul_hbarQ_sq_mul_ahatSqSeries_eq_X_sq",
    )
    wb.add_assertion(
        "Exact proton-muon tension identity |(mmu_pred - mmu_exp)/mmu_exp - (12 - k_req)/(2 mmu_exp F_Bor)| vanishes",
        computed=fmt_mp(tension_identity_residual, 20),
        expected="0",
        tolerance="1e-75",
        source="QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean::muon_rel_error_eq_twelve_sub_kReq_div",
    )
    wb.add_assertion(
        "Degree-6 Bernoulli series jet for Ahat(ln q)^2 matches exact (t/2 / sinh(t/2))^2 within 1e-12 at q0",
        computed=fmt_mp(ahat_sq_jet6_err, 20),
        expected="0",
        tolerance="1e-12",
        source="QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean::coeff_ahatSqSeries_low",
    )
    wb.add_assertion(
        "Cleared-denominator [CommRing R] divided-power identity vanishes in degrees 4, 6, 8",
        computed=1 if dp_exact["all_higher_degrees_vanish_through_8"] else 0,
        expected=1,
        tolerance=0,
        source="QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean::ahat_divided_power_cleared_denom_order8",
    )
    wb.add_assertion(
        "H_3(q0) Iwahori-Hecke Plancherel sum P_(3) + 2 P_(2,1) + P_(1^3) equals 1 at 85 dps",
        computed=fmt_mp(plancherel_sum_residual, 20),
        expected="0",
        tolerance="1e-80",
        source="QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean::h3_iwahori_plancherel_sum_eq_one",
    )
    wb.add_assertion(
        "H_3(q0) Plancherel bar-inversion duality |P_(1^3)(q0^-1) - P_(3)(q0)| vanishes at 85 dps",
        computed=fmt_mp(plancherel_bar_duality_residual, 20),
        expected="0",
        tolerance="1e-80",
        source="QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean::plancherelSignIwahori_inv_eq_triv",
    )
    wb.add_assertion(
        "Exact rational site-vs-bond factor-2 handshaking discrepancy across all 5 light-nuclear graphs is 0",
        computed=0 if max_handshaking_discrepancy == 0 else 1,
        expected=0,
        tolerance=0,
        source="QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean::siteIncidentSum_eq_two_mul_unorderedBondSum",
    )
    wb.add_assertion(
        "Borromean-to-octahedron volume ratio Vol(B_3) / V_oct equals exact factor 2",
        computed=fmt_mp(octahedral_factor_two_residual, 20),
        expected="0",
        tolerance="1e-80",
        source="QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean::borromean_octahedral_and_crossing_pairing",
    )

    wb.add_data(
        "substrate_and_codata_inputs",
        {
            "q0_proton_pinned": q0_50_str,
            "q_mu_on_hold_crosscheck_only": fmt_mp(q_mu),
            "q0_minus_q_mu_rel_ppb": fmt_mp((q0 - q_mu) / q_mu * billion, 18),
            "ln_q0": fmt_mp(t_log_q0),
            "hbar_q0": fmt_mp(hbar_q0),
            "h_q0": fmt_mp(h_q0),
            "F_Bor_q0": fmt_mp(f_bor_q0),
            "Vol_4_1": fmt_mp(vol_4_1),
            "Catalan_G": fmt_mp(catalan_g),
            "Vol_Borromean_8G": fmt_mp(vol_b3),
            "Vol_Octahedron_4G": fmt_mp(vol_oct),
            "alpha_EM_inv_FormB_q0": fmt_mp(alpha_inv_form_b_q0),
            "alpha_EM_FormB_rel_ppb_vs_CODATA2022": fmt_mp(alpha_form_b_ppb, 16),
            "alpha_EM_FormB_sigma_vs_CODATA2022": fmt_mp(alpha_form_b_sigma, 12),
            "codata2022_mp_me_table_str": p_e_entry.value_str,
            "codata2022_mp_me_unc_str": p_e_entry.uncertainty_str,
            "codata2022_mmu_me_table_str": mu_e_entry.value_str,
            "codata2022_mmu_me_unc_str": mu_e_entry.uncertainty_str,
            "codata2022_mmu_MeV_table_str": mmu_mev_entry.value_str,
            "codata2022_mmu_MeV_unc_str": mmu_mev_entry.uncertainty_str,
            "codata2022_alpha_inv_table_str": alpha_inv_entry.value_str,
            "baseline_mmu_me_pred": fmt_mp(mmu_me_pred_base),
            "baseline_mmu_me_rel_ppb": fmt_mp(mmu_me_rel_ppb_base, 18),
            "baseline_mmu_me_sigma_ratio": fmt_mp(mmu_me_sigma_ratio_base, 14),
            "baseline_mmu_MeV_pred": fmt_mp(mmu_mev_pred_base, 25),
            "baseline_mmu_MeV_rel_ppb": fmt_mp(mmu_mev_rel_ppb_base, 18),
            "baseline_mmu_MeV_sigma": fmt_mp(mmu_mev_sigma_base, 14),
            "k_req_exact_closure": fmt_mp(k_req),
            "delta_k_req_12_minus_k_req": fmt_mp(delta_k_req),
        },
    )
    wb.add_data(
        "part_a_ahat_series_and_carrier_candidates",
        {
            "Ahat_ln_q0_sq": fmt_mp(ahat_sq_q0),
            "Ahat_ln_q0_inv_sq": fmt_mp(ahat_inv_sq_q0),
            "Ahat_sq_minus_one_ppm": fmt_mp((ahat_sq_q0 - one) * million, 18),
            "Ahat_inv_sq_minus_one_ppm": fmt_mp((ahat_inv_sq_q0 - one) * million, 18),
            "Ahat_inv_sq_jet6": fmt_mp(ahat_inv_sq_jet6),
            "Ahat_inv_sq_jet6_truncation_error": fmt_mp(ahat_inv_sq_jet6_err, 16),
            "Ahat_sq_jet6": fmt_mp(ahat_sq_jet6),
            "Ahat_sq_jet6_truncation_error": fmt_mp(ahat_sq_jet6_err, 16),
            "divided_power_cleared_denominator_order8": dp_exact,
            "andersen_kashaev_a1_coeff": fmt_mp(a1_ak),
            "candidates": group_a_results,
        },
    )
    wb.add_data(
        "part_b_plancherel_and_radiative_counterterms",
        {
            "H3_iwahori_P_triv_q0": fmt_mp(p_triv_q0),
            "H3_iwahori_P_std_q0": fmt_mp(p_std_q0),
            "H3_iwahori_P_sign_q0": fmt_mp(p_sign_q0),
            "H3_iwahori_partition_sum_residual": fmt_mp(plancherel_sum_residual, 16),
            "H3_iwahori_bar_duality_residual": fmt_mp(plancherel_bar_duality_residual, 16),
            "candidates": group_b_results,
        },
    )
    wb.add_data(
        "part_c_factor_two_site_vs_bond_and_light_nuclei",
        {
            "E0_discrete_step_MeV": fmt_mp(e0_step_mev, 25),
            "alpha_Catalan_Borromean_8G_me_MeV": fmt_mp(alpha_cat_bor_mev, 25),
            "alpha_Octahedron_half_4G_me_MeV": fmt_mp(alpha_cat_oct_mev, 25),
            "handshaking_exact_rational_checks": handshaking_checks,
            "light_nuclei_ame2020_evaluation": light_nuclei_eval,
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
    print(f"Saved witness -> {out_path} (elapsed {time.time() - t0:.2f}s)", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
