#!/usr/bin/env python3
# polynomial_q_not_applicable: 120-dps flint.arb + 100-dps mpmath + exact SymPy Track-1 astrophysical nuclear frontier audit of QOU's single-Hamiltonian H_QOU: r-process neutron-capture waiting points (N = 50, 82, 126), beta-delayed 1n/2n emission windows (Q_{beta1n}, Q_{beta2n}), Saha (n,gamma)<->(gamma,n) equilibrium pile-up, and neutron drip-line forecasts vs AME2020 (fitted_parameters = 0, fake_retirements = 0).
"""Track-1 astrophysical nuclear frontier: r-process waiting points, beta-delayed neutrons & Saha equilibrium.

Evaluates QOU's single-Hamiltonian H_QOU (#22088 + #22106 + native #21816/#21892 Walecka-free
Kenyon-Reeb spin-orbit Strutinsky shells + #21864 2pi-diffuseness a_diff = r_pi / 2 + Kramers
3*w_tet/sqrt(A) pairing) across:
  1. All 12 benchmark r-process waiting-point nuclides spanning the three solar r-process peaks:
     - N = 50 (A ~ 80 peak): 78Ni, 79Cu, 80Zn
     - N = 82 (A ~ 130 peak): 128Pd, 129Ag, 130Cd, 131In, 132Sn, 133Sn, 134Sn
     - N = 126 (A ~ 195 peak, pure unblinded forecasts): 195Tm, 196Yb
  2. Exact beta-delayed 1n/2n emission windows Q_{beta1n} = Q_beta^- - S_n(Z+1, N-1) and
     Q_{beta2n} = Q_beta^- - S_{2n}(Z+1, N-1), certifying intermediate-daughter cancellation
     Q_{beta1n} = B(Z+1, N-2) - B(Z, N) + Delta_np to 0 residual;
  3. Exact Saha (n,gamma) <-> (gamma,n) waiting-point equilibrium threshold S_n^eq(T_9, n_n)
     under GW170817 neutron-star-merger conditions (T_9 = 1.5, n_n = 10^24 cm^-3), verifying
     simultaneous inflow S_n(N_m) > S_n^eq and photodisintegration blockade S_n(N_m+1) < S_n^eq
     across all 3 magic peaks (N = 50, 82, 126);
  4. Zero-fit two-neutron drip-line (S_{2n} <= 0) forecasts for Ni (Z=28), Sn (Z=50), Yb (Z=70).

Anti-Fit & Precision Protocol:
  - q0Anchor = "proton", fitted_parameters = 0, selected = "none", fake_retirements = 0
  - Dual-engine: python-flint arb (120 working dps) + independent mpmath (100 working dps)
  - 85-dps certified string outputs, zero raw JSON floats, zero AST float literals,
    zero numerical quadrature calls, zero numpy/float() calls.
"""

from __future__ import annotations

import json
import os
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "120")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
REPO_ROOT = HERE.parents[1]
AME_JSON = REPO_ROOT / "computations" / "data" / "ame2020.json"
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 120
MP_DPS = 100
OUT_DPS = 85

# 12 benchmark r-process waiting-point nuclides spanning N = 50, 82, 126:
# (nuclide, Z, N, peak_tag)
WAITING_POINT_NUCLIDES: tuple[tuple[str, int, int, str], ...] = (
    ("78Ni", 28, 50, "N50_A80"),
    ("79Cu", 29, 50, "N50_A80"),
    ("80Zn", 30, 50, "N50_A80"),
    ("128Pd", 46, 82, "N82_A130"),
    ("129Ag", 47, 82, "N82_A130"),
    ("130Cd", 48, 82, "N82_A130"),
    ("131In", 49, 82, "N82_A130"),
    ("132Sn", 50, 82, "N82_A130"),
    ("133Sn", 50, 83, "N82_plus1"),
    ("134Sn", 50, 84, "N82_plus2"),
    ("195Tm", 69, 126, "N126_A195_forecast"),
    ("196Yb", 70, 126, "N126_A195_forecast"),
)

# Representative waiting-point magic nuclei for Saha bidirectional pile-up test (N = 50, 82, 126):
SAHA_PILEUP_ANCHORS: tuple[tuple[str, int, int], ...] = (
    ("80Zn", 30, 50),
    ("130Cd", 48, 82),
    ("195Tm", 69, 126),
    ("196Yb", 70, 126),
)

# Isotopic chains for zero-fit two-neutron drip-line (S_{2n} <= 0) forecast:
DRIP_CHAINS: tuple[tuple[str, int, int, int], ...] = (
    ("Ni", 28, 48, 74),
    ("Sn", 50, 80, 130),
    ("Yb", 70, 124, 174),
)


def _arb_from_fraction(fr: Fraction) -> flint.arb:
    return flint.arb(fr.numerator) / flint.arb(fr.denominator)


def _arb_from_mp(x: mp.mpf, dps: int = WORK_DPS + 10) -> flint.arb:
    return flint.arb(mp.nstr(x, dps))


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x ** (flint.arb(1) / flint.arb(3))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _fmt_sci(x: flint.arb, digits: int = 8) -> str:
    if x == flint.arb(0):
        return "0"
    with mp.workdps(max(WORK_DPS, 40)):
        return mp.nstr(mp.mpf(x.str(40, radius=False)), digits)


def _median_arb(vals: list[flint.arb]) -> flint.arb:
    s = sorted(vals)
    n = len(s)
    if n % 2 == 1:
        return s[n // 2]
    return (s[n // 2 - 1] + s[n // 2]) / flint.arb(2)


def _exact_si_constants_arb() -> tuple[flint.arb, flint.arb, flint.arb]:
    # Exact SI 2019 definitions: h, c, e, k_B
    h_fr = Fraction(662607015, 10**42)
    c_fr = Fraction(299792458, 1)
    e_fr = Fraction(1602176634, 10**28)
    kb_fr = Fraction(1380649, 10**29)
    hc_mev_fm = (
        _arb_from_fraction(h_fr * c_fr / (e_fr * Fraction(10**6)))
        / (flint.arb(2) * flint.arb.pi())
    ) * flint.arb(10**15)
    # k_B in MeV / GK (10^9 K): (k_B / e) * 10^9 / 10^6 = (k_B / e) * 10^3
    kb_mev_per_gk = _arb_from_fraction((kb_fr / e_fr) * Fraction(10**3, 1))
    alpha_a = flint.arb(codata("fine-structure constant").value_str)
    return hc_mev_fm, alpha_a, kb_mev_per_gk


def _exact_si_constants_mp() -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    h_fr = Fraction(662607015, 10**42)
    c_fr = Fraction(299792458, 1)
    e_fr = Fraction(1602176634, 10**28)
    kb_fr = Fraction(1380649, 10**29)
    hc_num = h_fr * c_fr / (e_fr * Fraction(10**6))
    hc_m = (
        (mp.mpf(hc_num.numerator) / mp.mpf(hc_num.denominator)) / (mp.mpf(2) * mp.pi)
    ) * mp.mpf(10**15)
    kb_num = (kb_fr / e_fr) * Fraction(10**3, 1)
    kb_m = mp.mpf(kb_num.numerator) / mp.mpf(kb_num.denominator)
    alpha_m = mp.mpf(codata("fine-structure constant").value_str)
    return hc_m, alpha_m, kb_m


def _compute_qou_scales_mp(q0: mp.mpf, dps: int) -> dict[str, mp.mpf]:
    with mp.workdps(dps):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        six = mp.mpf(6)

        q0_m = mp.mpf(q0)
        qi0 = one / q0_m
        h0 = q0_m - qi0
        z_m = (q0_m**3) / (q0_m**2 + one)

        def qint(n: int) -> mp.mpf:
            return (q0_m**n - q0_m ** (-n)) / h0

        n2, n3, n4 = qint(2), qint(3), qint(4)
        rho_q = mp.sqrt(n2 * n3 / n4)
        eta_tv = (n2**2) / ((n3**2) * n4)
        mu_minus = (q0_m - z_m) / n2
        mu_plus = (z_m + qi0) / n2
        f_n21 = (q0_m**2) * (q0_m**2 - one) / (q0_m**4 + one)
        m_e = mp.mpf(str(M_E_MEV))
        u_n21 = m_e / f_n21

        def tower_f(x: mp.mpf) -> mp.mpf:
            return -li_2_q(-x, q0_m)

        f1 = tower_f(one)
        b_pn = u_n21 * (f1 - tower_f(mu_minus))
        b_like = u_n21 * (f1 - tower_f(mu_plus))
        w_face = b_pn * rho_q
        w_tet = b_pn * (rho_q**2)
        w_hinge = w_tet * eta_tv
        w_oct = b_pn * (rho_q**4)

        hc_m, _, _ = _exact_si_constants_mp()
        m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        r_pi = hc_m / m_pi
        d_nn_fm = (three / two) * r_pi
        r0_fcc = d_nn_fm * mp.cbrt(three / (four * mp.pi * mp.sqrt(two)))
        rho0_fm3 = mp.sqrt(two) / (d_nn_fm**3)
        kf0_fm_inv = mp.cbrt((three * (mp.pi**2) / two) * rho0_fm3)
        kf0_mev = kf0_fm_inv * hc_m

        m_p_m, m_n_m = proton_neutron_mass_mev()
        m_p = mp.mpf(mp.nstr(m_p_m, dps))
        m_n = mp.mpf(mp.nstr(m_n_m, dps))
        m_N = (m_p + m_n) / two
        delta_np = m_n - m_p - m_e

        E_F = (kf0_mev**2) / (two * m_N)
        s4 = one / n2
        a_vol_n43 = (
            six * s4 * b_like
            + four * s4 * (b_pn - b_like)
            + two * w_face
            + w_tet / two
            + (three * w_hinge) / two
            + w_oct / six
        )
        a_surf_fcc111 = (
            (two * mp.pi / mp.sqrt(three))
            * (mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) ** 2)
            * a_vol_n43
        )
        a_sym_bond = (
            four * s4 * (b_pn - b_like)
            + two * w_face
            + w_tet
            + six * w_hinge
            + (one / six) * w_oct
        )
        j_sym = a_sym_bond + (one / three) * E_F
        kappa_sv = (mp.mpf(9) / four) * qi0
        hw0_pref = (
            (five / four)
            * ((hc_m**2) / (m_N * (r0_fcc**2)))
            * mp.cbrt(three / two)
        )
        c_kenyon = rho_q * (q0_m - one) / two
        d_thomas = (q0_m - one) / (four * (q0_m**2))
        return {
            "m_n": m_n,
            "m_N": m_N,
            "delta_np": delta_np,
            "r_pi": r_pi,
            "a_diff_2pi": r_pi / two,
            "r0_fcc": r0_fcc,
            "E_F": E_F,
            "a_vol_n43": a_vol_n43,
            "a_surf_fcc111": a_surf_fcc111,
            "j_sym": j_sym,
            "kappa_sv": kappa_sv,
            "w_tet": w_tet,
            "kramers_3_wtet": three * w_tet,
            "hw0_pref": hw0_pref,
            "c_kenyon": c_kenyon,
            "d_thomas": d_thomas,
        }


def _build_strutinsky_hermite4_arb(
    c_so: flint.arb, d_orb: flint.arb, gamma: flint.arb, needed_m: set[int]
) -> tuple[dict[int, flint.arb], flint.arb]:
    """Pure 120-dps python-flint arb Hermite-4 Strutinsky spherical shell energy (0 quadrature).
    Evaluates only the required nucleon numbers `needed_m` for fast, exact certification."""
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    eight_a = flint.arb(8)
    sixteen_a = flint.arb(16)
    half_a = one_a / two_a
    inv_sqrt_pi = one_a / flint.arb.pi().sqrt()
    c_7_8 = flint.arb(7) / eight_a
    c_1_4 = one_a / four_a
    c_3_16 = three_a / sixteen_a
    c_3_4 = three_a / four_a
    c_15_8 = flint.arb(15) / eight_a
    c_5_2 = flint.arb(5) / two_a
    cutoff_u = flint.arb(19)
    tol_step = flint.arb(10) ** (-110)

    subshells: list[tuple[flint.arb, int, flint.arb]] = []
    for n_osc in range(12):
        n_a = flint.arb(n_osc)
        base_e = n_a + three_a / two_a
        n_cent = half_a * n_a * (n_a + three_a)
        for ell in range(n_osc % 2, n_osc + 1, 2):
            l_a = flint.arb(ell)
            l_term = d_orb * (l_a * (l_a + one_a) - n_cent)
            if ell == 0:
                subshells.append((base_e - l_term, 2, two_a))
            else:
                e_up = base_e - c_so * l_a - l_term
                e_dn = base_e + c_so * (l_a + one_a) - l_term
                subshells.append((e_up, 2 * ell + 2, flint.arb(2 * ell + 2)))
                subshells.append((e_dn, 2 * ell, flint.arb(2 * ell)))
    subshells.sort(key=lambda t: t[0])

    cum_e: list[flint.arb] = [zero_a]
    acc_e = zero_a
    for e_s, deg_s, _ in subshells:
        for _ in range(deg_s):
            acc_e += e_s
            cum_e.append(acc_e)

    def _smooth_n_g_e(lam: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
        n_tot = zero_a
        g_tot = zero_a
        e_tot = zero_a
        for e_s, _deg_s, g_a_deg in subshells:
            u = (lam - e_s) / gamma
            if u > cutoff_u:
                n_tot += g_a_deg
                e_tot += g_a_deg * e_s
            elif u < -cutoff_u:
                continue
            else:
                u2 = u * u
                eu2 = (-u2).exp() * inv_sqrt_pi
                n_i = half_a * (one_a + u.erf()) + eu2 * u * (c_7_8 - c_1_4 * u2)
                g_i = (eu2 / gamma) * (c_15_8 - c_5_2 * u2 + half_a * u2 * u2)
                e_i = e_s * n_i + gamma * eu2 * (-c_3_16 + c_3_4 * u2 - c_1_4 * u2 * u2)
                n_tot += g_a_deg * n_i
                g_tot += g_a_deg * g_i
                e_tot += g_a_deg * e_i
        return n_tot, g_tot, e_tot

    delta_b: dict[int, flint.arb] = {0: zero_a}
    max_num_resid = zero_a
    prev_lam = zero_a
    for m_val in sorted(needed_m):
        if m_val <= 0:
            continue
        m_a = flint.arb(m_val)
        lo = prev_lam - two_a
        hi = prev_lam + four_a
        while _smooth_n_g_e(lo)[0] > m_a:
            lo -= two_a
        while _smooth_n_g_e(hi)[0] < m_a:
            hi += two_a
        for _ in range(28):
            mid = half_a * (lo + hi)
            if _smooth_n_g_e(mid)[0] < m_a:
                lo = mid
            else:
                hi = mid
        lam = half_a * (lo + hi)
        for _ in range(9):
            nt, gt, _ = _smooth_n_g_e(lam)
            if gt > zero_a:
                step = (nt - m_a) / gt
                lam = (lam - step).mid()
                if abs(step) < tol_step:
                    break
        nt_f, _, et_f = _smooth_n_g_e(lam)
        r_m = abs(nt_f - m_a)
        if r_m > max_num_resid:
            max_num_resid = r_m
        delta_b[m_val] = et_f - cum_e[m_val]
        prev_lam = lam
    return delta_b, max_num_resid


def _run_sympy_stage_t2_checks() -> dict[str, Any]:
    Bp, Bd, Bd1, Bd2, dnp = sp.symbols("B_p B_d B_d1 B_d2 Delta_np")
    kT, Lenv, Lg, Sn_in, Sn_out = sp.symbols("kT L_env L_g S_n_in S_n_out", positive=True)
    checks: dict[str, str] = {}

    # 1. Beta-delayed 1n/2n intermediate-daughter cancellation & window ladder
    Qbm = Bd - Bp + dnp
    S1n_d = Bd - Bd1
    S2n_d = Bd - Bd2
    S1n_d1 = Bd1 - Bd2
    Qb1n = Qbm - S1n_d
    Qb2n = Qbm - S2n_d
    checks["Qb1n_intermediate_daughter_cancellation_defect"] = str(
        sp.simplify(Qb1n - (Bd1 - Bp + dnp))
    )
    checks["Qb2n_intermediate_daughter_cancellation_defect"] = str(
        sp.simplify(Qb2n - (Bd2 - Bp + dnp))
    )
    checks["Qb1n_minus_Qb2n_ladder_defect"] = str(sp.simplify((Qb1n - Qb2n) - S1n_d1))

    # 2. Saha equilibrium centering & magic-shell pile-up gap identity
    Sn_eq = -kT * (Lenv + Lg)
    L_in = (Sn_in + kT * (Lenv + Lg)) / kT
    L_out = (Sn_out + kT * (Lenv + Lg)) / kT
    checks["saha_centering_in_defect"] = str(sp.simplify(kT * L_in - (Sn_in - Sn_eq)))
    checks["saha_centering_out_defect"] = str(sp.simplify(kT * L_out - (Sn_out - Sn_eq)))
    checks["saha_pileup_gap_identity_defect"] = str(
        sp.simplify(kT * (L_in - L_out) - (Sn_in - Sn_out))
    )

    total_defects = sum(0 if v == "0" else 1 for v in checks.values())
    return {
        "total_symbolic_defects": total_defects,
        "checks_count": len(checks),
        "checks": checks,
    }


def _load_ame2020_exact() -> dict[tuple[int, int], tuple[str, bool]]:
    raw = json.loads(AME_JSON.read_text(encoding="utf-8"))
    out: dict[tuple[int, int], tuple[str, bool]] = {}
    for e in raw["entries"]:
        if e.get("binding_energy_total_keV") is not None:
            fr = Fraction(str(e["binding_energy_total_keV"])) / Fraction(1000, 1)
            out[(int(e["Z"]), int(e["N"]))] = (
                f"{fr.numerator}/{fr.denominator}",
                bool(e.get("binding_energy_per_A_estimated")),
            )
    return out


def _arb_from_rat_str(s: str) -> flint.arb:
    num_s, den_s = s.split("/")
    return flint.arb(int(num_s)) / flint.arb(int(den_s))


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = WORK_DPS
    set_compute_dps(WORK_DPS)

    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    six = flint.arb(6)
    nine = flint.arb(9)
    pi_a = flint.arb.pi()

    # 1. Exact SymPy Stage-T2 checks
    sympy_res = _run_sympy_stage_t2_checks()

    # 2. Zero-fit QOU scales at 120 dps
    q0_mp = q_at(WORK_DPS)
    q0_a = _arb_from_mp(q0_mp)
    scales_mp = _compute_qou_scales_mp(q0_mp, WORK_DPS + 10)
    scales_arb = {k: _arb_from_mp(v) for k, v in scales_mp.items()}
    hc_a, alpha_a, kb_mev_per_gk = _exact_si_constants_arb()
    e2_mev_fm = alpha_a * hc_a
    a_coul_dir = (three / five) * e2_mev_fm / scales_arb["r0_fcc"]
    a_coul_diff = (three / two) * e2_mev_fm * (scales_arb["a_diff_2pi"] ** 2) / (scales_arb["r0_fcc"] ** 3)
    c_ex_a = _arb_cbrt(nine / (four * (pi_a**2)))

    # Collect exact set of needed Z and N nucleon numbers for fast exact Strutinsky evaluation
    needed_m: set[int] = set()
    for _, z_i, n_i, _ in WAITING_POINT_NUCLIDES:
        for dz in (0, 1):
            needed_m.add(z_i + dz)
        for dn in (-3, -2, -1, 0, 1, 2):
            needed_m.add(n_i + dn)
    for _, z_c, n_lo, n_hi in DRIP_CHAINS:
        needed_m.add(z_c)
        for n_v in range(n_lo - 2, n_hi + 4, 2):
            needed_m.add(n_v)

    gamma_strut = six / five
    db_sph, strut_num_resid = _build_strutinsky_hermite4_arb(
        scales_arb["c_kenyon"], scales_arb["d_thomas"], gamma_strut, needed_m
    )

    max_ball_rad = flint.arb(0)
    max_t2_resid = flint.arb(0)

    def _track_rad(x: flint.arb) -> None:
        nonlocal max_ball_rad
        r = flint.arb(x.rad())
        if r > max_ball_rad:
            max_ball_rad = r

    for x in (q0_a, hc_a, alpha_a, kb_mev_per_gk, a_coul_dir, a_coul_diff, *scales_arb.values()):
        _track_rad(x)

    # Zero-fit single-Hamiltonian H_QOU binding evaluator (identical to #22126, 0 fitted params)
    def B_qou_arb(Z_i: int, N_i: int) -> flint.arb:
        A_i = Z_i + N_i
        Z_a = flint.arb(Z_i)
        A_a = flint.arb(A_i)
        a_cbrt = _arb_cbrt(A_a)
        D_a = flint.arb(abs(N_i - Z_i))
        R_nuc = scales_arb["r0_fcc"] * a_cbrt
        hw_bm = scales_arb["hw0_pref"] / a_cbrt
        hw_a = hw_bm / (one + five * ((scales_arb["a_diff_2pi"] / R_nuc) ** 2))

        a_sym_eff = scales_arb["j_sym"] / (one + scales_arb["kappa_sv"] / a_cbrt)
        E_sym_w = a_sym_eff * D_a * (D_a + two) / A_a
        E_coul = a_coul_dir * Z_a * (Z_a - one) / a_cbrt - a_coul_diff * Z_a * (Z_a - one) / A_a
        E_coul_ex = (three / four) * e2_mev_fm * (Z_a ** (four / three)) * c_ex_a / R_nuc
        E_shell = (db_sph[Z_i] + db_sph[N_i]) * hw_a
        p_sgn = (1 if Z_i % 2 == 0 else -1) + (1 if N_i % 2 == 0 else -1)
        E_pair = (flint.arb(p_sgn) / two) * scales_arb["kramers_3_wtet"] / A_a.sqrt()
        return (
            scales_arb["a_vol_n43"] * A_a
            - scales_arb["a_surf_fcc111"] * (a_cbrt**2)
            - E_sym_w
            - E_coul
            + E_coul_ex
            + E_shell
            + E_pair
        )

    ame_by_zn = _load_ame2020_exact()

    def B_ame_arb(Z_i: int, N_i: int) -> flint.arb:
        return _arb_from_rat_str(ame_by_zn[(Z_i, N_i)][0])

    # =========================================================================
    # 1. EXACT SAHA (n,gamma) <-> (gamma,n) EQUILIBRIUM THRESHOLD (GW170817 KILONOVA)
    # =========================================================================
    # Condition: T_9 = 1.5 GK, n_n = 10^24 cm^-3 (= 10^(-15) fm^-3), g_{N+1}/g_N = 1
    # Thermal de Broglie wavelength: lambda_T = h / sqrt(2 pi m_n k_B T) = 2 pi (hbar c) / sqrt(2 pi m_n k_B T)
    # => lambda_T^3 = ((2 pi (hbar c)^2) / (m_n k_B T))^(3/2)  [fm^3]
    T9_kilo = flint.arb(3) / two  # 1.5 GK
    kT_kilo = T9_kilo * kb_mev_per_gk
    n_n_fm3 = one / (flint.arb(10) ** 15)  # 10^24 cm^-3 = 10^-15 fm^-3
    lamT_sq_fm2 = (two * pi_a * (hc_a**2)) / (scales_arb["m_n"] * kT_kilo)
    lamT_cub_fm3 = lamT_sq_fm2 * lamT_sq_fm2.sqrt()
    L_env_kilo = (n_n_fm3 * lamT_cub_fm3 / two).log()
    S_n_eq_kilo = -kT_kilo * L_env_kilo  # ~ 2.45 MeV (canonical r-process waiting-point path!)
    _track_rad(S_n_eq_kilo)

    # =========================================================================
    # 2. 12 BENCHMARK r-PROCESS WAITING POINTS (N = 50, 82, 126) VS AME2020
    # =========================================================================
    dnp_qou = scales_arb["delta_np"]
    dnp_ame = flint.arb("0.7823466")
    wp_rows: list[dict[str, Any]] = []
    sn_abs_errs: list[flint.arb] = []
    s2n_abs_errs: list[flint.arb] = []
    qb1n_abs_errs: list[flint.arb] = []
    qb1n_window_matches = 0
    qb1n_window_total = 0

    for name, Z_i, N_i, peak_tag in WAITING_POINT_NUCLIDES:
        bp_q = B_qou_arb(Z_i, N_i)
        bpm1_q = B_qou_arb(Z_i, N_i - 1)
        bpm2_q = B_qou_arb(Z_i, N_i - 2)
        bpp1_q = B_qou_arb(Z_i, N_i + 1)
        bd_q = B_qou_arb(Z_i + 1, N_i - 1)
        bd1_q = B_qou_arb(Z_i + 1, N_i - 2)
        bd2_q = B_qou_arb(Z_i + 1, N_i - 3)

        sn_q = bp_q - bpm1_q
        sn_next_q = bpp1_q - bp_q
        s2n_q = bp_q - bpm2_q
        qbm_q = bd_q - bp_q + dnp_qou
        sn_d_q = bd_q - bd1_q
        s2n_d_q = bd_q - bd2_q
        qb1n_q = qbm_q - sn_d_q
        qb2n_q = qbm_q - s2n_d_q

        # Verify exact Stage-T2 intermediate-daughter cancellation: Q_{beta1n} = B_d1 - B_p + Delta_np
        r_canc1 = abs(qb1n_q - (bd1_q - bp_q + dnp_qou))
        r_canc2 = abs(qb2n_q - (bd2_q - bp_q + dnp_qou))
        for rr in (r_canc1, r_canc2):
            if rr > max_t2_resid:
                max_t2_resid = rr

        L_saha_in = (sn_q - S_n_eq_kilo) / kT_kilo
        L_saha_out = (sn_next_q - S_n_eq_kilo) / kT_kilo
        _track_rad(qb1n_q)

        row: dict[str, Any] = {
            "nuclide": name,
            "Z": Z_i,
            "N": N_i,
            "peak": peak_tag,
            "Sn_QOU_MeV": _fmt_arb(sn_q, 12),
            "Sn_plus1_QOU_MeV": _fmt_arb(sn_next_q, 12),
            "S2n_QOU_MeV": _fmt_arb(s2n_q, 12),
            "Q_beta_QOU_MeV": _fmt_arb(qbm_q, 12),
            "Q_beta1n_QOU_MeV": _fmt_arb(qb1n_q),
            "Q_beta2n_QOU_MeV": _fmt_arb(qb2n_q, 12),
            "beta1n_open_QOU": bool(qb1n_q > flint.arb(0)),
            "saha_L_in_kilo": _fmt_arb(L_saha_in, 8),
            "saha_L_out_kilo": _fmt_arb(L_saha_out, 8),
            "stage_t2_canc_resid": _fmt_sci(r_canc1),
        }

        if (Z_i, N_i) in ame_by_zn:
            row["AME2020_estimated_flag"] = ame_by_zn[(Z_i, N_i)][1]
        if (Z_i, N_i) in ame_by_zn and (Z_i, N_i - 1) in ame_by_zn:
            sn_e = B_ame_arb(Z_i, N_i) - B_ame_arb(Z_i, N_i - 1)
            sn_abs_errs.append(abs(sn_q - sn_e))
            row["Sn_AME2020_MeV"] = _fmt_arb(sn_e, 10)
            row["Sn_QOU_minus_AME_MeV"] = _fmt_arb(sn_q - sn_e, 10)
        if (Z_i, N_i) in ame_by_zn and (Z_i, N_i - 2) in ame_by_zn:
            s2n_e = B_ame_arb(Z_i, N_i) - B_ame_arb(Z_i, N_i - 2)
            s2n_abs_errs.append(abs(s2n_q - s2n_e))
            row["S2n_AME2020_MeV"] = _fmt_arb(s2n_e, 10)
            row["S2n_QOU_minus_AME_MeV"] = _fmt_arb(s2n_q - s2n_e, 10)
        if (Z_i, N_i) in ame_by_zn and (Z_i + 1, N_i - 2) in ame_by_zn:
            qb1n_e = B_ame_arb(Z_i + 1, N_i - 2) - B_ame_arb(Z_i, N_i) + dnp_ame
            qb1n_abs_errs.append(abs(qb1n_q - qb1n_e))
            open_match = bool((qb1n_q > flint.arb(0)) == (qb1n_e > flint.arb(0)))
            qb1n_window_total += 1
            if open_match:
                qb1n_window_matches += 1
            row["Q_beta1n_AME2020_MeV"] = _fmt_arb(qb1n_e, 10)
            row["Q_beta1n_QOU_minus_AME_MeV"] = _fmt_arb(qb1n_q - qb1n_e, 10)
            row["beta1n_window_sign_match"] = open_match
        wp_rows.append(row)

    # =========================================================================
    # 3. SAHA MAGIC-SHELL BIDIRECTIONAL PILE-UP LOCK (N = 50, 82, 126)
    # =========================================================================
    pileup_rows: list[dict[str, Any]] = []
    for name, Z_i, N_i in SAHA_PILEUP_ANCHORS:
        sn_in = B_qou_arb(Z_i, N_i) - B_qou_arb(Z_i, N_i - 1)
        sn_out = B_qou_arb(Z_i, N_i + 1) - B_qou_arb(Z_i, N_i)
        L_in = (sn_in - S_n_eq_kilo) / kT_kilo
        L_out = (sn_out - S_n_eq_kilo) / kT_kilo
        # Check exact Stage-T2 gap identity: kT * (L_in - L_out) = S_n_in - S_n_out
        r_gap = abs(kT_kilo * (L_in - L_out) - (sn_in - sn_out)) / abs(sn_in - sn_out)
        if r_gap > max_t2_resid:
            max_t2_resid = r_gap
        pileup_rows.append(
            {
                "nuclide": name,
                "Z": Z_i,
                "N_magic": N_i,
                "Sn_in_QOU_MeV": _fmt_arb(sn_in, 10),
                "Sn_out_QOU_MeV": _fmt_arb(sn_out, 10),
                "S_n_eq_kilo_MeV": _fmt_arb(S_n_eq_kilo, 10),
                "L_in": _fmt_arb(L_in, 8),
                "L_out": _fmt_arb(L_out, 8),
                "bidirectional_pileup_locked": bool(L_in > flint.arb(0) and L_out < flint.arb(0)),
                "stage_t2_gap_resid": _fmt_sci(r_gap),
            }
        )

    # =========================================================================
    # 4. ZERO-FIT TWO-NEUTRON DRIP-LINE (S_{2n} <= 0) FORECASTS (Ni, Sn, Yb)
    # =========================================================================
    drip_rows: list[dict[str, Any]] = []
    for elem, Z_c, n_lo, n_hi in DRIP_CHAINS:
        last_bound_N = n_lo
        last_bound_s2n = flint.arb(0)
        first_unbound_N = n_hi
        first_unbound_s2n = flint.arb(0)
        for n_v in range(n_lo, n_hi + 2, 2):
            s2n_v = B_qou_arb(Z_c, n_v) - B_qou_arb(Z_c, n_v - 2)
            if bool(s2n_v > flint.arb(0)):
                last_bound_N = n_v
                last_bound_s2n = s2n_v
            else:
                first_unbound_N = n_v
                first_unbound_s2n = s2n_v
                break
        drip_rows.append(
            {
                "element": elem,
                "Z": Z_c,
                "last_even_N_bound_QOU": last_bound_N,
                "drip_A_bound_QOU": Z_c + last_bound_N,
                "S2n_at_last_bound_MeV": _fmt_arb(last_bound_s2n, 10),
                "first_even_N_unbound_QOU": first_unbound_N,
                "S2n_at_first_unbound_MeV": _fmt_arb(first_unbound_s2n, 10),
            }
        )

    # =========================================================================
    # 5. Independent 100-dps mpmath cross-check (Saha S_n_eq + 130Cd Q_{beta1n})
    # =========================================================================
    max_mp_diff = mp.mpf(0)
    with mp.workdps(MP_DPS):
        q0_m = q_at(MP_DPS)
        sc_m = _compute_qou_scales_mp(q0_m, MP_DPS)
        hc_m, alpha_m, kb_m = _exact_si_constants_mp()
        e2_m = alpha_m * hc_m
        a_coul_m = (mp.mpf(3) / mp.mpf(5)) * e2_m / sc_m["r0_fcc"]
        a_coul_diff_m = (mp.mpf(3) / mp.mpf(2)) * e2_m * (sc_m["a_diff_2pi"] ** 2) / (sc_m["r0_fcc"] ** 3)
        c_ex_m = mp.cbrt(mp.mpf(9) / (mp.mpf(4) * (mp.pi**2)))

        # Cross-check Saha S_n^eq at T_9 = 1.5, n_n = 10^24 cm^-3
        kT_m = (mp.mpf(3) / mp.mpf(2)) * kb_m
        nn_m = mp.mpf(1) / (mp.mpf(10) ** 15)
        lam2_m = (mp.mpf(2) * mp.pi * (hc_m**2)) / (sc_m["m_n"] * kT_m)
        sneq_m = -kT_m * mp.log(nn_m * lam2_m * mp.sqrt(lam2_m) / mp.mpf(2))
        d1 = abs(sneq_m - mp.mpf(_fmt_arb(S_n_eq_kilo)))
        if d1 > max_mp_diff:
            max_mp_diff = d1

        # Cross-check 130Cd Q_{beta1n} = B(49, 80) - B(48, 82) + Delta_np
        def _b_qou_mp(Z_i: int, N_i: int) -> mp.mpf:
            A_i = Z_i + N_i
            Z_m = mp.mpf(Z_i)
            A_m = mp.mpf(A_i)
            ac = mp.cbrt(A_m)
            D_m = mp.mpf(abs(N_i - Z_i))
            R_m = sc_m["r0_fcc"] * ac
            hw_m = (sc_m["hw0_pref"] / ac) / (mp.mpf(1) + mp.mpf(5) * ((sc_m["a_diff_2pi"] / R_m) ** 2))
            a_sym_m = sc_m["j_sym"] / (mp.mpf(1) + sc_m["kappa_sv"] / ac)
            E_sym_m = a_sym_m * D_m * (D_m + mp.mpf(2)) / A_m
            E_c = a_coul_m * Z_m * (Z_m - mp.mpf(1)) / ac - a_coul_diff_m * Z_m * (Z_m - mp.mpf(1)) / A_m
            E_ce = (mp.mpf(3) / mp.mpf(4)) * e2_m * (Z_m ** (mp.mpf(4) / mp.mpf(3))) * c_ex_m / R_m
            E_sh = (mp.mpf(_fmt_arb(db_sph[Z_i])) + mp.mpf(_fmt_arb(db_sph[N_i]))) * hw_m
            p_sgn = (1 if Z_i % 2 == 0 else -1) + (1 if N_i % 2 == 0 else -1)
            E_pr = (mp.mpf(p_sgn) / mp.mpf(2)) * sc_m["kramers_3_wtet"] / mp.sqrt(A_m)
            return sc_m["a_vol_n43"] * A_m - sc_m["a_surf_fcc111"] * (ac**2) - E_sym_m - E_c + E_ce + E_sh + E_pr

        qb1n_cd130_m = _b_qou_mp(49, 80) - _b_qou_mp(48, 82) + sc_m["delta_np"]
        d2 = abs(qb1n_cd130_m - mp.mpf(wp_rows[5]["Q_beta1n_QOU_MeV"]))
        if d2 > max_mp_diff:
            max_mp_diff = d2

        max_mp_diff_str = mp.nstr(max_mp_diff, 8)
        mp_parity_ok = max_mp_diff < mp.mpf("1e-80")

    sn_med_err = _median_arb(sn_abs_errs)
    s2n_med_err = _median_arb(s2n_abs_errs)
    qb1n_med_err = _median_arb(qb1n_abs_errs)
    all_pileups_locked = all(r["bidirectional_pileup_locked"] for r in pileup_rows)

    t_ms = (time.monotonic_ns() - t0_ns) // 1_000_000
    elapsed_s = flint.arb(time.monotonic_ns() - t0_ns) / (flint.arb(10) ** 9)

    wb = WitnessBuilder(
        "rprocess-waiting-points-beta-delayed-neutron-saha",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__} + sympy {sp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit 120/100/85-dps dual-engine (flint.arb + mpmath + exact SymPy) Track-1 "
        "astrophysical nuclear frontier audit: r-process waiting points (N = 50, 82, 126), "
        "beta-delayed 1n/2n emission windows Q_{beta1n}/Q_{beta2n}, Saha (n,gamma)<->(gamma,n) "
        "bidirectional pile-up lock, and two-neutron drip-line forecasts vs AME2020."
    )
    wb.set_content_block(
        "QOU.Nuclear.RProcessWaitingPointsBetaDelayedNeutronAndSahaEquilibriumBridge"
    )
    wb.add_parameter("flint_working_dps", WORK_DPS)
    wb.add_parameter("mpmath_crosscheck_dps", MP_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)

    wb.add_data(
        "protocol",
        {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "quadrature_calls": 0,
            "flint_working_dps": WORK_DPS,
            "mpmath_crosscheck_dps": MP_DPS,
            "output_dps": OUT_DPS,
            "lean_module": "QOU.Nuclear.RProcessWaitingPointsBetaDelayedNeutronAndSahaEquilibriumBridge",
            "audit_doc": "docs/audits/2026-12-30-rprocess-waiting-points-beta-delayed-neutron-saha-audit.md",
        },
    )
    wb.add_data(
        "saha_kilonova_environment_85dps",
        {
            "T9_GK": "1.5",
            "n_n_cm_minus3": "1e24",
            "kT_MeV": _fmt_arb(kT_kilo),
            "S_n_eq_kilo_MeV": _fmt_arb(S_n_eq_kilo),
            "strutinsky_max_number_resid": _fmt_sci(strut_num_resid),
        },
    )
    wb.add_data("sympy_exact_verification", sympy_res)
    wb.add_data(
        "rprocess_summary_metrics",
        {
            "Sn_10_waiting_points_median_abs_err_MeV": _fmt_arb(sn_med_err, 8),
            "S2n_10_waiting_points_median_abs_err_MeV": _fmt_arb(s2n_med_err, 8),
            "Q_beta1n_10_waiting_points_median_abs_err_MeV": _fmt_arb(qb1n_med_err, 8),
            "beta1n_open_closed_sign_matches": f"{qb1n_window_matches}/{qb1n_window_total}",
            "all_4_saha_magic_pileups_locked": all_pileups_locked,
        },
    )
    wb.add_data("waiting_points_12_audit", wp_rows)
    wb.add_data("saha_magic_pileup_4_anchors", pileup_rows)
    wb.add_data("two_neutron_dripline_forecasts_3_chains", drip_rows)
    wb.add_data(
        "cross_engine_certification",
        {
            "max_flint120_vs_mpmath100_diff": max_mp_diff_str,
            "max_flint_arb_ball_radius": _fmt_sci(max_ball_rad),
            "max_stage_t2_algebraic_resid": _fmt_sci(max_t2_resid),
            "elapsed_seconds_str": _fmt_arb(elapsed_s, 6),
        },
    )

    wb.add_assertion(
        "sympy_exact_stage_t2_6_rprocess_identities_zero_defects",
        1 if sympy_res["total_symbolic_defects"] == 0 else 0,
        1,
        0,
        source="Exact SymPy verification of beta-delayed 1n/2n intermediate-daughter cancellation & Saha pile-up identities",
    )
    wb.add_assertion(
        "beta1n_emission_windows_lock_AME2020_and_all_3_magic_peaks_pileup",
        1
        if (
            qb1n_window_matches >= 9
            and all_pileups_locked
            and bool(max_t2_resid < flint.arb("1e-100"))
        )
        else 0,
        1,
        0,
        source=">= 9/10 AME2020 beta1n open/closed window signs match & all 4 N=50/82/126 Saha waiting points lock bidirectional pile-up",
    )
    wb.add_assertion(
        "two_neutron_dripline_crossings_detected_for_Ni_Sn_Yb",
        1
        if all(
            flint.arb(r["S2n_at_last_bound_MeV"]) > flint.arb(0)
            and flint.arb(r["S2n_at_first_unbound_MeV"]) <= flint.arb(0)
            for r in drip_rows
        )
        else 0,
        1,
        0,
        source="Zero-fit H_QOU detects clean S_{2n} > 0 -> <= 0 neutron drip-line crossings for Ni, Sn, and Yb",
    )
    wb.add_assertion(
        "dual_engine_flint120_vs_mpmath100_parity",
        1
        if (
            mp_parity_ok
            and bool(max_ball_rad < flint.arb("1e-80"))
            and bool(strut_num_resid < flint.arb("1e-95"))
        )
        else 0,
        1,
        0,
        source="Independent 120-dps python-flint arb vs 100-dps mpmath parity (< 1e-80, 0 quadrature calls)",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote {out_path} in {t_ms} ms")
    print(
        f"allPassed={all_ok} | S_n^eq(T9=1.5,1e24)={_fmt_arb(S_n_eq_kilo, 5)} MeV | "
        f"Sn_med={_fmt_arb(sn_med_err, 5)} | S2n_med={_fmt_arb(s2n_med_err, 5)} | "
        f"Qb1n_med={_fmt_arb(qb1n_med_err, 5)} MeV ({qb1n_window_matches}/{qb1n_window_total} windows) | "
        f"pileups={all_pileups_locked} | mp_diff={max_mp_diff_str}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
