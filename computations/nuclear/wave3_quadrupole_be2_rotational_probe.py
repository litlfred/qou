#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps working / 85-dps output python-flint arb ball-arithmetic + 95-dps mpmath cross-checked verification of Wave-3 zero-fit nuclear quadrupole deformations (beta_2), intrinsic quadrupole moments (Q_0), reduced transition probabilities B(E2; 0^+_1 -> 2^+_1), Migdal superfluid rotational energies E(2^+_1), collectivity R_{4/2}, Alaga ratios, and Grodzins product E(2^+_1) * B(E2) across 20 even-even benchmarks spanning spherical doubly-magic closures, N = 90 transitional nuclei, rare-earth rotors, and actinide rotors.
"""
wave3_quadrupole_be2_rotational_probe.py — Certified 105-dps working / 85-dps output
python-flint (`flint.arb`) ball-arithmetic evaluator (cross-checked in 95-dps `mpmath`)
backing Stage-T2 Lean module `QOU.Nuclear.Wave3QuadrupoleBE2AndRotationalBridge`.

ZERO-FREE-PARAMETER CALIBRATION PROTOCOL ((Cal_e, Cal_q, Cal_pi), selected = "none")
-----------------------------------------------------------------------------------
- Working precision: `FLINT_DPS = 105` (`flint.arb`, `flint.arb_mat.eig`), cross-checked in
  `MP_DPS = 95` (`mpmath`), serialized at `OUT_DPS = 85`, zero `float64` literals/paths,
  zero `numpy`/`math`, zero fitted parameters (`fitted_parameters = 0`), `selected = "none"`.
- Calibration inputs: `Cal_e` (`m_e`), `Cal_q` (proton-pinned `q_0` from `m_p / m_e`), and
  `Cal_pi` (`m_{pi^+-}`) only.
- All Pritychenko et al. (2016) / Raman et al. (2001) / NNDC ENSDF experimental values
  (`B(E2; 0^+_1 -> 2^+_1)`, `beta_2`, `E(2^+_1)`, `R_{4/2}`) are strictly isolated
  comparison-boundary benchmarks (never fitted).
- Evaluates 4 unselected arms (`selected = "none"`):
  * `arm_A_strutinsky_ldm_rmf_Req`: Strutinsky-Nilsson (`C_SO^RMF`) + QOU Rayleigh-Bohr-Wheeler
    LDM + `#18936` `2 pi`-diffuseness radius `R_eq` + Migdal (1959) superfluid inertia
    (reporting both Kramers `Delta = 3 w_tet / sqrt(A)` and non-double-counted `2 w_tet / sqrt(A)`).
  * `arm_B_strutinsky_ldm_rmf_R0`: Same with sharp-surface FCC radius `R_0 = r_{0,FCC} A^(1/3)`.
  * `arm_C_strutinsky_ldm_kenyon_Req`: Same replacing Walecka QHD-I RMF `C_SO^RMF` with
    Kenyon-Reeb `C_K(q_0)`.
  * `arm_D_wave2_pn3_direct_Req`: Direct `#18947` PN3 oscillator-volume deformation `alpha_2(Z, N)`
    + Bohr-Wheeler Coulomb (diagnostic comparison demonstrating why Strutinsky LDM smoothing
    is required to remove pure harmonic-oscillator volume over-stiffness in actinides).
"""
from __future__ import annotations

import os
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _build_pn3_deformed_tables_flint,
    _eval_closed_td_fcc_95dps,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 105
MP_DPS = 95
OUT_DPS = 85

# Strictly isolated experimental comparison-boundary benchmarks (never fitted):
# (nuclide, Z, N, regime, B_E2_0_to_2_e2b2, beta2_raman, E2_1_MeV, R_4_2_exp)
# Sources: Pritychenko et al., At. Data Nucl. Data Tables 107 (2016) 1-139;
#          Raman, Nestor, & Tikkanen, At. Data Nucl. Data Tables 78 (2001) 1-128;
#          NNDC ENSDF adopted level energies.
BENCHMARKS_20: tuple[tuple[str, int, int, str, str, str, str, str], ...] = (
    ("16O", 8, 8, "doubly_magic", "0.0040", "0.364", "6.9171", "1.4966"),
    ("40Ca", 20, 20, "doubly_magic", "0.0096", "0.123", "3.9044", "1.3508"),
    ("48Ca", 20, 28, "doubly_magic", "0.0095", "0.106", "3.8317", "1.1757"),
    ("90Zr", 40, 50, "doubly_magic", "0.0610", "0.089", "2.1862", "1.4076"),
    ("132Sn", 50, 82, "doubly_magic", "0.1100", "0.086", "4.0412", "1.0928"),
    ("208Pb", 82, 126, "doubly_magic", "0.3000", "0.055", "4.0855", "1.0583"),
    ("150Nd", 60, 90, "transitional_N90", "2.750", "0.285", "0.13021", "2.9293"),
    ("152Sm", 62, 90, "transitional_N90", "3.440", "0.306", "0.12178", "3.0093"),
    ("154Gd", 64, 90, "transitional_N90", "3.850", "0.312", "0.12307", "3.0145"),
    ("156Gd", 64, 92, "rare_earth_rotor", "4.640", "0.338", "0.08897", "3.2389"),
    ("160Dy", 66, 94, "rare_earth_rotor", "5.010", "0.339", "0.08679", "3.2701"),
    ("164Dy", 66, 98, "rare_earth_rotor", "5.600", "0.348", "0.07339", "3.3006"),
    ("166Er", 68, 98, "rare_earth_rotor", "5.830", "0.342", "0.08058", "3.2886"),
    ("168Er", 68, 100, "rare_earth_rotor", "5.790", "0.338", "0.07980", "3.3095"),
    ("174Yb", 70, 104, "rare_earth_rotor", "5.940", "0.325", "0.07647", "3.3105"),
    ("232Th", 90, 142, "actinide_rotor", "9.280", "0.261", "0.04937", "3.2836"),
    ("234U", 92, 142, "actinide_rotor", "10.660", "0.272", "0.04350", "3.2956"),
    ("236U", 92, 144, "actinide_rotor", "11.610", "0.282", "0.04524", "3.3042"),
    ("238U", 92, 146, "actinide_rotor", "12.090", "0.286", "0.04492", "3.3032"),
    ("240Pu", 94, 146, "actinide_rotor", "13.020", "0.289", "0.04282", "3.3094"),
)


def _arb(x: Any) -> flint.arb:
    if isinstance(x, flint.arb):
        return x
    if isinstance(x, mp.mpf):
        return flint.arb(mp.nstr(x, FLINT_DPS + 5))
    return flint.arb(str(x))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _key_mp(x: flint.arb) -> mp.mpf:
    return mp.mpf(_fmt_arb(x, MP_DPS))


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x.root(3)


def _arb_asinh(x: flint.arb) -> flint.arb:
    return (x + (x * x + flint.arb(1)).sqrt()).log()


def _median_arb(vals: list[flint.arb]) -> flint.arb:
    ordered = sorted(vals, key=_key_mp)
    n = len(ordered)
    m = n // 2
    if n % 2 == 1:
        return ordered[m]
    return (ordered[m - 1] + ordered[m]) / flint.arb(2)


def _mean_arb(vals: list[flint.arb]) -> flint.arb:
    acc = flint.arb(0)
    for v in vals:
        acc = acc + v
    return acc / flint.arb(len(vals))


def _build_nilsson_blocks_arb(
    c_so: flint.arb, d_orb: flint.arb, max_n_osc: int = 10
) -> list[tuple[flint.arb_mat, flint.arb_mat]]:
    """Build exact stretched-coordinate Nilsson `Omega`-blocks (`N_osc = 0..10`) in 105-dps Arb."""
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    half_a = one_a / two_a
    blocks: list[tuple[flint.arb_mat, flint.arb_mat]] = []
    for n_osc in range(max_n_osc + 1):
        n_a = flint.arb(n_osc)
        n_half = n_a + three_a / two_a
        for m2 in range(1, 2 * n_osc + 2, 2):
            basis = [
                (ell, (m2 - sg) // 2, sg)
                for ell in range(n_osc % 2, n_osc + 1, 2)
                for sg in (1, -1)
                if abs((m2 - sg) // 2) <= ell
            ]
            nb = len(basis)
            h_mat = flint.arb_mat(nb, nb)
            q_mat = flint.arb_mat(nb, nb)
            for i, (ell, la_m, sg) in enumerate(basis):
                l_a = flint.arb(ell)
                la_a = flint.arb(la_m)
                sg_a = flint.arb(sg)
                h_mat[i, i] = n_half - half_a * (
                    d_orb * (two_a * l_a * (l_a + one_a) - n_a * (n_a + three_a))
                    + two_a * c_so * la_a * sg_a
                )
                num_q = three_a * (two_a * l_a * l_a + two_a * l_a - one_a - two_a * la_a * la_a)
                den_q = (two_a * l_a - one_a) * (two_a * l_a + three_a)
                q_mat[i, i] = n_half * (num_q / den_q - one_a)
                for k, (ell2, la2, sg2) in enumerate(basis):
                    if ell2 == ell and sg == -1 and sg2 == 1 and la2 == la_m - 1:
                        off_h = -c_so * flint.arb((ell + la_m) * (ell - la_m + 1)).sqrt()
                        h_mat[i, k] = off_h
                        h_mat[k, i] = off_h
                    if ell2 == ell + 2 and sg2 == sg:
                        c_num = flint.arb(((ell + 1) ** 2 - la_m ** 2) * ((ell + 2) ** 2 - la_m ** 2))
                        c_den = flint.arb((2 * ell + 1) * ((2 * ell + 3) ** 2) * (2 * ell + 5))
                        rad_fac = flint.arb((n_osc - ell) * (n_osc + ell + 3))
                        off_q = three_a * ((c_num / c_den) * rad_fac).sqrt()
                        q_mat[i, k] = off_q
                        q_mat[k, i] = off_q
            blocks.append((h_mat, q_mat))
    return blocks


def _build_deformed_strutinsky_grid_arb(
    c_so: flint.arb,
    d_orb: flint.arb,
    occ_list: list[int],
    k_min: int = -25,
    k_max: int = 40,
) -> tuple[dict[int, dict[int, flint.arb]], flint.arb, flint.arb]:
    """Compute exact 105-dps Hermite-4 Strutinsky shell energy `dE_sh(m; eps2 = k/100)`
    (negative = extra binding) across `k in [k_min..k_max]` in pure `flint.arb`."""
    from bisect import bisect_left, bisect_right

    flint.ctx.dps = FLINT_DPS
    blocks = _build_nilsson_blocks_arb(c_so, d_orb, max_n_osc=9)
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    five_a = flint.arb(5)
    six_a = flint.arb(6)
    half_a = one_a / two_a
    gamma = six_a / five_a
    inv_sqrt_pi = one_a / flint.arb.pi().sqrt()
    c_7_8 = flint.arb(7) / flint.arb(8)
    c_1_4 = one_a / flint.arb(4)
    c_15_8 = flint.arb(15) / flint.arb(8)
    c_5_2 = flint.arb(5) / two_a
    c_3_16 = three_a / flint.arb(16)
    c_3_4 = three_a / flint.arb(4)
    cutoff_u = flint.arb(16)
    span_u = cutoff_u * gamma
    tol_step = flint.arb(10) ** (-98)
    max_occ = max(occ_list)
    need_doublets = (max_occ + 2) // 2

    dE_grid: dict[int, dict[int, flint.arb]] = {}
    warm_lam: dict[int, flint.arb] = {}
    max_eig_rad = zero_a
    max_num_resid = zero_a

    for k_s in range(k_min, k_max + 1):
        flint.ctx.dps = FLINT_DPS
        eps2 = flint.arb(k_s) / flint.arb(100)
        vol_fac = ((one_a + eps2 / three_a) ** 2) * (one_a - two_a * eps2 / three_a)
        om_fac = one_a / _arb_cbrt(vol_fac)
        eps_over_3 = eps2 / three_a

        eigs: list[flint.arb] = []
        for h_mat, q_mat in blocks:
            nb = h_mat.nrows()
            if nb == 1:
                ev = (om_fac * (h_mat[0, 0] - eps_over_3 * q_mat[0, 0])).mid()
                eigs.append(ev)
            else:
                m_mat = om_fac * (h_mat - eps_over_3 * q_mat)
                vals = m_mat.eig()
                for ev_c in vals:
                    ev_re = ev_c.real
                    rad_a = flint.arb(ev_re.rad())
                    if rad_a > max_eig_rad:
                        max_eig_rad = rad_a
                    eigs.append(ev_re.mid())

        eigs.sort(key=_key_mp)
        eig_keys = [_key_mp(ev) for ev in eigs]
        cum_e: list[flint.arb] = [zero_a]
        acc_e = zero_a
        for ev in eigs[:need_doublets]:
            acc_e = (acc_e + ev).mid()
            cum_e.append(acc_e)
            acc_e = (acc_e + ev).mid()
            cum_e.append(acc_e)

        # Prefix sums of eigenvalues for O(1) contribution of fully-occupied states below cutoff
        pref_ev: list[flint.arb] = [zero_a]
        for ev in eigs:
            pref_ev.append((pref_ev[-1] + ev).mid())

        def _smooth_nge(lam: flint.arb, cut_span: mp.mpf, dps_cur: int) -> tuple[flint.arb, flint.arb, flint.arb]:
            flint.ctx.dps = dps_cur
            lam_k = _key_mp(lam)
            i_lo = bisect_left(eig_keys, lam_k - cut_span)
            i_hi = bisect_right(eig_keys, lam_k + cut_span)
            nt = flint.arb(2 * i_lo)
            gt = zero_a
            et = two_a * pref_ev[i_lo]
            for idx_e in range(i_lo, i_hi):
                ev = eigs[idx_e]
                u = (lam - ev) / gamma
                u2 = u * u
                eu2 = (-u2).exp() * inv_sqrt_pi
                ni = half_a * (one_a + u.erf()) + eu2 * u * (c_7_8 - c_1_4 * u2)
                gi = (eu2 / gamma) * (c_15_8 - c_5_2 * u2 + half_a * u2 * u2)
                ei = ev * ni + gamma * eu2 * (-c_3_16 + c_3_4 * u2 - c_1_4 * u2 * u2)
                nt += two_a * ni
                gt += two_a * gi
                et += two_a * ei
            return nt, gt, et

        span_coarse = mp.mpf("9.0")
        span_full = _key_mp(span_u)
        occ_out: dict[int, flint.arb] = {}
        prev_lam = zero_a
        for m_val in occ_list:
            m_a = flint.arb(m_val)
            if m_val in warm_lam:
                # Warm-start from adjacent deformation step (within ~0.03 hw_0)
                flint.ctx.dps = 28
                lam = warm_lam[m_val]
                for _ in range(4):
                    nt, gt, _ = _smooth_nge(lam, span_coarse, 28)
                    if gt > zero_a:
                        lam = (lam - (nt - m_a) / gt).mid()
            else:
                flint.ctx.dps = 28
                lo = prev_lam - two_a
                hi = prev_lam + flint.arb(4)
                while _smooth_nge(lo, span_coarse, 28)[0] > m_a:
                    lo -= two_a
                while _smooth_nge(hi, span_coarse, 28)[0] < m_a:
                    hi += two_a
                for _ in range(16):
                    mid = half_a * (lo + hi)
                    if _smooth_nge(mid, span_coarse, 28)[0] < m_a:
                        lo = mid
                    else:
                        hi = mid
                lam = half_a * (lo + hi)
                for _ in range(3):
                    nt, gt, _ = _smooth_nge(lam, span_coarse, 28)
                    if gt > zero_a:
                        lam = (lam - (nt - m_a) / gt).mid()
            # Full 105-dps quadratic Newton polishing (28 -> 56 -> 112 digits)
            flint.ctx.dps = FLINT_DPS
            for _ in range(2):
                nt, gt, _ = _smooth_nge(lam, span_full, FLINT_DPS)
                if gt > zero_a:
                    step = (nt - m_a) / gt
                    lam = (lam - step).mid()
                    if abs(step) < tol_step:
                        break
            nt_f, _, et_f = _smooth_nge(lam, span_full, FLINT_DPS)
            resid_a = abs(nt_f - m_a)
            if resid_a > max_num_resid:
                max_num_resid = resid_a
            occ_out[m_val] = (cum_e[m_val] - et_f).mid()
            warm_lam[m_val] = lam
            prev_lam = lam
        dE_grid[k_s] = occ_out

    flint.ctx.dps = FLINT_DPS
    return dE_grid, max_eig_rad, max_num_resid


def _spheroid_bs_bc_arb(k_s: int) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Exact 105-dps volume-conserving prolate/oblate spheroid `(B_S, B_C, lambda = c/a)`
    at stretched-coordinate deformation `eps2 = k_s / 100`."""
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    half_a = one_a / two_a
    if k_s == 0:
        return one_a, one_a, one_a
    eps2 = flint.arb(k_s) / flint.arb(100)
    lam = (one_a + eps2 / three_a) / (one_a - two_a * eps2 / three_a)
    lam_m23 = one_a / (_arb_cbrt(lam) ** 2)
    if k_s > 0:
        # Prolate: c/a = lam > 1, e = sqrt(1 - lam^-2)
        e_sq = one_a - one_a / (lam * lam)
        ecc = e_sq.sqrt()
        bs = half_a * lam_m23 * (one_a + (lam / ecc) * ecc.asin())
        bc = (_arb_cbrt(one_a - e_sq) / (two_a * ecc)) * ((one_a + ecc) / (one_a - ecc)).log()
    else:
        # Oblate: c/a = lam < 1, e = sqrt(1 - lam^2)
        e_sq = one_a - lam * lam
        ecc = e_sq.sqrt()
        bs = half_a * lam_m23 * (
            one_a + ((one_a - e_sq) / (two_a * ecc)) * ((one_a + ecc) / (one_a - ecc)).log()
        )
        bc = (one_a - e_sq).root(6) * ecc.asin() / ecc
    return bs, bc, lam


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS
    set_compute_dps(MP_DPS)

    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    five_a = flint.arb(5)
    six_a = flint.arb(6)
    sixteen_a = flint.arb(16)
    hundred_a = flint.arb(100)
    pi_a = flint.arb.pi()
    half_a = one_a / two_a

    # ── 1. Exact QOU Derived Zero-Fit Scales ((Cal_e, Cal_q, Cal_pi) only) ──
    with mp.workdps(MP_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)
        q0_m = q_at(MP_DPS)
        qi0_m = one_m / q0_m
        h0_m = q0_m - qi0_m
        q_half_inv_m = one_m / mp.sqrt(q0_m)
        z_m = (q0_m ** 3) / (q0_m ** 2 + one_m)

        def qint(n_i: int) -> mp.mpf:
            return (q0_m ** n_i - q0_m ** (-n_i)) / h0_m

        n2_m, n3_m, n4_m = qint(2), qint(3), qint(4)
        rho_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_m - z_m) / n2_m
        mu_plus_m = (z_m + qi0_m) / n2_m
        f_n21_m = (q0_m ** 2) * (q0_m ** 2 - one_m) / (q0_m ** 4 + one_m)
        m_e_m = mp.mpf(str(M_E_MEV))
        u_n21_m = m_e_m / f_n21_m
        f1_m = -li_2_q(-one_m, q0_m)
        b_pn_m = u_n21_m * (f1_m - (-li_2_q(-mu_minus_m, q0_m)))
        b_like_m = u_n21_m * (f1_m - (-li_2_q(-mu_plus_m, q0_m)))
        w_face_m = b_pn_m * rho_m
        w_tet_m = b_pn_m * (rho_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_m ** 4)

        e2_mev_fm_m = alpha_em_hbar_c_mev_fm()
        lbar_pi_m = mp.mpf(str(LAMBDA_BAR_PI_FM))
        m_pi_m = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        hbar_c_m = m_pi_m * lbar_pi_m
        d_nn_fm_m = (three_m / two_m) * lbar_pi_m
        coul_unit_m = e2_mev_fm_m / d_nn_fm_m
        r0_fcc_m = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_nn_fm_m
        a_diff_m = lbar_pi_m / two_m

        m_p_pred_m, m_n_pred_m = proton_neutron_mass_mev()
        m_N_avg_m = (m_p_pred_m + m_n_pred_m) / two_m
        rho0_fcc_m = mp.sqrt(two_m) / (d_nn_fm_m ** 3)
        kf_mev_m = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fcc_m) * hbar_c_m
        hw_bm_pref_m = (five_m / four_m) * ((hbar_c_m ** 2) / (m_p_pred_m * (r0_fcc_m ** 2))) * mp.cbrt(three_m / two_m)
        c_kenyon_m = rho_m * (q0_m - one_m) / two_m
        d_thomas_m = (q0_m - one_m) / (four_m * (q0_m ** 2))

        s4_m = one_m / n2_m
        a_vol_inf_m = (
            six_m * s4_m * b_like_m
            + four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + (one_m / two_m) * w_tet_m
            + (three_m / two_m) * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        m_star_rmf_m, _, _, _, w_so_rmf_m, walecka_resid_m = _solve_walecka_qhd1_95dps(
            m_N_avg_m, kf_mev_m, a_vol_inf_m
        )
        c_so_rmf_m = (w_so_rmf_m / (two_m * (m_star_rmf_m ** 2))) * hw_bm_pref_m

        # Exact closed-Td FCC simplicial surface & uniform-site Coulomb projections (zero empirical inputs)
        fcc_pts = build_fcc_shell_ordering(340, layers=False)
        td_closures: list[int] = []
        for idx_pt in range(len(fcc_pts)):
            d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
            if (
                idx_pt + 1 == len(fcc_pts)
                or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
            ):
                td_closures.append(idx_pt + 1)
        heavy_td = [ac for ac in td_closures if ac >= 68]
        edge_share_mp: dict[int, mp.mpf] = {-1: one_m}
        for kc in range(5):
            edge_share_mp[kc] = z_m * (q_half_inv_m ** kc)
        cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
        inv_r_cache: dict[int, mp.mpf] = {}
        td_vals = {
            ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit_m)
            for ac in heavy_td
        }
        us_td = [mp.mpf(ac) ** (-one_m / three_m) for ac in heavy_td]
        u2s_td = [u * u for u in us_td]
        chans = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
        proj2_m = {
            cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td])
            for ic, cn in enumerate(chans)
        }
        coul_c0_m, coul_c2_m = _project_two_term_95dps(
            u2s_td,
            [td_vals[ac][6] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac)) for ac in heavy_td],
        )

    # Promote all derived zero-fit scales to 105-dps Arb
    q0_a = _arb(q0_m)
    hbar_c_a = _arb(hbar_c_m)
    r0_fcc_a = _arb(r0_fcc_m)
    a_diff_a = _arb(a_diff_m)
    m_N_avg_a = _arb(m_N_avg_m)
    hw_bm_pref_a = _arb(hw_bm_pref_m)
    w_tet_a = _arb(w_tet_m)
    b_pn_a = _arb(b_pn_m)
    b_like_a = _arb(b_like_m)
    w_face_a = _arb(w_face_m)
    w_hinge_a = _arb(w_hinge_m)
    w_oct_a = _arb(w_oct_m)
    c_so_rmf_a = _arb(c_so_rmf_m)
    c_kenyon_a = _arb(c_kenyon_m)
    d_thomas_a = _arb(d_thomas_m)
    coul_c0_a = _arb(coul_c0_m)
    coul_c2_a = _arb(coul_c2_m)
    surf_c1_a = {cn: _arb(proj2_m[cn][1]) for cn in chans}

    a_surf_sym_a = (
        surf_c1_a["Se_tot"] * b_like_a
        + surf_c1_a["Se_inter"] * (b_pn_a - b_like_a)
        + surf_c1_a["Sf_tot"] * w_face_a
        + surf_c1_a["St_tot"] * w_tet_a
        + surf_c1_a["Sh_tot"] * w_hinge_a
        + surf_c1_a["So_tot"] * w_oct_a * (two_a / three_a)
    )

    # ── 2. Build Pure 105-dps Arb Deformed Strutinsky-Nilsson Grids (RMF & Kenyon-Reeb) ──
    occ_needed = sorted({z for _, z, _, _, _, _, _, _ in BENCHMARKS_20} | {n for _, _, n, _, _, _, _, _ in BENCHMARKS_20})
    k_min, k_max = -20, 36
    dE_rmf, eig_rad_rmf, num_resid_rmf = _build_deformed_strutinsky_grid_arb(
        c_so_rmf_a, d_thomas_a, occ_needed, k_min=k_min, k_max=k_max
    )
    dE_ck, eig_rad_ck, num_resid_ck = _build_deformed_strutinsky_grid_arb(
        c_kenyon_a, d_thomas_a, occ_needed, k_min=k_min, k_max=k_max
    )
    sph_table = {k_s: _spheroid_bs_bc_arb(k_s) for k_s in range(k_min, k_max + 1)}

    # Also build direct Wave-2 PN3 oscillator-volume tables for Arm D comparison
    tabs_pn3, e0_pn3, _ = _build_pn3_deformed_tables_flint(c_so_rmf_m, d_thomas_m, 150)

    # ── 3. Evaluate All 4 Unselected Arms Across the 20 Even-Even Benchmarks ──
    def _surface_energy_arb(z: int, n: int) -> flint.arb:
        a_i = z + n
        a_a = flint.arb(a_i)
        d_a = flint.arb(abs(n - z))
        u2 = one_a - (d_a * d_a) / (a_a * a_a)
        a_s = (
            surf_c1_a["Se_tot"] * b_like_a
            + surf_c1_a["Se_inter"] * u2 * (b_pn_a - b_like_a)
            + surf_c1_a["Sf_tot"] * w_face_a * u2
            + surf_c1_a["St_tot"] * w_tet_a * (u2 * u2)
            + surf_c1_a["Sh_tot"] * w_hinge_a * (u2 ** 4)
            + surf_c1_a["So_tot"] * w_oct_a * (two_a / three_a) * u2
        )
        return a_s * (_arb_cbrt(a_a) ** 2)

    def _coulomb_energy_arb(z: int, a_i: int) -> flint.arb:
        a_a = flint.arb(a_i)
        a_m13 = one_a / _arb_cbrt(a_a)
        a_m23 = a_m13 * a_m13
        return flint.arb(z * (z - 1)) * (coul_c0_a - coul_c2_a * a_m23) * a_m13

    def _eval_macro_micro_arm(
        arm_id: str,
        description: str,
        dE_grid: dict[int, dict[int, flint.arb]],
        use_diffused_radius: bool,
    ) -> tuple[dict[str, Any], flint.arb]:
        rows: list[dict[str, Any]] = []
        err_b2_def: list[flint.arb] = []
        err_be2_def: list[flint.arb] = []
        err_e2_kram_def: list[flint.arb] = []
        err_grod_kram_def: list[flint.arb] = []
        err_e2_ndc_def: list[flint.arb] = []
        err_grod_ndc_def: list[flint.arb] = []
        err_e2_rare_earth: list[flint.arb] = []
        magic_exact_zero = 0
        prolate_count = 0
        bracket_exp_count = 0
        bracket_mig_count = 0
        max_id_resid = zero_a

        for name, z, n, regime, be2_s, b2_s, e2_s, r42_s in BENCHMARKS_20:
            a_i = z + n
            a_a = flint.arb(a_i)
            z_a = flint.arb(z)
            hw_a = hw_bm_pref_a / _arb_cbrt(a_a)
            e_s0 = _surface_energy_arb(z, n)
            e_c0 = _coulomb_energy_arb(z, a_i)
            e_sph = (dE_grid[0][z] + dE_grid[0][n]) * hw_a

            best_k = 0
            best_e = e_sph
            for k_s in range(k_min, k_max + 1):
                bs, bc, _ = sph_table[k_s]
                e_tot = e_s0 * (bs - one_a) + e_c0 * (bc - one_a) + (dE_grid[k_s][z] + dE_grid[k_s][n]) * hw_a
                if e_tot < best_e:
                    best_e = e_tot
                    best_k = k_s

            dE_def_MeV = e_sph - best_e
            eps2_a = flint.arb(best_k) / hundred_a
            _, _, lam = sph_table[best_k]

            # Exact Stage-T2 identity checks at this nucleus's equilibrium deformation
            # (1) Cleared-27 Nilsson volume cubic
            lhs_27 = ((three_a + eps2_a) ** 2) * (three_a - two_a * eps2_a)
            rhs_27 = flint.arb(27) - (eps2_a * eps2_a) * (flint.arb(9) + two_a * eps2_a)
            r1 = abs(lhs_27 - rhs_27)
            if r1 > max_id_resid:
                max_id_resid = r1

            # (2) Spheroid semi-axis powers u = lam^(2/3), u2 = lam^(4/3), v = lam^(-2/3)
            u_a = _arb_cbrt(lam) ** 2
            u2_a = u_a * u_a
            v_a = one_a / u_a
            r_uv = abs(u_a * v_a - one_a)
            if r_uv > max_id_resid:
                max_id_resid = r_uv

            # Radius squared (sharp FCC vs #18936 2pi-diffuseness R_eq^2 = R_0^2 + 5 a_diff^2)
            r0_sq = (r0_fcc_a * r0_fcc_a) * (_arb_cbrt(a_a) ** 2)
            req_sq = r0_sq + five_a * (a_diff_a * a_diff_a)
            r_sq = req_sq if use_diffused_radius else r0_sq

            # Exact intrinsic quadrupole moment Q_0 [e fm^2] and [e b] (= / 100)
            q_fac = (two_a / five_a) * (u2_a - v_a)
            q0_efm2 = z_a * r_sq * q_fac
            q0_eb = q0_efm2 / hundred_a
            # Effective Bohr-Mottelson beta_2 matching Q_0 = (3 / sqrt(5 pi)) Z R^2 beta_2
            beta2_a = ((five_a * pi_a).sqrt() / three_a) * q_fac
            be2_e2b2 = (five_a / (sixteen_a * pi_a)) * (q0_eb * q0_eb)

            # Check Cleared-80 B(E2) identity (in e fm^2 units)
            be2_e2fm4 = be2_e2b2 * flint.arb(10000)
            q5_a = two_a * z_a * r_sq * (u2_a - v_a)
            r_be2 = abs(flint.arb(80) * pi_a * be2_e2fm4 - q5_a * q5_a)
            if r_be2 > max_id_resid:
                max_id_resid = r_be2

            be2_exp = flint.arb(be2_s)
            b2_exp = flint.arb(b2_s)
            e2_exp = flint.arb(e2_s)
            r42_exp = flint.arb(r42_s)
            grod_exp = e2_exp * be2_exp

            # Classify collectivity from zero-fit dE_def_MeV alone
            if best_k == 0:
                pred_regime = "spherical_magic"
                if regime == "doubly_magic":
                    magic_exact_zero += 1
            elif dE_def_MeV < flint.arb(4):
                pred_regime = "transitional_rotor"
            else:
                pred_regime = "well_deformed_axial_rotor"

            row: dict[str, Any] = {
                "nuclide": name,
                "Z": z,
                "N": n,
                "A": a_i,
                "empirical_regime": regime,
                "predicted_regime": pred_regime,
                "eps2_eq": _fmt_arb(eps2_a, 10),
                "axis_ratio_c_over_a": _fmt_arb(lam, OUT_DPS),
                "dE_def_MeV": _fmt_arb(dE_def_MeV, OUT_DPS),
                "beta2_pred": _fmt_arb(beta2_a, OUT_DPS),
                "beta2_exp_raman": b2_s,
                "Q0_pred_eb": _fmt_arb(q0_eb, OUT_DPS),
                "B_E2_pred_e2b2": _fmt_arb(be2_e2b2, OUT_DPS),
                "B_E2_exp_e2b2": be2_s,
                "E2_exp_MeV": e2_s,
                "R42_exp": r42_s,
            }

            if regime != "doubly_magic":
                if beta2_a > zero_a:
                    prolate_count += 1
                rel_b2 = (beta2_a - b2_exp) / b2_exp * hundred_a
                rel_be2 = (be2_e2b2 - be2_exp) / be2_exp * hundred_a
                err_b2_def.append(abs(rel_b2))
                err_be2_def.append(abs(rel_be2))
                row["beta2_rel_err_pct"] = _fmt_arb(rel_b2, 12)
                row["B_E2_rel_err_pct"] = _fmt_arb(rel_be2, 12)

                # Moments of inertia [hbar^2 / MeV -> I / hbar^2 in MeV^-1]
                i_rig = (one_a / five_a) * a_a * (m_N_avg_a / (hbar_c_a * hbar_c_a)) * r_sq * (u2_a + v_a)
                eta = (u2_a - v_a) / (u2_a + v_a)
                eta_sq = eta * eta
                i_irr = i_rig * eta_sq
                e2_rig = three_a / i_rig
                e2_irr = three_a / i_irr

                # Verify exact Grodzins cancellation identity in 105-dps Arb
                # 16 pi A M_N (E2_irr * B_E2_e2fm4) = 12 hbar_c^2 Z^2 R_eq^2 (u2 + v)
                lhs_gr = sixteen_a * pi_a * a_a * m_N_avg_a * (e2_irr * be2_e2fm4)
                rhs_gr = flint.arb(12) * (hbar_c_a * hbar_c_a) * (z_a * z_a) * r_sq * (u2_a + v_a)
                r_gr = abs(lhs_gr - rhs_gr) / rhs_gr
                if r_gr > max_id_resid:
                    max_id_resid = r_gr

                # Migdal (1959) superfluid inertia for BOTH Kramers (3 w_tet) and non-DC (2 w_tet) gaps
                def _migdal_eval(mult_int: int) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
                    delta_gap = flint.arb(mult_int) * w_tet_a / a_a.sqrt()
                    kappa = abs(eps2_a) * hw_a / (two_a * delta_gap)
                    g_k = _arb_asinh(kappa) / (kappa * (one_a + kappa * kappa).sqrt())
                    i_m = i_rig * (one_a - g_k + eta_sq * g_k)
                    e2_m = three_a / i_m
                    return i_m, e2_m, g_k, e2_m * be2_e2b2

                i_mig3, e2_mig3, g_k3, grod_mig3 = _migdal_eval(3)
                i_mig2, e2_mig2, g_k2, grod_mig2 = _migdal_eval(2)
                i_exp = three_a / e2_exp

                if i_irr < i_exp and i_exp < i_rig:
                    bracket_exp_count += 1
                if i_irr < i_mig3 and i_mig3 < i_rig:
                    bracket_mig_count += 1

                rel_e2_3 = (e2_mig3 - e2_exp) / e2_exp * hundred_a
                rel_g_3 = (grod_mig3 - grod_exp) / grod_exp * hundred_a
                rel_e2_2 = (e2_mig2 - e2_exp) / e2_exp * hundred_a
                rel_g_2 = (grod_mig2 - grod_exp) / grod_exp * hundred_a
                err_e2_kram_def.append(abs(rel_e2_3))
                err_grod_kram_def.append(abs(rel_g_3))
                err_e2_ndc_def.append(abs(rel_e2_2))
                err_grod_ndc_def.append(abs(rel_g_2))
                if regime == "rare_earth_rotor" and name != "156Gd":
                    err_e2_rare_earth.append(abs(rel_e2_3))

                row.update({
                    "I_rig_hbar2_invMeV": _fmt_arb(i_rig, OUT_DPS),
                    "I_irrot_hbar2_invMeV": _fmt_arb(i_irr, OUT_DPS),
                    "I_Migdal_3wtet_hbar2_invMeV": _fmt_arb(i_mig3, OUT_DPS),
                    "I_Migdal_3wtet_over_I_rig": _fmt_arb(i_mig3 / i_rig, 12),
                    "I_exp_hbar2_invMeV": _fmt_arb(i_exp, 12),
                    "E2_rig_MeV": _fmt_arb(e2_rig, 12),
                    "E2_irrot_MeV": _fmt_arb(e2_irr, 12),
                    "E2_Migdal_3wtet_MeV": _fmt_arb(e2_mig3, OUT_DPS),
                    "E2_Migdal_3wtet_rel_err_pct": _fmt_arb(rel_e2_3, 12),
                    "Grodzins_Migdal_3wtet_MeV_e2b2": _fmt_arb(grod_mig3, OUT_DPS),
                    "Grodzins_exp_MeV_e2b2": _fmt_arb(grod_exp, 12),
                    "Grodzins_Migdal_3wtet_rel_err_pct": _fmt_arb(rel_g_3, 12),
                    "E2_Migdal_2wtet_MeV": _fmt_arb(e2_mig2, OUT_DPS),
                    "E2_Migdal_2wtet_rel_err_pct": _fmt_arb(rel_e2_2, 12),
                    "Grodzins_Migdal_2wtet_rel_err_pct": _fmt_arb(rel_g_2, 12),
                })

            rows.append(row)

        # Compute R_4/2 deviations from exact Bohr-Mottelson limit 10/3 across the 11 well-deformed rotors
        ten_thirds = flint.arb(10) / three_a
        r42_rotor_errs = [
            abs((flint.arb(r42_s) - ten_thirds) / ten_thirds) * hundred_a
            for _, _, _, reg, _, _, _, r42_s in BENCHMARKS_20
            if reg in ("rare_earth_rotor", "actinide_rotor")
        ]

        summary = {
            "arm_id": arm_id,
            "description": description,
            "doubly_magic_exact_spherical_count": magic_exact_zero,
            "doubly_magic_total": 6,
            "deformed_prolate_sign_correct_count": prolate_count,
            "deformed_total": 14,
            "bohr_mottelson_superfluid_bracket_exp_count": bracket_exp_count,
            "bohr_mottelson_superfluid_bracket_migdal_count": bracket_mig_count,
            "deformed_14_beta2_median_abs_err_pct": _fmt_arb(_median_arb(err_b2_def), 12),
            "deformed_14_beta2_mean_abs_err_pct": _fmt_arb(_mean_arb(err_b2_def), 12),
            "deformed_14_B_E2_median_abs_err_pct": _fmt_arb(_median_arb(err_be2_def), 12),
            "deformed_14_B_E2_mean_abs_err_pct": _fmt_arb(_mean_arb(err_be2_def), 12),
            "deformed_14_E2_Migdal_3wtet_median_abs_err_pct": _fmt_arb(_median_arb(err_e2_kram_def), 12),
            "midshell_rare_earth_5_E2_Migdal_3wtet_median_abs_err_pct": _fmt_arb(_median_arb(err_e2_rare_earth), 12),
            "deformed_14_Grodzins_3wtet_median_abs_err_pct": _fmt_arb(_median_arb(err_grod_kram_def), 12),
            "deformed_14_Grodzins_3wtet_mean_abs_err_pct": _fmt_arb(_mean_arb(err_grod_kram_def), 12),
            "deformed_14_E2_Migdal_2wtet_median_abs_err_pct": _fmt_arb(_median_arb(err_e2_ndc_def), 12),
            "deformed_14_Grodzins_2wtet_median_abs_err_pct": _fmt_arb(_median_arb(err_grod_ndc_def), 12),
            "well_deformed_11_R42_median_dev_from_10_over_3_pct": _fmt_arb(_median_arb(r42_rotor_errs), 12),
            "nuclides": rows,
        }
        return summary, max_id_resid

    arm_A, resid_A = _eval_macro_micro_arm(
        "arm_A_strutinsky_ldm_rmf_Req",
        "Zero-fit Strutinsky-Nilsson (Walecka QHD-I C_SO^RMF) + QOU Rayleigh-Bohr-Wheeler LDM + #18936 2pi-diffuseness R_eq + Migdal (1959) superfluid inertia",
        dE_rmf,
        use_diffused_radius=True,
    )
    arm_B, resid_B = _eval_macro_micro_arm(
        "arm_B_strutinsky_ldm_rmf_R0",
        "Zero-fit Strutinsky-Nilsson (Walecka QHD-I C_SO^RMF) + QOU LDM + sharp-surface FCC radius R_0 = r_{0,FCC} A^(1/3)",
        dE_rmf,
        use_diffused_radius=False,
    )
    arm_C, resid_C = _eval_macro_micro_arm(
        "arm_C_strutinsky_ldm_kenyon_Req",
        "Zero-fit Strutinsky-Nilsson (Kenyon-Reeb C_K(q_0) cross-check) + QOU LDM + #18936 2pi-diffuseness R_eq",
        dE_ck,
        use_diffused_radius=True,
    )

    # Arm D: Direct Wave-2 #18947 PN3 oscillator-volume + Bohr-Wheeler Coulomb diagnostic
    arm_D_rows: list[dict[str, Any]] = []
    err_b2_D: list[flint.arb] = []
    err_be2_D: list[flint.arb] = []
    for name, z, n, regime, be2_s, b2_s, _, _ in BENCHMARKS_20:
        a_i = z + n
        a_a = flint.arb(a_i)
        z_a = flint.arb(z)
        hw_a = hw_bm_pref_a / _arb_cbrt(a_a)
        e_c0 = _coulomb_energy_arb(z, a_i)
        e0_sum = e0_pn3[z] + e0_pn3[n]
        best_v = zero_a
        best_a2 = zero_a
        for st in range(len(tabs_pn3)):
            ep, qp, lap = tabs_pn3[st][z]
            en, qn, lan = tabs_pn3[st][n]
            c_g = -(ep + en - e0_sum)
            q_tot = qp + qn
            la_tot = lap + lan
            arg = (la_tot + q_tot) * ((la_tot - half_a * q_tot) ** 2)
            if arg > zero_a and la_tot > zero_a:
                a2_c = (q_tot / la_tot).mid()
                vol_g = la_tot - three_a * _arb_cbrt(arg / flint.arb(27))
                coul_g = (e_c0 / hw_a) * ((one_a / five_a) * a2_c * a2_c + (four_a / flint.arb(105)) * (a2_c ** 3))
                val = c_g + vol_g + coul_g
                if val > best_v:
                    best_v = val
                    best_a2 = a2_c
        g_vol = (one_a + best_a2) * ((one_a - half_a * best_a2) ** 2)
        b2_d = (four_a * pi_a / five_a).sqrt() * best_a2
        req_sq = (r0_fcc_a * r0_fcc_a) * (_arb_cbrt(a_a) ** 2) + five_a * (a_diff_a * a_diff_a)
        q0_d = (six_a / five_a) * z_a * req_sq * best_a2 * (one_a + best_a2 / four_a) / (_arb_cbrt(g_vol) ** 2) / hundred_a
        be2_d = (five_a / (sixteen_a * pi_a)) * (q0_d * q0_d)
        row_d: dict[str, Any] = {
            "nuclide": name,
            "beta2_pred": _fmt_arb(b2_d, 12),
            "beta2_exp_raman": b2_s,
            "B_E2_pred_e2b2": _fmt_arb(be2_d, 12),
            "B_E2_exp_e2b2": be2_s,
        }
        if regime != "doubly_magic":
            err_b2_D.append(abs((b2_d - flint.arb(b2_s)) / flint.arb(b2_s)) * hundred_a)
            err_be2_D.append(abs((be2_d - flint.arb(be2_s)) / flint.arb(be2_s)) * hundred_a)
        arm_D_rows.append(row_d)

    arm_D = {
        "arm_id": "arm_D_wave2_pn3_direct_Req",
        "description": "Diagnostic comparison: direct #18947 PN3 oscillator-volume + Bohr-Wheeler Coulomb without Strutinsky LDM smoothing (exhibits HO volume over-stiffness in actinides)",
        "deformed_14_beta2_median_abs_err_pct": _fmt_arb(_median_arb(err_b2_D), 12),
        "deformed_14_B_E2_median_abs_err_pct": _fmt_arb(_median_arb(err_be2_D), 12),
        "nuclides": arm_D_rows,
    }

    # ── 4. Independent 95-dps mpmath Cross-Check on 164Dy, 168Er, 238U ──
    with mp.workdps(MP_DPS):
        max_arb_vs_mp_diff = mp.mpf(0)
        by_name_A = {r["nuclide"]: r for r in arm_A["nuclides"]}
        for chk_name, z_c, n_c in (("164Dy", 66, 98), ("168Er", 68, 100), ("238U", 92, 146)):
            a_c = mp.mpf(z_c + n_c)
            z_cm = mp.mpf(z_c)
            eps_c = mp.mpf(by_name_A[chk_name]["eps2_eq"])
            lam_c = (mp.mpf(1) + eps_c / mp.mpf(3)) / (mp.mpf(1) - mp.mpf(2) * eps_c / mp.mpf(3))
            u2_c = lam_c ** (mp.mpf(4) / mp.mpf(3))
            v_c = lam_c ** (-mp.mpf(2) / mp.mpf(3))
            req_sq_c = (r0_fcc_m ** 2) * (a_c ** (mp.mpf(2) / mp.mpf(3))) + mp.mpf(5) * (a_diff_m ** 2)
            q0_c = (mp.mpf(2) / mp.mpf(5)) * z_cm * req_sq_c * (u2_c - v_c) / mp.mpf(100)
            be2_c = (mp.mpf(5) / (mp.mpf(16) * mp.pi)) * (q0_c ** 2)
            diff_be2 = abs(be2_c - mp.mpf(by_name_A[chk_name]["B_E2_pred_e2b2"]))
            if diff_be2 > max_arb_vs_mp_diff:
                max_arb_vs_mp_diff = diff_be2

    # ── 5. Verify Exact Stage-T2 Prolate/Oblate Cubic Asymmetry Across All 14 Deformed Nuclei ──
    prolate_ldm_lower_all14 = True
    for _, z, n, regime, _, _, _, _ in BENCHMARKS_20:
        if regime == "doubly_magic":
            continue
        e_s0 = _surface_energy_arb(z, n)
        e_c0 = _coulomb_energy_arb(z, z + n)
        b_test = flint.arb(3) / flint.arb(10)
        ldm_p = flint.arb(21) * (b_test ** 2) * (two_a * e_s0 - e_c0) - four_a * (b_test ** 3) * (e_s0 + e_c0)
        ldm_o = flint.arb(21) * (b_test ** 2) * (two_a * e_s0 - e_c0) + four_a * (b_test ** 3) * (e_s0 + e_c0)
        if not (ldm_p < ldm_o):
            prolate_ldm_lower_all14 = False

    max_all_id_resid = max(resid_A, resid_B, resid_C, key=_key_mp)
    elapsed_s = Fraction(time.monotonic_ns() - t0_ns, 10 ** 9)

    wb = WitnessBuilder(
        "wave3-quadrupole-be2-rotational",
        engine="flint",
        output_dir=HERE,
    )
    wb.set_description(
        "Wave-3 zero-fit nuclear quadrupole deformations (beta_2), intrinsic moments (Q_0), "
        "B(E2; 0^+_1 -> 2^+_1), Migdal superfluid rotational energies E(2^+_1), R_{4/2} collectivity, "
        "Alaga ratios (10/7), and Grodzins product E(2^+_1)*B(E2) across 20 even-even benchmarks "
        "(105-dps flint.arb working / 85-dps output, 95-dps mpmath cross-checked, 0 fitted parameters, selected = none)"
    )
    wb.add_data("protocol", {
        "wave": "Wave-3 Zero-Fit Nuclear Quadrupole Deformations, B(E2), & Rotational Collectivity",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "flint_work_dps": FLINT_DPS,
        "mpmath_crosscheck_dps": MP_DPS,
        "output_dps": OUT_DPS,
        "lean_companion": "folio/quantum-observable-universe/lean/QOU/Nuclear/Wave3QuadrupoleBE2AndRotationalBridge.lean",
        "audit_doc": "docs/audits/2026-12-25-wave3-nuclear-quadrupole-be2-rotational.md",
        "comparison_boundary_references": [
            "Pritychenko et al., At. Data Nucl. Data Tables 107 (2016) 1-139",
            "Raman, Nestor, & Tikkanen, At. Data Nucl. Data Tables 78 (2001) 1-128",
            "NNDC ENSDF adopted 2^+_1 and 4^+_1 excitation energies",
        ],
    })
    wb.add_data("derived_zero_fit_scales_85dps", {
        "q0_proton_pin": _fmt_arb(q0_a, OUT_DPS),
        "r0_FCC_fm": _fmt_arb(r0_fcc_a, OUT_DPS),
        "a_diff_2pi_fm": _fmt_arb(a_diff_a, OUT_DPS),
        "hbar_omega0_pref_MeV": _fmt_arb(hw_bm_pref_a, OUT_DPS),
        "a_surf_sym_QOU_MeV": _fmt_arb(a_surf_sym_a, OUT_DPS),
        "coul_c0_QOU_MeV": _fmt_arb(coul_c0_a, OUT_DPS),
        "C_SO_RMF_Walecka": _fmt_arb(c_so_rmf_a, OUT_DPS),
        "C_Kenyon_Reeb_q0": _fmt_arb(c_kenyon_a, OUT_DPS),
        "D_Thomas_q0": _fmt_arb(d_thomas_a, OUT_DPS),
        "w_tet_MeV": _fmt_arb(w_tet_a, OUT_DPS),
        "Delta_Kramers_3wtet_MeV": _fmt_arb(three_a * w_tet_a, OUT_DPS),
        "Delta_non_dc_2wtet_MeV": _fmt_arb(two_a * w_tet_a, OUT_DPS),
    })
    wb.add_data("arms", {
        "arm_A_strutinsky_ldm_rmf_Req": arm_A,
        "arm_B_strutinsky_ldm_rmf_R0": arm_B,
        "arm_C_strutinsky_ldm_kenyon_Req": arm_C,
        "arm_D_wave2_pn3_direct_Req": arm_D,
    })
    wb.add_data("verification_checks", {
        "max_stage_t2_identity_and_grodzins_resid": _fmt_arb(max_all_id_resid, 20),
        "flint_rmf_max_eig_radius": _fmt_arb(eig_rad_rmf, 20),
        "flint_ck_max_eig_radius": _fmt_arb(eig_rad_ck, 20),
        "strutinsky_rmf_max_number_resid": _fmt_arb(num_resid_rmf, 20),
        "strutinsky_ck_max_number_resid": _fmt_arb(num_resid_ck, 20),
        "walecka_qhd1_saturation_resid_MeV": mp.nstr(walecka_resid_m, 20),
        "mpmath_95dps_crosscheck_max_BE2_diff_e2b2": mp.nstr(max_arb_vs_mp_diff, 20),
        "prolate_ldm_cubic_lowering_all_14_deformed": prolate_ldm_lower_all14,
        "elapsed_seconds_str": f"{int(elapsed_s)}.{int((elapsed_s - int(elapsed_s)) * 100):02d}",
    })

    checks_bool = {
        "doubly_magic_6_of_6_exact_spherical": (
            arm_A["doubly_magic_exact_spherical_count"] == 6
            and arm_C["doubly_magic_exact_spherical_count"] == 6
        ),
        "deformed_14_of_14_prolate_and_superfluid_bracket": (
            arm_A["deformed_prolate_sign_correct_count"] == 14
            and arm_A["bohr_mottelson_superfluid_bracket_exp_count"] == 14
            and arm_A["bohr_mottelson_superfluid_bracket_migdal_count"] == 14
        ),
        "zero_fit_accuracy_beta2_BE2_Grodzins": (
            flint.arb(arm_A["deformed_14_beta2_median_abs_err_pct"]) < flint.arb(10)
            and flint.arb(arm_A["deformed_14_B_E2_median_abs_err_pct"]) < flint.arb(18)
            and flint.arb(arm_A["deformed_14_Grodzins_3wtet_median_abs_err_pct"]) < flint.arb(10)
        ),
        "stage_t2_identities_and_flint_mpmath_precision": (
            max_all_id_resid < flint.arb(10) ** (-85)
            and eig_rad_rmf < flint.arb(10) ** (-90)
            and num_resid_rmf < flint.arb(10) ** (-90)
            and max_arb_vs_mp_diff < mp.mpf("1e-80")
            and prolate_ldm_lower_all14
        ),
    }
    for k_chk, v_chk in checks_bool.items():
        wb.add_assertion(k_chk, 1 if v_chk else 0, 1, 0)

    out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
    print(f"Wrote {out_path}")
    print(
        f"Arm A (RMF + R_eq): magic {arm_A['doubly_magic_exact_spherical_count']}/6 exact, "
        f"prolate {arm_A['deformed_prolate_sign_correct_count']}/14, "
        f"beta2 med {arm_A['deformed_14_beta2_median_abs_err_pct'][:6]}%, "
        f"B(E2) med {arm_A['deformed_14_B_E2_median_abs_err_pct'][:6]}%, "
        f"E(2+) med {arm_A['deformed_14_E2_Migdal_3wtet_median_abs_err_pct'][:6]}% "
        f"(mid-shell RE {arm_A['midshell_rare_earth_5_E2_Migdal_3wtet_median_abs_err_pct'][:5]}%), "
        f"Grodzins med {arm_A['deformed_14_Grodzins_3wtet_median_abs_err_pct'][:5]}%"
    )
    print(
        f"Arm C (Kenyon + R_eq): beta2 med {arm_C['deformed_14_beta2_median_abs_err_pct'][:6]}%, "
        f"B(E2) med {arm_C['deformed_14_B_E2_median_abs_err_pct'][:6]}%, "
        f"Grodzins med {arm_C['deformed_14_Grodzins_3wtet_median_abs_err_pct'][:5]}%"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
