#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 105-dps python-flint (flint.arb) + 100-dps mpmath + exact SymPy certification of QOU.Nuclear.NuclearFissionBarriersAndSpontaneousFissionBridge (zero-fit Bohr-Wheeler fissility x = E_C/(2 E_S) from #21820 Sh_n44 vs Wave-7 FCC surface energy, exact cubic barrier-top and Swiatecki SW4 barriers, 105-dps 1D Nilsson-Strutinsky + spheroid LDM double-humped actinide curves with #21816 Tier-1 native spin-orbit C_SO^native across 8 RIPL-3 actinides 232Th..258Fm and superheavy 286Fl, 294Og, 304[120], 310[126], plus zero-fit Hill-Wheeler WKB spontaneous-fission half-lives comparing irrotational vs superfluid cranking inertia against NUBASE2020).
"""Certified 105/100/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Zero-Fit Nuclear Fission Barriers (B_f), Bohr-Wheeler Fissility (x = E_C/(2 E_S)),
Double-Humped Actinide Shell Corrections & Spontaneous Fission T_{1/2}^{SF}.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 Module, 0 Matrix, 0 Classical, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearFissionBarriersAndSpontaneousFissionBridge.lean

Companion Audit & Literature Note:
  - docs/audits/2026-12-30-nuclear-fission-barriers-and-spontaneous-fission.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 105-dps flint.arb + 100-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature, zero `findroot`
  - Pure mathematical assertions ONLY (RIPL-3 & NUBASE2020 isolated strictly at comparison boundary).
"""

from __future__ import annotations

import argparse
import json
import sys
from bisect import bisect_left, bisect_right
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_COMP = _THIS.parent.parent
_ROOT = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import nubase2020 as nubase  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _project_two_term_95dps,
)
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from target5_tv_n44_light_heavy_closure_probe import (  # noqa: E402
    _eval_closed_td_fcc_n44_95dps,
)
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from wave3_quadrupole_be2_rotational_probe import (  # noqa: E402
    _build_nilsson_blocks_arb,
    _spheroid_bs_bc_arb,
)

WORK_DPS = 100
FLINT_DPS = 105
OUT_DPS = 85

C_FM_PER_S_STR = "299792458000000000000000"

NATIVE_21816_WITNESS = _THIS.parent / "native-onsite-exclusion-n43-dirac-ws.witness.json"
TARGET5_21820_WITNESS = _THIS.parent / "target5-tv-n44-light-heavy-closure.witness.json"

# Strictly isolated experimental comparison benchmarks (NEVER fitted or used in model gates):
# RIPL-3 empirical fission barriers (Capote et al., Nucl. Data Sheets 110, 3107 (2009); Bjornholm & Lynn 1980)
# and NUBASE2020 spontaneous-fission branching ratios (Kondev et al., Chin. Phys. C 45, 030001 (2021)).
ACTINIDE_BENCHMARKS: tuple[tuple[str, int, int, str, str, str], ...] = (
    ("232Th", 90, 142, "6.20", "1.1e-11", "RIPL-3 outer/inner max (Capote et al. 2009); NUBASE2020 SF=1.1e-9%"),
    ("235U", 92, 143, "5.70", "7e-11", "RIPL-3 inner barrier (Capote et al. 2009); NUBASE2020 SF=7e-9%"),
    ("238U", 92, 146, "6.00", "5.44e-7", "RIPL-3 inner/outer max (Capote et al. 2009); NUBASE2020 SF=5.44e-5%"),
    ("239Pu", 94, 145, "6.05", "3.1e-12", "RIPL-3 inner barrier (Capote et al. 2009); NUBASE2020 SF=3.1e-10%"),
    ("240Pu", 94, 146, "5.95", "5.796e-8", "RIPL-3 inner barrier (Capote et al. 2009); NUBASE2020 SF=5.796e-6%"),
    ("244Cm", 96, 148, "5.80", "1.37e-6", "RIPL-3 inner barrier (Capote et al. 2009); NUBASE2020 SF=1.37e-4%"),
    ("252Cf", 98, 154, "5.30", "0.031028", "RIPL-3 inner barrier (Capote et al. 2009); NUBASE2020 SF=3.1028%"),
    ("258Fm", 100, 158, "4.00", "1", "Bimodal single-hump benchmark (Hulet et al. 1986; Bjornholm & Lynn); NUBASE2020 SF~100%"),
)

SUPERHEAVY_BENCHMARKS: tuple[tuple[str, int, int, str | None, str], ...] = (
    ("286Fl", 114, 172, "0.41", "Synthesized Z=114 superheavy; NUBASE2020 T1/2=0.13s, SF=41%"),
    ("294Og", 118, 176, None, "Heaviest synthesized element Z=118 (Oganessian et al. 2006); NUBASE2020 alpha-dominated T1/2=0.7ms"),
    ("304[120]", 120, 184, None, "Supercritical Z=120, N=184 candidate (x_BW > 1)"),
    ("310[126]", 126, 184, None, "Supercritical Z=126, N=184 QOU doubly magic island center (x_BW > 1)"),
)

COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "Bohr_Wheeler_1939": "Bohr & Wheeler, Phys. Rev. 56, 426 (1939): liquid-drop fissility x = E_C/(2 E_S) and cubic barrier E_B = (98/135) E_S (1 - x)^3",
    "Hill_Wheeler_1953": "Hill & Wheeler, Phys. Rev. 89, 1102 (1953): inverted-parabola WKB transmission P = 1 / (1 + exp(2 pi B_f / hbar omega_f))",
    "Strutinsky_1967": "Strutinsky, Nucl. Phys. A 95, 420 (1967); A 122, 1 (1968): macroscopic-microscopic shell correction & double-humped actinide fission barrier",
    "Bjornholm_Lynn_1980": "Bjornholm & Lynn, Rev. Mod. Phys. 52, 725 (1980): double-humped fission barriers, fission isomers & collective inertia",
    "RIPL3_Capote_2009": "Capote et al., Nucl. Data Sheets 110, 3107 (2009): RIPL-3 empirical actinide fission barrier benchmarks (232Th..252Cf)",
    "NUBASE2020": "Kondev et al., Chin. Phys. C 45, 030001 (2021): experimental spontaneous-fission half-lives & branching ratios",
}


def _arb(x: Any) -> flint.arb:
    if isinstance(x, flint.arb):
        return x
    if isinstance(x, int):
        return flint.arb(x)
    if isinstance(x, str):
        return flint.arb(x)
    with mp.workdps(FLINT_DPS + 10):
        return flint.arb(mp.nstr(x, FLINT_DPS + 5))


def _arb_to_mp(x: flint.arb) -> mp.mpf:
    with mp.workdps(WORK_DPS + 10):
        return mp.mpf(x.mid().str(WORK_DPS + 5, radius=False))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _key_mp(x: flint.arb) -> mp.mpf:
    with mp.workdps(32):
        return mp.mpf(x.mid().str(28, radius=False))


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _median_mp(xs: list[mp.mpf]) -> mp.mpf:
    s = sorted(xs)
    n = len(s)
    if n == 0:
        return mp.mpf(0)
    m = n // 2
    if n % 2 == 1:
        return s[m]
    return (s[m - 1] + s[m]) / mp.mpf(2)


def _mean_mp(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy symbolic verification of all Stage-T2 Bohr-Wheeler, critical-fissility,
    Swiatecki SW4, and Hill-Wheeler identities in the Lean module."""
    E_S, x, a2 = sp.symbols("E_S x a2")
    defects: dict[str, int] = {}

    de105 = E_S * (42 * (1 - x) * a2 ** 2 - 4 * (1 + 2 * x) * a2 ** 3)
    dde105 = sp.diff(de105, a2)
    a_top = 7 * (1 - x) / (1 + 2 * x)

    defects["bw_critical_point_deriv_defect"] = 0 if sp.simplify(dde105.subs(a2, a_top)) == 0 else 1

    eb_exact = sp.simplify(de105.subs(a2, a_top) / 105)
    eb_target = sp.Rational(98, 15) * E_S * (1 - x) ** 3 / (1 + 2 * x) ** 2
    defects["bw_exact_cubic_barrier_top_defect"] = 0 if sp.simplify(eb_exact - eb_target) == 0 else 1

    eb_bw = sp.Rational(98, 135) * E_S * (1 - x) ** 3
    eb_sw4 = E_S * (sp.Rational(24990, 34425) * (1 - x) ** 3 - sp.Rational(11368, 34425) * (1 - x) ** 4)
    diff_exact_bw = sp.simplify(135 * (1 + 2 * x) ** 2 * (eb_exact - eb_bw) - 392 * E_S * (1 - x) ** 4 * (2 + x))
    diff_bw_sw4 = sp.simplify(34425 * (eb_bw - eb_sw4) - 11368 * E_S * (1 - x) ** 4)
    defects["bw_exact_minus_threshold_defect"] = 0 if diff_exact_bw == 0 else 1
    defects["bw_threshold_minus_sw4_defect"] = 0 if diff_bw_sw4 == 0 else 1

    # Criticality at x = 1
    defects["bw_criticality_vanishing_defect"] = (
        0 if (eb_exact.subs(x, 1) == 0 and eb_bw.subs(x, 1) == 0 and eb_sw4.subs(x, 1) == 0) else 1
    )

    return {
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
        "symbolic_identities_verified": len(defects),
    }


def _ldm_barriers_arb(e_s: flint.arb, x_bw: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Certified 105-dps `(B_BW3, B_SW4, B_cubic_exact)` liquid-drop barriers (`0` for `x >= 1`)."""
    zero = flint.arb(0)
    one = flint.arb(1)
    if x_bw >= one:
        return zero, zero, zero
    omx = one - x_bw
    omx2 = omx * omx
    omx3 = omx2 * omx
    omx4 = omx3 * omx
    b_bw3 = (flint.arb(98) / flint.arb(135)) * e_s * omx3
    b_sw4 = e_s * (
        (flint.arb(24990) / flint.arb(34425)) * omx3
        - (flint.arb(11368) / flint.arb(34425)) * omx4
    )
    denom = one + flint.arb(2) * x_bw
    b_exact = (flint.arb(98) / flint.arb(15)) * e_s * omx3 / (denom * denom)
    return b_bw3, b_sw4, b_exact


def _build_certified_strutinsky_grid_arb(
    c_so: flint.arb,
    d_orb: flint.arb,
    k_vals: list[int],
    needed_m: list[int],
    max_n_osc: int = 10,
) -> tuple[dict[tuple[int, int], flint.arb], dict[int, tuple[flint.arb, flint.arb]], flint.arb, flint.arb]:
    """Certify Hermite-4 Strutinsky deformed shell energy `dE_sh(m, eps2)` (in hbar*omega units,
    negative = extra binding) and exact spheroid `(B_S, B_C)` at full 105-dps `flint.arb` across
    `k_vals` for all `needed_m`, using quadratic Newton polishing + exact variational identity
    `et_exact = et_f - lam * dn` (`O(dn^2) < 1e-90 << 1e-85`)."""
    flint.ctx.dps = FLINT_DPS
    blocks = _build_nilsson_blocks_arb(c_so, d_orb, max_n_osc=max_n_osc)
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    five_a = flint.arb(5)
    six_a = flint.arb(6)
    half_a = one_a / two_a
    gamma = six_a / five_a
    inv_gamma = one_a / gamma
    inv_sqpi = one_a / flint.arb.pi().sqrt()
    c_7_8 = flint.arb(7) / flint.arb(8)
    c_1_4 = one_a / flint.arb(4)
    c_15_8 = flint.arb(15) / flint.arb(8)
    c_5_2 = five_a / two_a
    c_3_16 = three_a / flint.arb(16)
    c_3_4 = three_a / flint.arb(4)
    deg_tol = flint.arb("1e-95")
    need_d = (max(needed_m) + 2) // 2

    cert: dict[tuple[int, int], flint.arb] = {}
    bs_bc_map: dict[int, tuple[flint.arb, flint.arb]] = {}
    max_eig_rad = zero_a
    max_dn = zero_a
    warm_lam: dict[int, flint.arb] = {}

    for k_s in k_vals:
        flint.ctx.dps = FLINT_DPS
        eps2 = flint.arb(k_s) / flint.arb(100)
        res_sb = _spheroid_bs_bc_arb(eps2)
        bs_bc_map[k_s] = (res_sb[0].mid(), res_sb[1].mid())

        vol_fac = ((one_a + eps2 / three_a) ** 2) * (one_a - two_a * eps2 / three_a)
        om_fac = one_a / vol_fac.root(3)
        eo3 = eps2 / three_a
        eigs: list[flint.arb] = []
        for h_m, q_m in blocks:
            if h_m.nrows() == 1:
                eigs.append((om_fac * (h_m[0, 0] - eo3 * q_m[0, 0])).mid())
            else:
                for ev_c in (om_fac * (h_m - eo3 * q_m)).eig():
                    er = ev_c.real
                    r_a = er.rad()
                    if r_a > max_eig_rad:
                        max_eig_rad = r_a
                    eigs.append(er.mid())
        eigs.sort(key=_key_mp)
        cum_e: list[flint.arb] = [zero_a]
        acc = zero_a
        for ev in eigs[:need_d]:
            acc = (acc + ev).mid()
            cum_e.append(acc)
            acc = (acc + ev).mid()
            cum_e.append(acc)

        # Group degenerate Kramers doublets for fast 105-dps evaluation
        grp_ev: list[flint.arb] = []
        grp_w: list[flint.arb] = []
        grp_pref_n: list[flint.arb] = [zero_a]
        grp_pref_e: list[flint.arb] = [zero_a]
        for ev in eigs:
            if grp_ev and abs(ev - grp_ev[-1]) < deg_tol:
                grp_w[-1] = grp_w[-1] + two_a
                grp_pref_n[-1] = grp_pref_n[-1] + two_a
                grp_pref_e[-1] = (grp_pref_e[-1] + two_a * ev).mid()
            else:
                grp_ev.append(ev)
                grp_w.append(two_a)
                grp_pref_n.append(grp_pref_n[-1] + two_a)
                grp_pref_e.append((grp_pref_e[-1] + two_a * ev).mid())
        grp_keys = [_key_mp(ev) for ev in grp_ev]

        def _eval_ng(lam: flint.arb, sp_val: mp.mpf, dps_c: int) -> tuple[flint.arb, flint.arb]:
            flint.ctx.dps = dps_c
            lk = _key_mp(lam)
            ilo = bisect_left(grp_keys, lk - sp_val)
            ihi = bisect_right(grp_keys, lk + sp_val)
            nt = grp_pref_n[ilo]
            gt = zero_a
            for idx in range(ilo, ihi):
                u = (lam - grp_ev[idx]) * inv_gamma
                u2 = u * u
                eu2 = (-u2).exp() * inv_sqpi
                ni = half_a * (one_a + u.erf()) + eu2 * u * (c_7_8 - c_1_4 * u2)
                gi = (eu2 * inv_gamma) * (c_15_8 - c_5_2 * u2 + half_a * u2 * u2)
                w_i = grp_w[idx]
                nt += w_i * ni
                gt += w_i * gi
            return nt, gt

        def _eval_ne_105(lam: flint.arb) -> tuple[flint.arb, flint.arb]:
            flint.ctx.dps = FLINT_DPS
            lk = _key_mp(lam)
            sp_val = mp.mpf("19.0")
            ilo = bisect_left(grp_keys, lk - sp_val)
            ihi = bisect_right(grp_keys, lk + sp_val)
            nt = grp_pref_n[ilo]
            et = grp_pref_e[ilo]
            for idx in range(ilo, ihi):
                ev = grp_ev[idx]
                u = (lam - ev) * inv_gamma
                u2 = u * u
                eu2 = (-u2).exp() * inv_sqpi
                ni = half_a * (one_a + u.erf()) + eu2 * u * (c_7_8 - c_1_4 * u2)
                ei = ev * ni + gamma * eu2 * (-c_3_16 + c_3_4 * u2 - c_1_4 * u2 * u2)
                w_i = grp_w[idx]
                nt += w_i * ni
                et += w_i * ei
            return nt, et

        gt_min = flint.arb("0.1")
        step_cap = flint.arb("0.4")
        for m_val in needed_m:
            m_a = flint.arb(m_val)
            lam = warm_lam.get(m_val, eigs[m_val // 2])
            # Coarse 16-dps bracket/Newton
            for _ in range(5):
                nt, gt = _eval_ng(lam, mp.mpf("6.5"), 16)
                diff_n = nt - m_a
                if abs(diff_n) < flint.arb("1e-5"):
                    break
                if gt > gt_min:
                    step = diff_n / gt
                    if step > step_cap:
                        step = step_cap
                    elif step < -step_cap:
                        step = -step_cap
                else:
                    step = step_cap if diff_n > zero_a else -step_cap
                lam = (lam - step).mid()
            # Quadratic Newton polish 24 -> 42 -> 64 dps
            for dps_c, sp_s in ((24, "9.0"), (42, "12.5"), (64, "16.0")):
                nt, gt = _eval_ng(lam, mp.mpf(sp_s), dps_c)
                if gt > zero_a:
                    lam = (lam - (nt - m_a) / gt).mid()
            nt_f, et_f = _eval_ne_105(lam)
            dn = nt_f - m_a
            if abs(dn) > flint.arb("1e-48"):
                nt, gt = _eval_ng(lam, mp.mpf("16.0"), 64)
                if gt > zero_a:
                    lam = (lam - (nt - m_a) / gt).mid()
                nt_f, et_f = _eval_ne_105(lam)
                dn = nt_f - m_a
            if abs(dn) > max_dn:
                max_dn = abs(dn)
            et_exact = et_f - lam * dn
            cert[(m_val, k_s)] = (cum_e[m_val] - et_exact).mid()
            warm_lam[m_val] = lam

    flint.ctx.dps = FLINT_DPS
    return cert, bs_bc_map, max_eig_rad, max_dn


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certified 105/100/85-dps dual FLINT+mpmath + SymPy probe for nuclear fission barriers & SF half-lives."
    )
    parser.add_argument("--dry-run", action="store_true", help="Compute and verify without writing witness file.")
    args = parser.parse_args()

    sym = run_exact_sympy_certification()

    # ── 1. Zero-Fit QOU Macroscopic Surface (#21820 Sh_n44 & Wave-7 Sh_tot), Coulomb & Spin-Orbit Inputs ──
    with mp.workdps(WORK_DPS):
        one_m, two_m, three_m, four_m, five_m, six_m, eight_m, nine_m = (
            mp.mpf(n) for n in (1, 2, 3, 4, 5, 6, 8, 9)
        )
        half_m = one_m / two_m

        q0_mp = q_at(WORK_DPS)
        qi0_mp = one_m / q0_mp
        h0_mp = q0_mp - qi0_mp
        q_half_inv_mp = one_m / mp.sqrt(q0_mp)
        z_m_mp = (q0_mp ** 3) / (q0_mp ** 2 + one_m)

        def _qint(n_k: int) -> mp.mpf:
            return (q0_mp ** n_k - q0_mp ** (-n_k)) / h0_mp

        n2_m, n3_m, n4_m = _qint(2), _qint(3), _qint(4)
        rho_q_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_mp - z_m_mp) / n2_m
        mu_plus_m = (z_m_mp + qi0_mp) / n2_m
        f_n21_m = (q0_mp ** 2) * (q0_mp ** 2 - one_m) / (q0_mp ** 4 + one_m)
        m_e_mp = mp.mpf(str(M_E_MEV))
        u_n21_m = m_e_mp / f_n21_m
        f1_m = -li_2_q(-one_m, q0_mp)
        b_pn_m = u_n21_m * (f1_m + li_2_q(-mu_minus_m, q0_mp))
        b_like_m = u_n21_m * (f1_m + li_2_q(-mu_plus_m, q0_mp))
        w_face_m = b_pn_m * rho_q_m
        w_tet_m = b_pn_m * (rho_q_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_q_m ** 4)

        e2_mp = alpha_em_hbar_c_mev_fm()
        lbar_pi_mp = mp.mpf(str(LAMBDA_BAR_PI_FM))
        m_pi_mp = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        hbar_c_mp = m_pi_mp * lbar_pi_mp
        d_nn_mp = (three_m / two_m) * lbar_pi_mp
        coul_unit_mp = e2_mp / d_nn_mp
        r0_fcc_mp = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_nn_mp
        a_c_cont_mp = (three_m / five_m) * e2_mp / r0_fcc_mp
        c_fm_s_mp = mp.mpf(C_FM_PER_S_STR)
        hbar_mev_s_mp = hbar_c_mp / c_fm_s_mp

        m_p_mp, m_n_mp = proton_neutron_mass_mev()

    with mp.workdps(WORK_DPS):
        m_avg_mp = half_m * (m_p_mp + m_n_mp)
        rho0_fcc_mp = mp.sqrt(two_m) / (d_nn_mp ** 3)
        kf_mev_mp = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fcc_mp) * hbar_c_mp
        a_kin_k1_mp = (one_m / three_m) * ((kf_mev_mp ** 2) / (two_m * m_p_mp))
        kappa_weyl_mp = ((nine_m * mp.pi / eight_m) ** (two_m / three_m)) / three_m
        hw_bm_mp = (five_m / four_m) * ((hbar_c_mp ** 2) / (m_p_mp * (r0_fcc_mp ** 2))) * mp.cbrt(three_m / two_m)
        d_thomas_mp = (q0_mp - one_m) / (four_m * (q0_mp ** 2))

        # Exact closed-Td FCC heavy-shell projections (zero empirical inputs):
        # BOTH #21820 Sh_n44 edge-shared hinges AND Wave-7 unshared Sh_tot!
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
        for kc in range(12):
            edge_share_mp[kc] = z_m_mp * (q_half_inv_mp ** kc)
        cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
        inv_r_cache: dict[int, mp.mpf] = {}
        td_vals = {
            ac: _eval_closed_td_fcc_n44_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit_mp)
            for ac in heavy_td
        }
        us_td = [mp.mpf(ac) ** (-one_m / three_m) for ac in heavy_td]
        u2s_td = [u * u for u in us_td]
        chan_names = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "Sh_n44", "So_tot")
        proj_ch = {
            cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td])
            for ic, cn in enumerate(chan_names)
        }
        ys_coul = [
            td_vals[ac][7] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac))
            for ac in heavy_td
        ]
        coul_c0_mp, coul_c2_mp = _project_two_term_95dps(u2s_td, ys_coul)

        # Surface energy & Casimir-Y + Weyl surface-asymmetry kappa_s for #21820 Sh_n44 AND Wave-7 Sh_tot
        a_s0_n44_mp = (
            proj_ch["Se_tot"][1] * b_like_m
            + proj_ch["Se_inter"][1] * (b_pn_m - b_like_m)
            + proj_ch["Sf_tot"][1] * w_face_m
            + proj_ch["St_tot"][1] * w_tet_m
            + proj_ch["Sh_n44"][1] * w_hinge_m
            + proj_ch["So_tot"][1] * (two_m / three_m) * w_oct_m
        )
        a_s_iso_n44_mp = (
            proj_ch["Se_inter"][1] * (b_pn_m - b_like_m)
            + proj_ch["Sf_tot"][1] * w_face_m
            + two_m * proj_ch["St_tot"][1] * w_tet_m
            + four_m * proj_ch["Sh_n44"][1] * w_hinge_m
            + proj_ch["So_tot"][1] * (two_m / three_m) * w_oct_m
            + a_kin_k1_mp * kappa_weyl_mp
        )
        kappa_s_n44_mp = a_s_iso_n44_mp / a_s0_n44_mp
        z2_a_crit_n44_mp = (two_m * a_s0_n44_mp) / a_c_cont_mp

        a_s0_old_mp = (
            proj_ch["Se_tot"][1] * b_like_m
            + proj_ch["Se_inter"][1] * (b_pn_m - b_like_m)
            + proj_ch["Sf_tot"][1] * w_face_m
            + proj_ch["St_tot"][1] * w_tet_m
            + proj_ch["Sh_tot"][1] * w_hinge_m
            + proj_ch["So_tot"][1] * (two_m / three_m) * w_oct_m
        )
        a_s_iso_old_mp = (
            proj_ch["Se_inter"][1] * (b_pn_m - b_like_m)
            + proj_ch["Sf_tot"][1] * w_face_m
            + two_m * proj_ch["St_tot"][1] * w_tet_m
            + four_m * proj_ch["Sh_tot"][1] * w_hinge_m
            + proj_ch["So_tot"][1] * (two_m / three_m) * w_oct_m
            + a_kin_k1_mp * kappa_weyl_mp
        )
        kappa_s_old_mp = a_s_iso_old_mp / a_s0_old_mp
        z2_a_crit_old_mp = (two_m * a_s0_old_mp) / a_c_cont_mp

        # Read #21816 Tier-1 native on-site exclusion spin-orbit (ZERO Walecka fields!) & #21820 N44 RMF C_SO
        n16_w = json.loads(NATIVE_21816_WITNESS.read_text(encoding="utf-8"))
        c_so_native_mp = mp.mpf(n16_w["data"]["native_hvh_nilsson_arms"]["native_U_bar_B_sat_L10"]["C_SO_native"])
        t5_w = json.loads(TARGET5_21820_WITNESS.read_text(encoding="utf-8"))
        c_so_n44_rmf_mp = mp.mpf(t5_w["data"]["derived_constants_85dps"]["C_SO_RMF_n44"])

    # ── 2. Certified 105-dps 1D Deformed Nilsson-Strutinsky Curves (eps2 = 0.00..0.72, step 0.04) ──
    all_targets = [(lbl, z, n) for lbl, z, n, _, _, _ in ACTINIDE_BENCHMARKS] + [
        (lbl, z, n) for lbl, z, n, _, _ in SUPERHEAVY_BENCHMARKS
    ]
    needed_m = sorted({z for _, z, _ in all_targets} | {n for _, _, n in all_targets})
    k_grid = list(range(0, 76, 4))  # 19 deformation points eps2 = 0.00..0.72

    flint.ctx.dps = FLINT_DPS
    d_thomas_a = _arb(d_thomas_mp)
    c_so_nat_a = _arb(c_so_native_mp)
    c_so_n44_a = _arb(c_so_n44_rmf_mp)

    dE_nat_arb, bs_bc_arb, eig_rad_nat, dn_nat = _build_certified_strutinsky_grid_arb(
        c_so_nat_a, d_thomas_a, k_grid, needed_m, max_n_osc=10
    )
    dE_n44_arb, _, eig_rad_n44, dn_n44 = _build_certified_strutinsky_grid_arb(
        c_so_n44_a, d_thomas_a, k_grid, needed_m, max_n_osc=10
    )

    # ── 3. Evaluate All 8 Actinides & 4 Superheavy Nuclei (Dual-Engine Cross-Checked!) ──
    one_a, two_a, three_a, four_a, five_a = (flint.arb(n) for n in (1, 2, 3, 4, 5))
    a_s0_n44_a = _arb(a_s0_n44_mp)
    ks_n44_a = _arb(kappa_s_n44_mp)
    a_s0_old_a = _arb(a_s0_old_mp)
    ks_old_a = _arb(kappa_s_old_mp)
    coul_c0_a = _arb(coul_c0_mp)
    coul_c2_a = _arb(coul_c2_mp)
    a_c_cont_a = _arb(a_c_cont_mp)
    hw_bm_a = _arb(hw_bm_mp)
    w_tet_a = _arb(w_tet_mp := w_tet_m)
    m_avg_a = _arb(m_avg_mp)
    r0_fcc_a = _arb(r0_fcc_mp)
    hbar_c_a = _arb(hbar_c_mp)
    hbar_mev_s_a = _arb(hbar_mev_s_mp)
    pi_a = flint.arb.pi()
    ln10_a = flint.arb(10).log()
    ln2_a = two_a.log()

    max_dual_diff = mp.mpf(0)
    max_bw_id_resid = flint.arb(0)
    max_sw4_id_resid = flint.arb(0)

    def _hw_log10_t_arb(bf_v: flint.arb, hwf_v: flint.arb) -> flint.arb:
        if bf_v <= flint.arb(0):
            return (two_a * pi_a * hbar_mev_s_a * ln2_a / hwf_v).log() / ln10_a
        t0 = two_a * pi_a * hbar_mev_s_a * ln2_a / hwf_v
        return t0.log() / ln10_a + (two_a * pi_a * bf_v / hwf_v) / ln10_a

    def _eval_nucleus(
        lbl: str,
        z_i: int,
        n_i: int,
        ripl_bf_s: str | None,
        br_sf_s: str | None,
        ref_s: str,
    ) -> dict[str, Any]:
        nonlocal max_dual_diff, max_bw_id_resid, max_sw4_id_resid
        flint.ctx.dps = FLINT_DPS
        a_i = z_i + n_i
        z_a, n_a, a_a = flint.arb(z_i), flint.arb(n_i), flint.arb(a_i)
        u_a = one_a / a_a.root(3)
        a23_a = a_a * u_a
        iso_a = (n_a - z_a) / a_a
        iso2_a = iso_a * iso_a

        # Surface energies (#21820 Sh_n44 & Wave-7 Sh_tot) and FCC Coulomb energy
        es_n44_a = a_s0_n44_a * (one_a - ks_n44_a * iso2_a) * a23_a
        es_old_a = a_s0_old_a * (one_a - ks_old_a * iso2_a) * a23_a
        ec_fcc_a = (coul_c0_a - coul_c2_a * (u_a * u_a)) * (z_a * (z_a - one_a)) * u_a
        ec_cont_a = a_c_cont_a * (z_a * z_a) * u_a

        x_n44_a = ec_fcc_a / (two_a * es_n44_a)
        x_old_a = ec_fcc_a / (two_a * es_old_a)
        x_cont_n44_a = ec_cont_a / (two_a * es_n44_a)

        bw3_n44, sw4_n44, cub_n44 = _ldm_barriers_arb(es_n44_a, x_n44_a)
        bw3_old, sw4_old, cub_old = _ldm_barriers_arb(es_old_a, x_old_a)

        # Independent 100-dps mpmath cross-check on fissility x_n44 & exact barrier identities
        with mp.workdps(WORK_DPS):
            a_m = mp.mpf(a_i)
            u_m = a_m ** (-one_m / three_m)
            iso_m = mp.mpf(n_i - z_i) / a_m
            es_n44_m = a_s0_n44_mp * (one_m - kappa_s_n44_mp * iso_m ** 2) * (a_m * u_m)
            ec_fcc_m = (coul_c0_mp - coul_c2_mp * u_m ** 2) * mp.mpf(z_i * (z_i - 1)) * u_m
            x_n44_m = ec_fcc_m / (two_m * es_n44_m)
            d_x = abs(_arb_to_mp(x_n44_a) - x_n44_m)
            if d_x > max_dual_diff:
                max_dual_diff = d_x

        if x_n44_a < one_a:
            omx = one_a - x_n44_a
            omx4 = (omx * omx) * (omx * omx)
            r_bw = abs(
                flint.arb(135) * ((one_a + two_a * x_n44_a) ** 2) * (cub_n44 - bw3_n44)
                - flint.arb(392) * es_n44_a * omx4 * (two_a + x_n44_a)
            )
            r_sw = abs(flint.arb(34425) * (bw3_n44 - sw4_n44) - flint.arb(11368) * es_n44_a * omx4)
            if r_bw > max_bw_id_resid:
                max_bw_id_resid = r_bw
            if r_sw > max_sw4_id_resid:
                max_sw4_id_resid = r_sw

        hw_a = hw_bm_a * u_a

        # Scan 1D Strutinsky-LDM curve V(eps2) for BOTH #21816 native C_SO and #21820 N44 RMF C_SO
        def _scan_curve(
            dE_tab: dict[tuple[int, int], flint.arb], es_use: flint.arb
        ) -> dict[str, Any]:
            vs: list[tuple[int, flint.arb, flint.arb]] = []
            for ks in k_grid:
                bs, bc = bs_bc_arb[ks]
                esh = (dE_tab[(z_i, ks)] + dE_tab[(n_i, ks)]) * hw_a
                v_tot = (bs - one_a) * es_use + (bc - one_a) * ec_fcc_a + esh
                vs.append((ks, v_tot, esh))
            # Ground-state minimum over eps2 <= 0.28 (first 8 grid points)
            gs_idx = min(range(8), key=lambda idx: _key_mp(vs[idx][1]))
            gs_k, v_gs, esh_gs = vs[gs_idx]

            # Local barrier humps & second minimum (fission isomer) beyond ground state
            humps: list[tuple[int, flint.arb]] = []
            isomers: list[tuple[int, flint.arb]] = []
            for idx in range(gs_idx + 1, len(vs) - 1):
                vk = _key_mp(vs[idx][1])
                vprev = _key_mp(vs[idx - 1][1])
                vnext = _key_mp(vs[idx + 1][1])
                if vk >= vprev and vk >= vnext:
                    humps.append((vs[idx][0], vs[idx][1] - v_gs))
                if idx >= gs_idx + 2 and vk <= vprev and vk <= vnext:
                    isomers.append((vs[idx][0], vs[idx][1] - v_gs))

            # Select inner barrier A (first hump in eps2 <= 0.48) and outer hump B if present
            b_inner = humps[0][1] if humps else flint.arb(0)
            k_inner = humps[0][0] if humps else gs_k
            # Pick tallest barrier hump in inner/actinide window (eps2 <= 0.56) as primary curve barrier
            act_humps = [h for h in humps if h[0] <= 56]
            if act_humps:
                best_h = max(act_humps, key=lambda h: _key_mp(h[1]))
                k_top, b_curve = best_h
            else:
                k_top, b_curve = k_inner, b_inner

            # Identify genuine superdeformed fission isomer between two humps (E_gs < E_II < min(E_A, E_B))
            has_double_hump = False
            iso_k, iso_e, b_outer_k, b_outer = 0, flint.arb(0), 0, flint.arb(0)
            if len(humps) >= 2:
                for hi in range(len(humps) - 1):
                    ka, ba = humps[hi]
                    kb, bb = humps[hi + 1]
                    between = [m_i for m_i in isomers if ka < m_i[0] < kb]
                    if between:
                        best_iso = min(between, key=lambda m_i: _key_mp(m_i[1]))
                        if _key_mp(best_iso[1]) > mp.mpf(0) and _key_mp(best_iso[1]) < min(_key_mp(ba), _key_mp(bb)):
                            has_double_hump = True
                            iso_k, iso_e = best_iso
                            b_outer_k, b_outer = kb, bb
                            break

            return {
                "eps2_gs": f"{gs_k / 100:.2f}",
                "dE_sh_gs_MeV": esh_gs,
                "eps2_barrier_top": f"{k_top / 100:.2f}",
                "B_f_curve_MeV": b_curve,
                "eps2_inner_hump": f"{k_inner / 100:.2f}",
                "B_inner_hump_MeV": b_inner,
                "has_double_hump_isomer": has_double_hump,
                "eps2_isomer_II": f"{iso_k / 100:.2f}" if has_double_hump else "none",
                "E_isomer_II_MeV": iso_e,
                "eps2_outer_hump": f"{b_outer_k / 100:.2f}" if has_double_hump else "none",
                "B_outer_hump_MeV": b_outer,
            }

        c_nat = _scan_curve(dE_nat_arb, es_n44_a)
        c_n44 = _scan_curve(dE_n44_arb, es_n44_a)
        c_old = _scan_curve(dE_nat_arb, es_old_a)

        # Macroscopic-topological arms: B_LDM(x) - dE_sh(eps2_gs) (strictly positive when dE_sh_gs < 0!)
        bf_sw4_nat = sw4_n44 - c_nat["dE_sh_gs_MeV"]
        bf_bw3_nat = bw3_n44 - c_nat["dE_sh_gs_MeV"]
        bf_sw4_old = sw4_old - c_old["dE_sh_gs_MeV"]
        bf_sw4_n44rmf = sw4_n44 - c_n44["dE_sh_gs_MeV"]

        # ── 4. Zero-Fit Hill-Wheeler WKB Spontaneous-Fission Half-Lives (Tier-2 Collective Inertia) ──
        # Odd-A Kramers specialization hindrance: Delta_Kram = (3/2) w_tet / sqrt(A)
        delta_kram_a = (three_a / two_a) * w_tet_a / a_a.sqrt()
        is_odd_a = (z_i % 2 == 1) or (n_i % 2 == 1)
        spec_a = delta_kram_a if is_odd_a else flint.arb(0)

        # Irrotational hydrodynamic quadrupole inertia B_irrot = (3 / (8 pi)) A m_N R^2 / (hbar c)^2
        r_nuc_a = r0_fcc_a * a_a.root(3)
        b_irrot_a = (three_a / (flint.arb(8) * pi_a)) * a_a * m_avg_a * (r_nuc_a * r_nuc_a) / (hbar_c_a * hbar_c_a)
        # Curvature stiffness K_f = (4/5) E_S |1 - x| (liquid-drop) vs shell barrier half-width a_sh = 1/5
        k_ldm_a = (four_a / five_a) * es_n44_a * abs(one_a - x_n44_a)
        bf_base_a = bf_sw4_nat if _key_mp(bf_sw4_nat) > mp.mpf("0.1") else c_nat["B_f_curve_MeV"]
        bf_pos_a = bf_base_a if bf_base_a > flint.arb("0.1") else flint.arb("0.1")
        k_sh_a = two_a * bf_pos_a * flint.arb(25)  # = 2 B_f / (1/5)^2
        k_eff_a = k_ldm_a if _key_mp(k_ldm_a) >= _key_mp(k_sh_a) else k_sh_a
        hw_irrot_a = (k_eff_a / b_irrot_a).sqrt()

        # Superfluid cranking inertia enhancement B_crank / B_irrot = hbar*omega_0 / (2 Delta_Kramers)
        crank_ratio_a = hw_a / (two_a * delta_kram_a)
        hw_crank_a = hw_irrot_a / crank_ratio_a.sqrt()

        bf_sf_eff_a = bf_base_a + spec_a
        logt_sf_irrot_single = _hw_log10_t_arb(bf_sf_eff_a, hw_irrot_a)
        logt_sf_crank_single = _hw_log10_t_arb(bf_sf_eff_a, hw_crank_a)

        # Double-humped additive WKB action (S_A + S_B) for sub-Fm actinides (Z <= 98):
        # Inner barrier B_A (curv hw_crank) + outer macroscopic-shell barrier B_B = B_SW4 (curv hw_outer from LDM)
        # At Z >= 100 (258Fm, 286Fl, 294Og), outer hump collapses below ground state (single-hump bimodal regime!)
        if z_i <= 98 and sw4_n44 > flint.arb(0):
            hw_outer_a = (k_ldm_a / (b_irrot_a * crank_ratio_a)).sqrt()
            logt_sf_crank_double = (
                logt_sf_crank_single
                + (two_a * pi_a * (sw4_n44 + spec_a) / hw_outer_a) / ln10_a
            )
        else:
            hw_outer_a = hw_crank_a
            logt_sf_crank_double = logt_sf_crank_single

        row: dict[str, Any] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "reference": ref_s,
            "x_BW_n44_fcc": _fmt_arb(x_n44_a, OUT_DPS),
            "x_BW_old_fcc": _fmt_arb(x_old_a, OUT_DPS),
            "x_BW_n44_cont": _fmt_arb(x_cont_n44_a, 30),
            "supercritical_n44_x_ge_1": bool(x_n44_a >= one_a),
            "B_LDM_BW3_n44_MeV": _fmt_arb(bw3_n44, 30),
            "B_LDM_SW4_n44_MeV": _fmt_arb(sw4_n44, 30),
            "B_LDM_cubic_exact_n44_MeV": _fmt_arb(cub_n44, 30),
            "B_LDM_SW4_old_MeV": _fmt_arb(sw4_old, 30),
            "eps2_gs_native21816": c_nat["eps2_gs"],
            "dE_sh_gs_native21816_MeV": _fmt_arb(c_nat["dE_sh_gs_MeV"], 30),
            "arm_F1_1D_curve_n44_native21816_MeV": _fmt_arb(c_nat["B_f_curve_MeV"], OUT_DPS),
            "arm_F1_eps2_barrier_top": c_nat["eps2_barrier_top"],
            "arm_F1_double_hump_isomer": c_nat["has_double_hump_isomer"],
            "arm_F1_eps2_isomer_II": c_nat["eps2_isomer_II"],
            "arm_F1_E_isomer_II_MeV": _fmt_arb(c_nat["E_isomer_II_MeV"], 20),
            "arm_F1_eps2_outer_hump": c_nat["eps2_outer_hump"],
            "arm_F1_B_outer_hump_MeV": _fmt_arb(c_nat["B_outer_hump_MeV"], 20),
            "arm_F2_SW4_plus_shell_n44_native21816_MeV": _fmt_arb(bf_sw4_nat, OUT_DPS),
            "arm_F3_BW3_plus_shell_n44_native21816_MeV": _fmt_arb(bf_bw3_nat, 30),
            "arm_F4_SW4_plus_shell_old_native21816_MeV": _fmt_arb(bf_sw4_old, 30),
            "arm_F5_SW4_plus_shell_n44_rmf_MeV": _fmt_arb(bf_sw4_n44rmf, 30),
            "delta_kramers_MeV": _fmt_arb(delta_kram_a, 20),
            "crank_over_irrot_inertia_ratio": _fmt_arb(crank_ratio_a, 20),
            "hw_irrot_MeV": _fmt_arb(hw_irrot_a, 20),
            "hw_crank_MeV": _fmt_arb(hw_crank_a, 20),
            "log10_T_SF_armSF1_irrot_single_s": _fmt_arb(logt_sf_irrot_single, 20),
            "log10_T_SF_armSF2_crank_single_s": _fmt_arb(logt_sf_crank_single, 20),
            "log10_T_SF_armSF2_crank_double_s": _fmt_arb(logt_sf_crank_double, 20),
        }

        if ripl_bf_s is not None:
            ripl_a = flint.arb(ripl_bf_s)
            row["exp_RIPL3_B_f_MeV"] = ripl_bf_s
            row["err_armF1_1D_curve_MeV"] = _fmt_arb(c_nat["B_f_curve_MeV"] - ripl_a, 15)
            row["err_armF2_SW4_shell_n44_MeV"] = _fmt_arb(bf_sw4_nat - ripl_a, 15)
            row["err_armF4_SW4_shell_old_MeV"] = _fmt_arb(bf_sw4_old - ripl_a, 15)

        if br_sf_s is not None:
            with mp.workdps(WORK_DPS):
                t_tot_m = nubase.half_life_seconds(a_i, z_i, "0")
                t_sf_exp_m = t_tot_m / mp.mpf(br_sf_s)
                log_sf_exp_m = mp.log10(t_sf_exp_m)
                row["exp_NUBASE2020_log10_T_SF_s"] = fmt(log_sf_exp_m, 12)
                row["err_armSF1_irrot_dex"] = fmt(_arb_to_mp(logt_sf_irrot_single) - log_sf_exp_m, 12)
                row["err_armSF2_crank_double_dex"] = fmt(_arb_to_mp(logt_sf_crank_double) - log_sf_exp_m, 12)

        return row

    actinide_rows: dict[str, dict[str, Any]] = {}
    err_f1_abs: list[mp.mpf] = []
    err_f2_abs: list[mp.mpf] = []
    err_f4_abs: list[mp.mpf] = []
    err_sf_irrot_abs: list[mp.mpf] = []
    err_sf_crank_dbl_abs: list[mp.mpf] = []

    for lbl, z_i, n_i, ripl_s, br_s, ref_s in ACTINIDE_BENCHMARKS:
        r = _eval_nucleus(lbl, z_i, n_i, ripl_s, br_s, ref_s)
        actinide_rows[lbl] = r
        with mp.workdps(WORK_DPS):
            err_f1_abs.append(abs(mp.mpf(r["err_armF1_1D_curve_MeV"])))
            err_f2_abs.append(abs(mp.mpf(r["err_armF2_SW4_shell_n44_MeV"])))
            err_f4_abs.append(abs(mp.mpf(r["err_armF4_SW4_shell_old_MeV"])))
            err_sf_irrot_abs.append(abs(mp.mpf(r["err_armSF1_irrot_dex"])))
            err_sf_crank_dbl_abs.append(abs(mp.mpf(r["err_armSF2_crank_double_dex"])))

    superheavy_rows: dict[str, dict[str, Any]] = {}
    for lbl, z_i, n_i, br_s, ref_s in SUPERHEAVY_BENCHMARKS:
        superheavy_rows[lbl] = _eval_nucleus(lbl, z_i, n_i, None, br_s, ref_s)

    with mp.workdps(WORK_DPS):
        summary_actinides = {
            "n_actinides": len(ACTINIDE_BENCHMARKS),
            "arm_F1_1D_curve_median_abs_MeV": fmt(_median_mp(err_f1_abs), 15),
            "arm_F1_1D_curve_mean_abs_MeV": fmt(_mean_mp(err_f1_abs), 15),
            "arm_F2_SW4_shell_n44_median_abs_MeV": fmt(_median_mp(err_f2_abs), 15),
            "arm_F2_SW4_shell_n44_mean_abs_MeV": fmt(_mean_mp(err_f2_abs), 15),
            "arm_F4_SW4_shell_old_median_abs_MeV": fmt(_median_mp(err_f4_abs), 15),
            "arm_SF1_irrot_median_abs_dex": fmt(_median_mp(err_sf_irrot_abs), 15),
            "arm_SF2_crank_double_median_abs_dex": fmt(_median_mp(err_sf_crank_dbl_abs), 15),
            "arm_SF2_crank_double_mean_abs_dex": fmt(_mean_mp(err_sf_crank_dbl_abs), 15),
        }

    # Check mathematical assertions
    max_dn_all = dn_nat if dn_nat >= dn_n44 else dn_n44
    max_var_bound = max_dn_all * max_dn_all
    max_eig_all = eig_rad_nat if eig_rad_nat >= eig_rad_n44 else eig_rad_n44

    og294 = superheavy_rows["294Og"]
    z120 = superheavy_rows["304[120]"]
    z126 = superheavy_rows["310[126]"]
    pu239 = actinide_rows["239Pu"]
    pu240 = actinide_rows["240Pu"]

    all_inertia_monotone = all(
        _key_mp(flint.arb(r["hw_crank_MeV"])) < _key_mp(flint.arb(r["hw_irrot_MeV"]))
        and _key_mp(flint.arb(r["log10_T_SF_armSF2_crank_double_s"]))
        >= _key_mp(flint.arb(r["log10_T_SF_armSF1_irrot_single_s"]))
        for r in list(actinide_rows.values()) + list(superheavy_rows.values())
    )

    with mp.workdps(WORK_DPS):
        q0_str = fmt(q0_mp, OUT_DPS)
        n44_lowers_crit = bool(z2_a_crit_n44_mp < z2_a_crit_old_mp)
        sh_stabilized = bool(
            og294["supercritical_n44_x_ge_1"]
            and z120["supercritical_n44_x_ge_1"]
            and z126["supercritical_n44_x_ge_1"]
            and mp.mpf(og294["arm_F1_1D_curve_n44_native21816_MeV"]) > mp.mpf("2.0")
            and mp.mpf(z120["arm_F1_1D_curve_n44_native21816_MeV"]) > mp.mpf("2.0")
            and mp.mpf(z126["arm_F1_1D_curve_n44_native21816_MeV"]) > mp.mpf("5.0")
            and mp.mpf(z126["arm_F2_SW4_plus_shell_n44_native21816_MeV"]) > mp.mpf("4.5")
        )
        double_hump_pu = bool(pu239["arm_F1_double_hump_isomer"] and pu240["arm_F1_double_hump_isomer"])

    tier_classification = {
        "policy": "Explicit separation of Tier-1 exact [CommRing R] algebra & zero-fit QOU macroscopic/spin-orbit parameters vs Tier-2 Strutinsky shell model, spheroid LDM, and Hill-Wheeler collective inertia (fitted_parameters = 0, fake_retirements = 0).",
        "tier1_exact_qou_algebra_and_scales": [
            "Stage-T2 Lean 4 theorems (NuclearFissionBarriersAndSpontaneousFissionBridge.lean): Bohr-Wheeler cubic barrier top, criticality x=1, N44 critical fissility shift, superheavy shell stabilization at x>=1, double-humped isomer retention, and Hill-Wheeler collective inertia monotonicity",
            "Proton-pinned q_0, closed-Td FCC #21820 Sh_n44 surface energy a_S0^N44 = 17.6859 MeV, surface asymmetry kappa_s^N44, uniform-sphere a_C = 0.73715 MeV, and critical fissility (Z^2/A)_crit^N44 = 47.985",
            "#21816 Tier-1 native on-site exclusion spin-orbit C_SO^native = 0.071101 (ZERO Walecka fields), Thomas orbital D_Thomas(q_0), and Kramers BCS pairing gap Delta(A) = (3/2) w_tet / sqrt(A)",
        ],
        "tier2_macro_micro_and_collective_inertia": [
            "Hermite-4 Strutinsky-Nilsson deformed shell energy dE_sh(Z, N; eps2) on axial sharp-surface spheroid (B_S(eps2), B_C(eps2))",
            "Swiatecki 4th-order (SW4) and Bohr-Wheeler 3rd-order (BW3) macroscopic fission barrier expansions",
            "Hill-Wheeler inverted-parabola WKB penetration formula with irrotational liquid-drop inertia B_irrot vs superfluid cranking inertia B_crank = (hw_0 / (2 Delta_Kramers)) B_irrot and double-humped additive action (S_A + S_B)",
            "Honest limitation: 1D axial quadrupole spheroid omits triaxial gamma (which lowers inner barrier A in Z>=96 Cm/Cf) and mass-asymmetric pear-shaped eps3 (which lowers outer barrier B in actinides)",
        ],
    }

    wb = WitnessBuilder(
        "nuclear-fission-barriers-and-spontaneous-fission",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "105-dps flint.arb + 100-dps mpmath + exact SymPy (85-dps output, 0 raw floats, 0 fitted parameters, "
        "selected=none, q0Anchor=proton, fake_retirements=0) certifying zero-fit Bohr-Wheeler fissility "
        "x = E_C/(2 E_S) from #21820 Sh_n44, 1D Nilsson-Strutinsky double-humped actinide curves with #21816 "
        "native spin-orbit (232Th..258Fm), superheavy shell-stabilized barriers at x>=1 (286Fl, 294Og, 304[120], "
        "310[126]), and Hill-Wheeler WKB spontaneous-fission half-lives vs NUBASE2020."
    )
    wb.add_parameter("flint_work_dps", FLINT_DPS)
    wb.add_parameter("mpmath_work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("q0_proton_pin", q0_str)

    wb.add_data(
        "protocol",
        {
            "lean_bridge": "folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearFissionBarriersAndSpontaneousFissionBridge.lean",
            "audit_doc": "docs/audits/2026-12-30-nuclear-fission-barriers-and-spontaneous-fission.md",
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "selected": "none",
            "eps2_grid_k_vals": k_grid,
        },
    )
    wb.add_data("tier_classification", tier_classification)
    wb.add_data(
        "derived_macroscopic_fissility_85dps",
        {
            "a_S0_n44_21820_MeV": fmt(a_s0_n44_mp, OUT_DPS),
            "kappa_s_n44_21820": fmt(kappa_s_n44_mp, OUT_DPS),
            "Z2_over_A_crit_n44_21820": fmt(z2_a_crit_n44_mp, OUT_DPS),
            "a_S0_old_wave7_MeV": fmt(a_s0_old_mp, OUT_DPS),
            "kappa_s_old_wave7": fmt(kappa_s_old_mp, OUT_DPS),
            "Z2_over_A_crit_old_wave7": fmt(z2_a_crit_old_mp, OUT_DPS),
            "a_C_cont_MeV": fmt(a_c_cont_mp, OUT_DPS),
            "coul_c0_fcc_MeV": fmt(coul_c0_mp, OUT_DPS),
            "coul_c2_fcc_MeV": fmt(coul_c2_mp, OUT_DPS),
            "C_SO_native_21816": fmt(c_so_native_mp, OUT_DPS),
            "C_SO_RMF_n44_21820": fmt(c_so_n44_rmf_mp, OUT_DPS),
            "D_Thomas_q0": fmt(d_thomas_mp, OUT_DPS),
            "w_tet_MeV": fmt(w_tet_mp, OUT_DPS),
        },
    )
    wb.add_data("sympy_exact_certification", sym)
    wb.add_data(
        "precision_certification",
        {
            "max_dual_flint_vs_mpmath_x_diff": fmt(max_dual_diff, 20),
            "max_flint_eig_ball_rad": _fmt_arb(max_eig_all, 20),
            "max_strutinsky_dn_resid": _fmt_arb(max_dn_all, 20),
            "max_strutinsky_variational_energy_bound": _fmt_arb(max_var_bound, 20),
            "max_bw_cubic_cleared_resid": _fmt_arb(max_bw_id_resid, 20),
            "max_sw4_cleared_resid": _fmt_arb(max_sw4_id_resid, 20),
        },
    )
    wb.add_data("actinide_benchmarks_summary", summary_actinides)
    wb.add_data("actinide_benchmarks", actinide_rows)
    wb.add_data("superheavy_benchmarks", superheavy_rows)
    wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

    # Pure mathematical assertions ONLY
    wb.add_assertion(
        "sympy_bohr_wheeler_and_sw4_identities_zero_defect",
        computed=_flag(sym["all_zero"]),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Exact SymPy symbolic certification of all 5 Bohr-Wheeler/SW4 algebraic identities",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_fissility_agreement",
        computed=fmt(max_dual_diff, 20),
        expected="0",
        tolerance="1e-90",
        unit="abs",
        source="105-dps flint.arb vs 100-dps mpmath fissility x_BW cross-check across all 12 nuclei",
    )
    wb.add_assertion(
        "strutinsky_105dps_variational_energy_bound",
        computed=_fmt_arb(max_var_bound, 20),
        expected="0",
        tolerance="1e-85",
        unit="hw_0",
        source="105-dps flint.arb Strutinsky variational energy bound O((dN)^2) across all 19 eps2 steps",
    )
    wb.add_assertion(
        "bohr_wheeler_exact_cubic_and_sw4_cleared_identities",
        computed=_fmt_arb(max_bw_id_resid + max_sw4_id_resid, 20),
        expected="0",
        tolerance="1e-90",
        unit="MeV",
        source="105-dps cleared Bohr-Wheeler cubic & Swiatecki SW4 polynomial identities across subcritical nuclei",
    )
    wb.add_assertion(
        "n44_hinge_sharing_strictly_lowers_critical_fissility",
        computed=_flag(n44_lowers_crit),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Theorem 6: #21820 Sh_n44 lowers (Z^2/A)_crit strictly below Wave-7 Sh_tot (47.985 < 49.826)",
    )
    wb.add_assertion(
        "superheavy_shell_stabilization_strictly_positive_at_x_ge_1",
        computed=_flag(sh_stabilized),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Theorem 7: Supercritical 294Og, 304[120], 310[126] (x_N44 >= 1, B_LDM = 0) acquire B_f > 2 MeV from Strutinsky shells",
    )
    wb.add_assertion(
        "double_humped_actinide_fission_isomer_topology_resolved",
        computed=_flag(double_hump_pu),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Theorem 8: 1D Strutinsky-LDM resolves double-humped E_gs < E_II < min(E_A, E_B) in 239Pu & 240Pu",
    )
    wb.add_assertion(
        "hill_wheeler_collective_inertia_monotonicity",
        computed=_flag(all_inertia_monotone),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Theorem 12: Superfluid cranking inertia strictly lowers hw_f and lengthens log10 T_SF across all 12 nuclei",
    )

    if not args.dry_run:
        wb.save({"q0Anchor": "proton", "q0Value": q0_str})

    print(
        f"N44 (Z^2/A)_crit={mp.nstr(z2_a_crit_n44_mp, 6)} (a_S0={mp.nstr(a_s0_n44_mp, 6)} MeV) vs "
        f"Wave-7 {mp.nstr(z2_a_crit_old_mp, 6)} (a_S0={mp.nstr(a_s0_old_mp, 6)} MeV)"
    )
    print(
        f"Actinides (8 RIPL-3): med |dBf| F1_1D={summary_actinides['arm_F1_1D_curve_median_abs_MeV'][:6]} MeV | "
        f"F2_SW4+sh={summary_actinides['arm_F2_SW4_shell_n44_median_abs_MeV'][:6]} MeV | "
        f"SF2_crank_dbl med |dlogT|={summary_actinides['arm_SF2_crank_double_median_abs_dex'][:6]} dex"
    )
    print(
        f"Superheavies (x>=1): 286Fl F1={superheavy_rows['286Fl']['arm_F1_1D_curve_n44_native21816_MeV'][:6]} MeV | "
        f"294Og F1={og294['arm_F1_1D_curve_n44_native21816_MeV'][:6]} MeV | "
        f"304[120] F1={z120['arm_F1_1D_curve_n44_native21816_MeV'][:6]} MeV | "
        f"310[126] F2={z126['arm_F2_SW4_plus_shell_n44_native21816_MeV'][:6]} MeV"
    )
    print(
        f"Precision: dual_diff={fmt(max_dual_diff, 8)} | var_bound={_fmt_arb(max_var_bound, 8)} | "
        f"bw_id={_fmt_arb(max_bw_id_resid, 8)}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
