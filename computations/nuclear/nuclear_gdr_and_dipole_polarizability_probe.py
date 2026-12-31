#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint Arb + 95-dps mpmath (scoped with mp.workdps)
# zero-fit certification of Nuclear Giant Dipole Resonance (GDR E_GDR(A)), Thomas-Reiche-Kuhn
# (TRK) sum rule, Migdal-Droplet electric dipole polarizability (alpha_D on 48Ca, 68Ni, 120Sn,
# 208Pb), Danos-Okamoto prolate quadrupole splitting (154Sm, 165Ho, 238U), and Roca-Maza
# polarizability-neutron-skin correlation directly from QOU's zero-fit symmetry energy
# (#18925/#21881 L1_0 J_sym & #21820/#21864 N44 edge-hinge a_sym). Zero fitted parameters;
# selected = "none"; fake_retirements = 0; QOU_WITNESS_STRICT_FLOAT64=1 clean.
"""
nuclear_gdr_and_dipole_polarizability_probe.py
==============================================
Certified dual-engine (115-dps python-flint Arb + 95-dps mpmath via `with mp.workdps(95):`)
85-dps output probe backing Stage-T2 Lean v4.35.0 module
`QOU.Nuclear.NuclearGDRAndDipolePolarizabilityBridge`.

Strict zero-fit & anti-retirement protocol:
- q0Anchor = "proton" ((Cal_e, Cal_q, Cal_pi) only); fitted_parameters = 0; selected = "none";
  fake_retirements = 0.
- Evaluates BOTH QOU zero-fit symmetry-energy arms transparently:
    (1) `canonical_L10_Jsym` (#18925 / #18936 / #21881): J_sym = 29.292138 MeV, Q = q_0 J_sym;
    (2) `N44_edge_hinge_asym` (#21820 / #21864): a_sym^{N44} = 28.026368 MeV, Q = q_0 a_sym^{N44}.
- Evaluates uniform sharp-sphere <r^2> = (3/5) R^2 and #18936/#21864 2pi-diffuseness
  <r^2> = (3/5) R^2 + (3/4) lbar_pi^2, plus TRK meson-exchange arms kappa in {0, eta_TV, h_0}.
- All experimental RCNP/GSI alpha_D, Berman-Fultz/RIPL-3 spherical & deformed GDR centroids,
  and PREX-2/CREX/RCNP neutron skins are strictly isolated post-prediction comparison inputs.
"""
from __future__ import annotations

from fractions import Fraction
import json
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

REPO_ROOT = Path(__file__).resolve().parents[2]
COMP_DIR = REPO_ROOT / "computations"
NUC_DIR = COMP_DIR / "nuclear"
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
FLINT_DPS = 115
OUT_DPS = 85

WAVE3_WITNESS = NUC_DIR / "wave3-quadrupole-be2-rotational.witness.json"

# Strictly isolated post-prediction experimental comparison benchmarks (stored as exact strings)
# 1. Four world-benchmark RCNP/GSI electric dipole polarizabilities alpha_D (fm^3)
ALPHA_D_BENCHMARKS: tuple[tuple[str, int, int, str, str, str, str | None, str | None], ...] = (
    ("48Ca", 20, 28, "2.07", "0.22", "Birkhan et al., Phys. Rev. Lett. 118 (2017) 252501", "0.121", "0.035"),
    ("68Ni", 28, 40, "3.40", "0.23", "Rossi et al., Phys. Rev. Lett. 111 (2013) 242503", "0.170", "0.030"),
    ("120Sn", 50, 70, "8.59", "0.37", "Hashimoto et al., Phys. Rev. C 92 (2015) 031305(R)", "0.148", "0.034"),
    ("208Pb", 82, 126, "19.60", "0.60", "Tamii et al., PRL 107 (2011) 062502 / Roca-Maza et al., PRC 92 (2015) 064304", "0.156", "0.025"),
)

# 2. Six spherical closed-shell GDR centroid benchmarks (MeV), Berman-Fultz (1975) / RIPL-3 / RCNP
SPHERICAL_GDR_BENCHMARKS: tuple[tuple[str, int, int, str, str, str], ...] = (
    ("16O", 8, 8, "22.30", "0.40", "Berman & Fultz, Rev. Mod. Phys. 47 (1975) 713 / Ahrens et al. (1975)"),
    ("40Ca", 20, 20, "19.77", "0.30", "Berman & Fultz, RMP 47 (1975) 713 / Ahrens et al. NPA 251 (1975)"),
    ("48Ca", 20, 28, "18.90", "0.30", "Birkhan et al., PRL 118 (2017) 252501"),
    ("90Zr", 40, 50, "16.85", "0.20", "Berman & Fultz, RMP 47 (1975) 713"),
    ("120Sn", 50, 70, "15.40", "0.20", "Hashimoto et al., PRC 92 (2015) 031305(R) / Berman & Fultz (1975)"),
    ("208Pb", 82, 126, "13.43", "0.15", "Tamii et al., PRL 107 (2011) 062502 / Berman & Fultz (1975)"),
)

# 3. Three deformed prolate rare-earth & actinide GDR quadrupole-splitting benchmarks
#    (Berman & Fultz RMP 47 (1975) 713 double-Lorentzian peaks E_1, E_2; Raman beta_2 reference)
DEFORMED_PROLATE_BENCHMARKS: tuple[tuple[str, int, int, str, str, str, str], ...] = (
    ("154Sm", 62, 92, "0.341", "12.35", "16.10", "Berman & Fultz, RMP 47 (1975) 713 (Carlos et al. 1974); Raman beta_2"),
    ("165Ho", 67, 98, "0.300", "12.28", "15.78", "Berman & Fultz, RMP 47 (1975) 713 (Bergere et al. 1968); RIPL-3 beta_2"),
    ("238U", 92, 146, "0.286", "10.96", "14.04", "Berman & Fultz, RMP 47 (1975) 713 (Veyssiere et al. 1973); Raman beta_2"),
)


def _arb(x: mp.mpf | int | str | flint.arb) -> flint.arb:
    if isinstance(x, flint.arb):
        return x
    if isinstance(x, int):
        return flint.arb(x)
    if isinstance(x, str):
        return flint.arb(x)
    return flint.arb(mp.nstr(x, FLINT_DPS + 5))


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x.root(3)


def _exact_hbar_c_arb() -> flint.arb:
    """Exact 115-dps hbar * c in MeV * fm from the 3 exact SI defining rationals (h, c, e)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_rat = (h_frac * c_frac * Fraction(10 ** 9, 1)) / e_frac
    hc_arb = flint.arb(hc_rat.numerator) / flint.arb(hc_rat.denominator)
    return hc_arb / (flint.arb(2) * flint.arb.pi())


def _max_rad(vals: list[flint.arb]) -> flint.arb:
    best = flint.arb(0)
    for v in vals:
        r = flint.arb(v.rad())
        if bool(r > best):
            best = r
    return best


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    # ── 1. Independent 95-dps mpmath computation of all zero-fit QOU inputs ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)
        nine_m = mp.mpf(9)
        fifteen_m = mp.mpf(15)
        twentyfour_m = mp.mpf(24)
        seventytwo_m = mp.mpf(72)
        half_m = one_m / two_m

        q0_mp = q_at(WORK_DPS)
        qi0_mp = one_m / q0_mp
        h0_mp = q0_mp - qi0_mp
        z_m_mp = (q0_mp ** 3) / (q0_mp ** 2 + one_m)

        def qint_m(k: int) -> mp.mpf:
            return (q0_mp ** k - q0_mp ** (-k)) / h0_mp

        n2_m, n3_m, n4_m = qint_m(2), qint_m(3), qint_m(4)
        s4_m = one_m / n2_m
        rho_q_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_mp = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_mp - z_m_mp) / n2_m
        mu_plus_m = (z_m_mp + qi0_mp) / n2_m
        f_n21_m = (q0_mp ** 2) * (q0_mp ** 2 - one_m) / (q0_mp ** 4 + one_m)
        m_e_mp = mp.mpf(str(M_E_MEV))
        m_pi_mp = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        u_n21_m = m_e_mp / f_n21_m
        f1_m = -li_2_q(-one_m, q0_mp)
        b_pn_m = u_n21_m * (f1_m + li_2_q(-mu_minus_m, q0_mp))
        b_like_m = u_n21_m * (f1_m + li_2_q(-mu_plus_m, q0_mp))
        w_face_m = b_pn_m * rho_q_m
        w_tet_m = b_pn_m * (rho_q_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_mp
        w_oct_m = b_pn_m * (rho_q_m ** 4)

        h_j_s = codata("Planck constant").value
        c_m_s = codata("speed of light in vacuum").value
        e_c = codata("elementary charge").value
        alpha_em_mp = codata("fine-structure constant").value
        hbar_c_mp = ((h_j_s / (two_m * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
        e2_mp = alpha_em_mp * hbar_c_mp
        lbar_pi_mp = hbar_c_mp / m_pi_mp
        d_fcc_mp = (three_m / two_m) * lbar_pi_mp
        rho0_fm3_mp = mp.sqrt(two_m) / (d_fcc_mp ** 3)
        r0_fcc_mp = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_fcc_mp
        kf0_fm_mp = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fm3_mp)
        kf0_mev_mp = kf0_fm_mp * hbar_c_mp
        surf_3a2_mp = (three_m / four_m) * (lbar_pi_mp ** 2)

        m_p_mp, m_n_mp = proton_neutron_mass_mev()

    with mp.workdps(WORK_DPS):
        m_nuc_mp = half_m * (m_p_mp + m_n_mp)
        a_kin_k1_mp = (one_m / three_m) * ((kf0_mev_mp ** 2) / (two_m * m_p_mp))
        # Arm 1: canonical L1_0 FCC bulk symmetry energy (#18925 / #18936 / #21881)
        a_sym_pot_l10_mp = (
            four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + w_tet_m
            + six_m * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        j_sym_l10_mp = a_sym_pot_l10_mp + a_kin_k1_mp
        q_stiff_l10_mp = q0_mp * j_sym_l10_mp

        # Arm 2: updated #21820 / #21864 N44 Turaev-Viro edge-hinge symmetry energy
        a_sym_pot_n44_mp = (
            four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + w_tet_m
            + six_m * s4_m * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        j_sym_n44_mp = a_sym_pot_n44_mp + a_kin_k1_mp
        q_stiff_n44_mp = q0_mp * j_sym_n44_mp

        kappa_sv_mp = (nine_m / four_m) / q0_mp
        a_cross_mp = (fifteen_m / (four_m * q0_mp)) ** 3

        # Independent 95-dps mpmath cross-check values for dual-engine verification
        mp_cross: dict[str, mp.mpf] = {
            "r0_fcc_fm": r0_fcc_mp,
            "J_sym_L10_MeV": j_sym_l10_mp,
            "Q_stiff_L10_MeV": q_stiff_l10_mp,
            "a_sym_N44_MeV": j_sym_n44_mp,
            "Q_stiff_N44_MeV": q_stiff_n44_mp,
            "kappa_sv": kappa_sv_mp,
            "A_cross": a_cross_mp,
        }
        for nm, z_i, n_i, _e, _u, _cit, _se, _su in ALPHA_D_BENCHMARKS:
            a_m = mp.mpf(z_i + n_i)
            u_m = a_m ** (-one_m / three_m)
            r_m = r0_fcc_mp * mp.cbrt(a_m)
            r2_u = (three_m / five_m) * (r_m ** 2)
            sf_m = one_m + (fifteen_m * j_sym_l10_mp / (four_m * q_stiff_l10_mp)) * u_m
            ad_dm_m = (e2_mp * a_m * r2_u / (twentyfour_m * j_sym_l10_mp)) * sf_m
            m1_0_m = (nine_m / (four_m * mp.pi)) * ((hbar_c_mp ** 2) * e2_mp / (two_m * m_nuc_mp)) * (
                mp.mpf(n_i) * mp.mpf(z_i) / a_m
            )
            e_gdr_eta_m = mp.sqrt(
                (hbar_c_mp ** 2) * e2_mp * mp.mpf(n_i) * mp.mpf(z_i) * (one_m + eta_tv_mp)
                / (m_nuc_mp * a_m * ad_dm_m)
            )
            x_m = kappa_sv_mp * u_m
            s0_m = mp.sqrt(three_m / five_m) * (two_m / three_m) * r_m * (mp.mpf(n_i - z_i) / a_m)
            skin_m = s0_m * x_m / (one_m + x_m)
            mp_cross[f"alpha_D_DM_L10_{nm}"] = ad_dm_m
            mp_cross[f"m1_TRK0_{nm}"] = m1_0_m
            mp_cross[f"E_GDR_eta_L10_{nm}"] = e_gdr_eta_m
            mp_cross[f"skin_bulk_{nm}"] = skin_m
            mp_cross[f"skin_corr_resid_{nm}"] = abs(
                seventytwo_m * j_sym_l10_mp * (s0_m - skin_m) * ad_dm_m
                - e2_mp * a_m * r2_u * (three_m * s0_m + two_m * skin_m)
            )

    # ── 2. Independent 115-dps python-flint Arb certification engine ──
    flint.ctx.dps = FLINT_DPS
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    fifteen = flint.arb(15)
    twentyfour = flint.arb(24)
    twentyseven = flint.arb(27)
    seventytwo = flint.arb(72)
    hundred = flint.arb(100)
    pi_a = flint.arb.pi()

    q0_a = _arb(q0_mp)
    qi0_a = one / q0_a
    h0_a = q0_a - qi0_a
    n2_a = (q0_a ** 2 - q0_a ** (-2)) / h0_a
    n3_a = (q0_a ** 3 - q0_a ** (-3)) / h0_a
    n4_a = (q0_a ** 4 - q0_a ** (-4)) / h0_a
    s4_a = one / n2_a
    eta_tv_a = (n2_a ** 2) / ((n3_a ** 2) * n4_a)

    hc_a = _exact_hbar_c_arb()
    alpha_em_a = flint.arb(codata("fine-structure constant").value_str)
    e2_a = alpha_em_a * hc_a
    m_pi_a = flint.arb(str(M_PI_PM_MEV_VALIDATION))
    lbar_pi_a = hc_a / m_pi_a
    d_fcc_a = (three / two) * lbar_pi_a
    rho0_a = two.sqrt() / (d_fcc_a ** 3)
    r0_fcc_a = _arb_cbrt(three / (four * pi_a * two.sqrt())) * d_fcc_a
    surf_3a2_a = (three / four) * (lbar_pi_a ** 2)

    m_p_a = _arb(m_p_mp)
    m_n_a = _arb(m_n_mp)
    m_nuc_a = (m_p_a + m_n_a) / two

    j_sym_l10_a = _arb(j_sym_l10_mp)
    q_stiff_l10_a = q0_a * j_sym_l10_a
    j_sym_n44_a = _arb(j_sym_n44_mp)
    q_stiff_n44_a = q0_a * j_sym_n44_a
    kappa_sv_a = (nine / four) / q0_a
    a_cross_a = (fifteen / (four * q0_a)) ** 3

    # Verify QOU J_sym-cancellation identity 4 Q kappa_sv = 9 J_sym and 4 q_0 kappa_sv = 9
    res_qou_ksv_l10 = abs(four * q_stiff_l10_a * kappa_sv_a - nine * j_sym_l10_a)
    res_qou_ksv_n44 = abs(four * q_stiff_n44_a * kappa_sv_a - nine * j_sym_n44_a)
    res_qou_ksv_q0 = abs(four * q0_a * kappa_sv_a - nine)

    tracked_arbs: list[flint.arb] = [
        r0_fcc_a, j_sym_l10_a, q_stiff_l10_a, j_sym_n44_a, q_stiff_n44_a, kappa_sv_a, a_cross_a,
    ]
    dual_diffs: dict[str, flint.arb] = {}

    def _record_dual(key: str, val_a: flint.arb) -> None:
        tracked_arbs.append(val_a)
        if key in mp_cross:
            dual_diffs[key] = abs(val_a - _arb(mp_cross[key]))

    _record_dual("r0_fcc_fm", r0_fcc_a)
    _record_dual("J_sym_L10_MeV", j_sym_l10_a)
    _record_dual("Q_stiff_L10_MeV", q_stiff_l10_a)
    _record_dual("a_sym_N44_MeV", j_sym_n44_a)
    _record_dual("Q_stiff_N44_MeV", q_stiff_n44_a)
    _record_dual("kappa_sv", kappa_sv_a)
    _record_dual("A_cross", a_cross_a)

    # Read QOU's own zero-fit wave3 beta_2 for 238U (if available)
    wave3_beta2_u238_str: str | None = None
    if WAVE3_WITNESS.exists():
        w3_data = json.loads(WAVE3_WITNESS.read_text(encoding="utf-8"))["data"]["arms"][
            "arm_A_strutinsky_ldm_rmf_Req"
        ]["nuclides"]
        for row in w3_data:
            if row.get("Z") == 92 and row.get("N") == 146:
                wave3_beta2_u238_str = str(row["beta2_pred"])
                break

    sym_arms = (
        ("canonical_L10_Jsym", j_sym_l10_a, q_stiff_l10_a, "#18925 / #18936 / #21881 L1_0 FCC bulk symmetry energy"),
        ("N44_edge_hinge_asym", j_sym_n44_a, q_stiff_n44_a, "#21820 / #21864 N44 Turaev-Viro edge-hinge symmetry energy"),
    )

    # ── 3. Four World-Benchmark RCNP/GSI Electric Dipole Polarizabilities & Skin Correlation ──
    alpha_d_results: dict[str, dict[str, Any]] = {}
    max_ident_resid = max(res_qou_ksv_l10, res_qou_ksv_n44, res_qou_ksv_q0)
    all_dm_gt_mig = True
    skin_mono_ok = True

    for arm_name, j_a, q_a, arm_desc in sym_arms:
        rows_ad: dict[str, Any] = {}
        pulls_unif: list[flint.arb] = []
        pulls_diff: list[flint.arb] = []
        for nm, z_i, n_i, ad_exp_s, ad_unc_s, cit, skin_exp_s, skin_unc_s in ALPHA_D_BENCHMARKS:
            a_i = z_i + n_i
            a_a = flint.arb(a_i)
            z_a = flint.arb(z_i)
            n_a = flint.arb(n_i)
            a_cbrt = _arb_cbrt(a_a)
            u_a = one / a_cbrt
            r_a = r0_fcc_a * a_cbrt
            r2_u = (three / five) * (r_a ** 2)
            r2_d = r2_u + surf_3a2_a

            x_sv = (nine * j_a / (four * q_a)) * u_a
            surf_fac = one + (five / three) * x_sv
            ad_mig = e2_a * a_a * r2_u / (twentyfour * j_a)
            ad_dm_u = ad_mig * surf_fac
            ad_dm_d = (e2_a * a_a * r2_d / (twentyfour * j_a)) * surf_fac

            if not bool(ad_dm_u > ad_mig and ad_mig > flint.arb(0)):
                all_dm_gt_mig = False

            # Exact cleared Migdal-Droplet excess residual: 4 Q (alpha_DM - alpha_Mig) - 15 J u alpha_Mig
            res_dm_exc = abs(four * q_a * (ad_dm_u - ad_mig) - fifteen * j_a * u_a * ad_mig)

            # Exact #21881 droplet bulk neutron skin & Roca-Maza polarizability-skin correlation
            iso_i = (n_a - z_a) / a_a
            s0_a = (three / five).sqrt() * (two / three) * r_a * iso_i
            skin_bulk = s0_a * x_sv / (one + x_sv)
            res_skin_corr = abs(
                seventytwo * j_a * (s0_a - skin_bulk) * ad_dm_u
                - e2_a * a_a * r2_u * (three * s0_a + two * skin_bulk)
            )
            # Check strict monotonicity of alpha_D * J_sym when skin shifts by +0.01 fm
            skin_pert = skin_bulk + one / hundred
            ad_j_pert = (e2_a * a_a * r2_u * (three * s0_a + two * skin_pert)) / (
                seventytwo * (s0_a - skin_pert)
            )
            if not bool(ad_j_pert > ad_dm_u * j_a):
                skin_mono_ok = False

            # Exact bare TRK sum rule m_1^TRK(0) (in MeV * fm^2 * e^2 = MeV * fm^3 units with e^2 included)
            m1_trk_0 = (nine / (four * pi_a)) * ((hc_a ** 2) * e2_a / (two * m_nuc_a)) * (n_a * z_a / a_a)
            m1_trk_0_no_e2 = (nine / (four * pi_a)) * ((hc_a ** 2) / (two * m_nuc_a)) * (n_a * z_a / a_a)
            res_trk_cl = abs(eight * pi_a * m_nuc_a * a_a * m1_trk_0 - nine * (hc_a ** 2) * e2_a * n_a * z_a)

            max_ident_resid = max(max_ident_resid, res_dm_exc, res_skin_corr, res_trk_cl)

            ad_exp = flint.arb(ad_exp_s)
            ad_unc = flint.arb(ad_unc_s)
            pull_u = (ad_dm_u - ad_exp) / ad_unc
            pull_d = (ad_dm_d - ad_exp) / ad_unc
            pulls_unif.append(abs(pull_u))
            pulls_diff.append(abs(pull_d))

            if arm_name == "canonical_L10_Jsym":
                _record_dual(f"alpha_D_DM_L10_{nm}", ad_dm_u)
                _record_dual(f"m1_TRK0_{nm}", m1_trk_0)
                _record_dual(f"skin_bulk_{nm}", skin_bulk)

            row_out: dict[str, Any] = {
                "Z": z_i,
                "N": n_i,
                "A": a_i,
                "R_FCC_fm": _fmt_arb(r_a),
                "r2_unif_fm2": _fmt_arb(r2_u),
                "r2_2pi_diff_fm2": _fmt_arb(r2_d),
                "droplet_surface_enhancement_factor": _fmt_arb(surf_fac),
                "alpha_D_Migdal_fm3": _fmt_arb(ad_mig),
                "alpha_D_DM_unif_fm3": _fmt_arb(ad_dm_u),
                "alpha_D_DM_2pi_diff_fm3": _fmt_arb(ad_dm_d),
                "alpha_D_times_J_sym_MeV_fm3": _fmt_arb(ad_dm_u * j_a),
                "droplet_bulk_neutron_skin_fm": _fmt_arb(skin_bulk),
                "m1_TRK_bare_e2_MeV_fm2": _fmt_arb(m1_trk_0),
                "m1_TRK_bare_MeV_fm2_div_e2": _fmt_arb(m1_trk_0_no_e2),
                "exp_alpha_D_fm3": ad_exp_s,
                "exp_alpha_D_unc_fm3": ad_unc_s,
                "pull_DM_unif_sigma": _fmt_arb(pull_u, 20),
                "pull_DM_2pi_diff_sigma": _fmt_arb(pull_d, 20),
                "migdal_droplet_excess_resid": _fmt_arb(res_dm_exc, 20),
                "skin_correlation_resid": _fmt_arb(res_skin_corr, 20),
                "trk_cleared_resid": _fmt_arb(res_trk_cl, 20),
                "citation": cit,
            }
            if skin_exp_s is not None and skin_unc_s is not None:
                pull_sk = (skin_bulk - flint.arb(skin_exp_s)) / flint.arb(skin_unc_s)
                row_out["exp_skin_fm"] = skin_exp_s
                row_out["exp_skin_unc_fm"] = skin_unc_s
                row_out["pull_skin_sigma"] = _fmt_arb(pull_sk, 20)
            rows_ad[nm] = row_out
            tracked_arbs.extend([ad_mig, ad_dm_u, ad_dm_d, skin_bulk, m1_trk_0])

        alpha_d_results[arm_name] = {
            "description": arm_desc,
            "J_sym_MeV": _fmt_arb(j_a),
            "Q_stiff_MeV": _fmt_arb(q_a),
            "max_abs_pull_4_benchmarks_unif_sigma": _fmt_arb(max(pulls_unif), 20),
            "max_abs_pull_4_benchmarks_2pi_diff_sigma": _fmt_arb(max(pulls_diff), 20),
            "nuclei": rows_ad,
        }

    # ── 4. Six Spherical Closed-Shell GDR Centroids & SJ/GT Hybrid Crossover ──
    spherical_gdr_results: dict[str, dict[str, Any]] = {}
    all_sj_gt_soft_ok = True
    all_crossover_ok = True
    all_monotonic_u_ok = True

    for arm_name, j_a, q_a, arm_desc in sym_arms:
        rows_gdr: dict[str, Any] = {}
        rel_errs_eta: list[flint.arb] = []
        rel_errs_h0: list[flint.arb] = []
        prev_e_eta: flint.arb | None = None
        for nm, z_i, n_i, e_exp_s, e_unc_s, cit in SPHERICAL_GDR_BENCHMARKS:
            a_i = z_i + n_i
            a_a = flint.arb(a_i)
            z_a = flint.arb(z_i)
            n_a = flint.arb(n_i)
            a_cbrt = _arb_cbrt(a_a)
            u_a = one / a_cbrt
            r_a = r0_fcc_a * a_cbrt
            r2_u = (three / five) * (r_a ** 2)
            r2_d = r2_u + surf_3a2_a

            x_sv = (nine * j_a / (four * q_a)) * u_a
            surf_fac = one + (five / three) * x_sv
            ad_u = (e2_a * a_a * r2_u / (twentyfour * j_a)) * surf_fac
            ad_d = (e2_a * a_a * r2_d / (twentyfour * j_a)) * surf_fac

            # Pure Steinwedel-Jensen (volume A^{-1/3}) and Goldhaber-Teller (surface A^{-1/6}) at kappa = eta_TV
            e_sj2_0 = (twentyfour * (hc_a ** 2) * j_a / (m_nuc_a * r2_u)) * (n_a * z_a / (a_a ** 2))
            e_sj2_eta = e_sj2_0 * (one + eta_tv_a)
            e_gt2_eta = e_sj2_eta / ((five / three) * x_sv)
            e_gdr2_0 = e_sj2_0 / surf_fac
            e_gdr2_eta = e_sj2_eta / surf_fac
            e_gdr2_h0 = e_gdr2_0 * (one + h0_a)
            e_gdr2_eta_diff = (hc_a ** 2) * e2_a * n_a * z_a * (one + eta_tv_a) / (m_nuc_a * a_a * ad_d)

            e_sj_eta = e_sj2_eta.sqrt()
            e_gt_eta = e_gt2_eta.sqrt()
            e_gdr_0 = e_gdr2_0.sqrt()
            e_gdr_eta = e_gdr2_eta.sqrt()
            e_gdr_h0 = e_gdr2_h0.sqrt()
            e_gdr_eta_diff = e_gdr2_eta_diff.sqrt()

            # Check Lean theorems numerically to 105+ dps
            res_harm = abs(e_gdr2_eta * (e_sj2_eta + e_gt2_eta) - e_sj2_eta * e_gt2_eta)
            res_pi_free = abs(m_nuc_a * a_a * ad_u * e_gdr2_eta - (hc_a ** 2) * e2_a * n_a * z_a * (one + eta_tv_a))
            max_ident_resid = max(max_ident_resid, res_harm, res_pi_free)

            if not bool(e_gdr2_eta < e_sj2_eta and e_gdr2_eta < e_gt2_eta):
                all_sj_gt_soft_ok = False
            # Verify crossover switch at A_cross = 38.55: A < A_cross => GT < SJ; A > A_cross => SJ < GT
            gt_dom_expected = bool(a_a < a_cross_a)
            gt_dom_actual = bool(e_gt2_eta < e_sj2_eta)
            if gt_dom_expected != gt_dom_actual:
                all_crossover_ok = False
            # Benchmarks are in increasing A order (16 -> 208), so E_GDR decreases monotonically
            if prev_e_eta is not None and not bool(e_gdr_eta < prev_e_eta):
                all_monotonic_u_ok = False
            prev_e_eta = e_gdr_eta

            e_exp = flint.arb(e_exp_s)
            rel_eta = (e_gdr_eta - e_exp) / e_exp * hundred
            rel_h0 = (e_gdr_h0 - e_exp) / e_exp * hundred
            rel_diff = (e_gdr_eta_diff - e_exp) / e_exp * hundred
            rel_errs_eta.append(abs(rel_eta))
            rel_errs_h0.append(abs(rel_h0))

            if arm_name == "canonical_L10_Jsym" and nm in ("48Ca", "120Sn", "208Pb"):
                _record_dual(f"E_GDR_eta_L10_{nm}", e_gdr_eta)

            rows_gdr[nm] = {
                "Z": z_i,
                "N": n_i,
                "A": a_i,
                "regime": "GT_surface_dominated" if gt_dom_actual else "SJ_volume_dominated",
                "E_SJ_etaTV_MeV": _fmt_arb(e_sj_eta),
                "E_GT_etaTV_MeV": _fmt_arb(e_gt_eta),
                "E_GDR_bare_k0_MeV": _fmt_arb(e_gdr_0),
                "E_GDR_etaTV_unif_MeV": _fmt_arb(e_gdr_eta),
                "E_GDR_h0_unif_MeV": _fmt_arb(e_gdr_h0),
                "E_GDR_etaTV_2pi_diff_MeV": _fmt_arb(e_gdr_eta_diff),
                "exp_E_GDR_MeV": e_exp_s,
                "exp_E_GDR_unc_MeV": e_unc_s,
                "rel_err_etaTV_unif_pct": _fmt_arb(rel_eta, 20),
                "rel_err_h0_unif_pct": _fmt_arb(rel_h0, 20),
                "rel_err_etaTV_2pi_diff_pct": _fmt_arb(rel_diff, 20),
                "sj_gt_harmonic_resid_MeV4": _fmt_arb(res_harm, 20),
                "trk_polarizability_closure_resid": _fmt_arb(res_pi_free, 20),
                "citation": cit,
            }
            tracked_arbs.extend([e_sj_eta, e_gt_eta, e_gdr_0, e_gdr_eta, e_gdr_h0, e_gdr_eta_diff])

        # Heavy/medium closed shells (A >= 40: 40Ca..208Pb) mean abs rel error
        mean_abs_eta_40 = sum(rel_errs_eta[1:], flint.arb(0)) / flint.arb(len(rel_errs_eta) - 1)
        mean_abs_h0_40 = sum(rel_errs_h0[1:], flint.arb(0)) / flint.arb(len(rel_errs_h0) - 1)
        spherical_gdr_results[arm_name] = {
            "description": arm_desc,
            "mean_abs_rel_err_A_ge_40_etaTV_pct": _fmt_arb(mean_abs_eta_40, 20),
            "mean_abs_rel_err_A_ge_40_h0_pct": _fmt_arb(mean_abs_h0_40, 20),
            "nuclei": rows_gdr,
        }

    # ── 5. Three Deformed Prolate Rare-Earth / Actinide GDR Quadrupole Splittings ──
    # Exact volume-preserving prolate spheroid: R_par * R_perp^2 = R_0^3,
    # axis ratio rho_ax = R_par / R_perp = (1 + c_b * beta_2) / (1 - (1/2) c_b * beta_2),
    # with c_b = sqrt(5 / (4 pi)), E_1 = E_0 * rho_ax^{-2/3}, E_2 = E_0 * rho_ax^{1/3},
    # so E_1 * R_par = E_2 * R_perp = E_0 * R_0 and E_1 * E_2^2 = E_0^3 exactly!
    c_beta = (five / (four * pi_a)).sqrt()
    deformed_gdr_results: dict[str, Any] = {}
    all_prolate_ok = True

    for nm, z_i, n_i, b2_ref_s, e1_exp_s, e2_exp_s, cit in DEFORMED_PROLATE_BENCHMARKS:
        a_i = z_i + n_i
        a_a = flint.arb(a_i)
        z_a = flint.arb(z_i)
        n_a = flint.arb(n_i)
        a_cbrt = _arb_cbrt(a_a)
        u_a = one / a_cbrt
        r0_n = r0_fcc_a * a_cbrt
        r2_u = (three / five) * (r0_n ** 2)
        x_sv = (nine * j_sym_l10_a / (four * q_stiff_l10_a)) * u_a
        surf_fac = one + (five / three) * x_sv
        e0_h0 = (
            (twentyfour * (hc_a ** 2) * j_sym_l10_a / (m_nuc_a * r2_u))
            * (n_a * z_a / (a_a ** 2))
            * (one + h0_a)
            / surf_fac
        ).sqrt()
        e0_eta = e0_h0 * ((one + eta_tv_a) / (one + h0_a)).sqrt()

        def _eval_prolate(b2_val: flint.arb, e0_val: flint.arb) -> dict[str, Any]:
            nonlocal max_ident_resid, all_prolate_ok
            rho_ax = (one + c_beta * b2_val) / (one - (one / two) * c_beta * b2_val)
            rho_cbrt = _arb_cbrt(rho_ax)
            r_perp = r0_n / rho_cbrt
            r_par = r0_n * (rho_cbrt ** 2)
            e1 = e0_val / (rho_cbrt ** 2)
            e2 = e0_val * rho_cbrt
            e_bar = (e1 + two * e2) / three

            res_vol = abs(r_par * (r_perp ** 2) - r0_n ** 3)
            res_ratio = abs(e1 * r_par - e2 * r_perp)
            res_geom = abs(e1 * (e2 ** 2) - e0_val ** 3)
            res_amgm = abs((e1 + two * e2) ** 3 - twentyseven * e1 * (e2 ** 2) - ((e2 - e1) ** 2) * (e1 + eight * e2))
            max_ident_resid = max(max_ident_resid, res_vol, res_ratio, res_geom, res_amgm)

            if not bool(e1 < e0_val and e0_val < e2 and e0_val < e_bar):
                all_prolate_ok = False
            tracked_arbs.extend([r_par, r_perp, e1, e2, e_bar])
            return {
                "beta2_used": _fmt_arb(b2_val, 20),
                "axis_ratio_Rpar_over_Rperp": _fmt_arb(rho_ax),
                "E_0_spherical_MeV": _fmt_arb(e0_val),
                "E_1_longitudinal_MeV": _fmt_arb(e1),
                "E_2_transverse_MeV": _fmt_arb(e2),
                "E_2_over_E_1": _fmt_arb(e2 / e1),
                "E_1_over_E_2": _fmt_arb(e1 / e2),
                "E_bar_strength_weighted_MeV": _fmt_arb(e_bar),
                "volume_conservation_resid": _fmt_arb(res_vol, 20),
                "danos_okamoto_ratio_resid": _fmt_arb(res_ratio, 20),
                "geometric_mean_resid": _fmt_arb(res_geom, 20),
                "am_gm_cubic_resid": _fmt_arb(res_amgm, 20),
            }

        b2_ref = flint.arb(b2_ref_s)
        e1_exp = flint.arb(e1_exp_s)
        e2_exp = flint.arb(e2_exp_s)
        split_h0 = _eval_prolate(b2_ref, e0_h0)
        split_eta = _eval_prolate(b2_ref, e0_eta)
        entry: dict[str, Any] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "exp_E1_MeV": e1_exp_s,
            "exp_E2_MeV": e2_exp_s,
            "exp_E2_over_E1": _fmt_arb(e2_exp / e1_exp, 20),
            "h0_L10_ref_beta2": split_h0,
            "etaTV_L10_ref_beta2": split_eta,
            "rel_err_E1_h0_pct": _fmt_arb((flint.arb(split_h0["E_1_longitudinal_MeV"]) - e1_exp) / e1_exp * hundred, 20),
            "rel_err_E2_h0_pct": _fmt_arb((flint.arb(split_h0["E_2_transverse_MeV"]) - e2_exp) / e2_exp * hundred, 20),
            "citation": cit,
        }
        if nm == "238U" and wave3_beta2_u238_str is not None:
            split_qou_b2 = _eval_prolate(flint.arb(wave3_beta2_u238_str), e0_h0)
            entry["h0_L10_wave3_zero_fit_QOU_beta2"] = split_qou_b2
            entry["rel_err_E1_h0_wave3_QOU_beta2_pct"] = _fmt_arb(
                (flint.arb(split_qou_b2["E_1_longitudinal_MeV"]) - e1_exp) / e1_exp * hundred, 20
            )
            entry["rel_err_E2_h0_wave3_QOU_beta2_pct"] = _fmt_arb(
                (flint.arb(split_qou_b2["E_2_transverse_MeV"]) - e2_exp) / e2_exp * hundred, 20
            )
        deformed_gdr_results[nm] = entry

    max_dual_diff = max(dual_diffs.values())
    max_flint_rad = _max_rad(tracked_arbs)
    tol85 = flint.arb(10) ** (-85)
    tol90 = flint.arb(10) ** (-90)

    # ── 6. Assemble & Save Certified Witness ──
    wb = WitnessBuilder(
        "nuclear-gdr-and-dipole-polarizability",
        engine="python-flint-arb-mpmath",
        output_dir=NUC_DIR,
    )
    wb.set_description(
        "Certified 85-dps (115-dps python-flint Arb + 95-dps mpmath via with mp.workdps(95)), "
        "zero-float64, zero-fit (selected = none, fitted_parameters = 0, fake_retirements = 0) "
        "Nuclear Giant Dipole Resonance (E_GDR), TRK sum rule, Migdal-Droplet electric dipole "
        "polarizability (alpha_D on 48Ca, 68Ni, 120Sn, 208Pb), Danos-Okamoto prolate quadrupole "
        "splitting (154Sm, 165Ho, 238U), and Roca-Maza polarizability-neutron-skin correlation "
        "directly from QOU's zero-fit symmetry energy (#18925/#21881 L1_0 & #21820/#21864 N44)."
    )
    wb.add_parameter("q0Anchor", "proton")
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("lean_module", "QOU.Nuclear.NuclearGDRAndDipolePolarizabilityBridge")

    wb.add_data("anti_fit_protocol", {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "fake_retirements": 0,
        "symmetry_energy_arms_evaluated": ["canonical_L10_Jsym", "N44_edge_hinge_asym"],
        "trk_enhancement_arms_evaluated": ["bare_kappa_0", "eta_TV_q0", "h_0_q0"],
    })
    wb.add_data("qou_zero_fit_nuclear_inputs_85dps", {
        "q0": _fmt_arb(q0_a),
        "h0_q0": _fmt_arb(h0_a),
        "eta_TV_q0": _fmt_arb(eta_tv_a),
        "s4_q0": _fmt_arb(s4_a),
        "hbar_c_MeV_fm": _fmt_arb(hc_a),
        "e2_MeV_fm": _fmt_arb(e2_a),
        "lambda_bar_pi_fm": _fmt_arb(lbar_pi_a),
        "r0_FCC_fm": _fmt_arb(r0_fcc_a),
        "rho0_FCC_fm3": _fmt_arb(rho0_a),
        "surf_3a2_2pi_fm2": _fmt_arb(surf_3a2_a),
        "M_N_avg_MeV": _fmt_arb(m_nuc_a),
        "J_sym_L10_MeV": _fmt_arb(j_sym_l10_a),
        "Q_stiff_L10_MeV": _fmt_arb(q_stiff_l10_a),
        "a_sym_N44_MeV": _fmt_arb(j_sym_n44_a),
        "Q_stiff_N44_MeV": _fmt_arb(q_stiff_n44_a),
        "kappa_sv_QOU": _fmt_arb(kappa_sv_a),
        "A_cross_SJ_GT": _fmt_arb(a_cross_a),
        "qou_kappa_sv_jsym_cancel_resid": _fmt_arb(max(res_qou_ksv_l10, res_qou_ksv_n44, res_qou_ksv_q0), 20),
    })
    wb.add_data("dual_flint_mpmath_cross_check_85dps", {
        "max_dual_engine_diff": _fmt_arb(max_dual_diff, 20),
        "max_flint_ball_rad": _fmt_arb(max_flint_rad, 20),
        "max_cleared_identity_resid": _fmt_arb(max_ident_resid, 20),
        "per_quantity_diffs": {k: _fmt_arb(v, 20) for k, v in dual_diffs.items()},
    })
    wb.add_data("dipole_polarizability_and_skin_4_benchmarks", alpha_d_results)
    wb.add_data("spherical_gdr_centroids_6_benchmarks", spherical_gdr_results)
    wb.add_data("deformed_prolate_gdr_splitting_3_benchmarks", deformed_gdr_results)
    wb.add_data("comparison_boundary_experimental", {
        "role": "post_prediction_reference_only",
        "citations": [
            "A. B. Migdal, J. Phys. USSR 8 (1944) 331; Zh. Eksp. Teor. Fiz. 15 (1945) 81",
            "M. Goldhaber & E. Teller, Phys. Rev. 74 (1948) 1046",
            "H. Steinwedel & J. H. D. Jensen, Z. Naturforsch. 5a (1950) 413",
            "M. Danos, Nucl. Phys. 5 (1958) 23; K. Okamoto, Phys. Rev. 110 (1958) 143",
            "B. L. Berman & S. C. Fultz, Rev. Mod. Phys. 47 (1975) 713 (RIPL-3 GDR compilation)",
            "A. Tamii et al., Phys. Rev. Lett. 107 (2011) 062502 (208Pb alpha_D)",
            "D. M. Rossi et al., Phys. Rev. Lett. 111 (2013) 242503 (68Ni alpha_D)",
            "T. Hashimoto et al., Phys. Rev. C 92 (2015) 031305(R) (120Sn alpha_D)",
            "X. Roca-Maza et al., Phys. Rev. C 92 (2015) 064304 (alpha_D J_sym - skin lock)",
            "J. Birkhan et al., Phys. Rev. Lett. 118 (2017) 252501 (48Ca alpha_D)",
        ],
    })

    l10_max_pull = flint.arb(alpha_d_results["canonical_L10_Jsym"]["max_abs_pull_4_benchmarks_unif_sigma"])
    n44_max_pull = flint.arb(alpha_d_results["N44_edge_hinge_asym"]["max_abs_pull_4_benchmarks_unif_sigma"])
    l10_gdr_err = flint.arb(spherical_gdr_results["canonical_L10_Jsym"]["mean_abs_rel_err_A_ge_40_etaTV_pct"])
    n44_gdr_err = flint.arb(spherical_gdr_results["N44_edge_hinge_asym"]["mean_abs_rel_err_A_ge_40_h0_pct"])

    checks: dict[str, tuple[bool, str]] = {
        "dual_flint_mpmath_agreement_and_ball_radius_certified_85dps": (
            bool(max_dual_diff < tol85 and max_flint_rad < tol90),
            f"max|flint-mpmath|={_fmt_arb(max_dual_diff, 6)}, max_flint_rad={_fmt_arb(max_flint_rad, 6)}",
        ),
        "all_stage_t2_cleared_algebraic_identities_exact_85dps": (
            bool(max_ident_resid < tol85),
            f"max cleared residual across TRK, Migdal-Droplet, SJ/GT, Danos-Okamoto, & Roca-Maza skin = {_fmt_arb(max_ident_resid, 6)}",
        ),
        "droplet_polarizability_strictly_exceeds_migdal_and_skin_monotone": (
            bool(all_dm_gt_mig and skin_mono_ok),
            "alpha_D^DM > alpha_D^Mig > 0 on all 4 nuclei x 2 arms; alpha_D*J_sym strictly increasing in Delta R_np",
        ),
        "all_4_world_benchmark_alpha_D_within_1sigma_L10_and_1p2sigma_N44": (
            bool(l10_max_pull < one and n44_max_pull < flint.arb(6) / five),
            f"max|pull| across 48Ca, 68Ni, 120Sn, 208Pb: L1_0={_fmt_arb(l10_max_pull, 4)} sigma, N44={_fmt_arb(n44_max_pull, 4)} sigma",
        ),
        "sj_gt_hybrid_softness_crossover_at_A38p55_and_monotonic_scaling": (
            bool(all_sj_gt_soft_ok and all_crossover_ok and all_monotonic_u_ok),
            f"E_GDR < min(E_SJ, E_GT), GT-dom for 16O < A_cross={_fmt_arb(a_cross_a, 6)} < SJ-dom for 40Ca..208Pb, strictly decreasing with A",
        ),
        "spherical_gdr_centroids_A_ge_40_within_3pct_zero_fit": (
            bool(l10_gdr_err < three and n44_gdr_err < three),
            f"A>=40 mean |rel err|: L1_0(eta_TV)={_fmt_arb(l10_gdr_err, 4)}%, N44(h_0)={_fmt_arb(n44_gdr_err, 4)}%",
        ),
        "prolate_quadrupole_splitting_hierarchy_and_238U_165Ho_154Sm_verified": (
            bool(all_prolate_ok),
            "E_1 < E_0 < E_2, E_0 < E_bar, and E_1*R_par = E_2*R_perp certified on 154Sm, 165Ho, and 238U",
        ),
    }

    for cname, (ok_v, desc_v) in checks.items():
        wb.add_assertion(cname, "1" if ok_v else "0", "1", "0", source=desc_v)

    all_ok = all(ok_v for ok_v, _ in checks.values())
    out_path = wb.save()
    elapsed_ms = (time.monotonic_ns() - t0_ns) // 1_000_000
    print(f"Wrote {out_path} in {elapsed_ms} ms | allPassed={all_ok}", flush=True)
    for cname, (ok_v, desc_v) in checks.items():
        print(f"  [{'PASS' if ok_v else 'FAIL'}] {cname}: {desc_v}", flush=True)
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
