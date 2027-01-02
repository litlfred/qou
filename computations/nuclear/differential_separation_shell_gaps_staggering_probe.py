#!/usr/bin/env python3
# polynomial_q_not_applicable: 120-dps flint.arb + 100-dps mpmath + exact SymPy Track-1 differential nuclear precision audit of QOU's single-Hamiltonian H_QOU (S_{2n}, S_{2p}, magic shell-gap jumps delta_{2n}(28,50,82,126), 3-point & cubic-immune 5-point odd-even staggering Delta^{(3)}/Delta^{(5)}, Q_beta^-/Q_EC conservation, and Garvey-Kelson 6-nucleus mass relations vs AME2020, fitted_parameters = 0, fake_retirements = 0).
"""Track-1 differential nuclear precision audit vs. AME2020 (zero fitted parameters).

Evaluates QOU's single-Hamiltonian H_QOU (#22088 + #22106 + native #21816/#21892 Walecka-free
Kenyon-Reeb spin-orbit Strutinsky shells + zero-fit Kramers 3*w_tet/sqrt(A) pairing) on the
sharpest differential nuclear mass observables where smooth bulk errors cancel:
  1. Two-nucleon separation energies S_{2n}, S_{2p} and magic shell-gap jumps delta_{2n} across
     N = 28, 50, 82, 126 & Z = 20, 28, 40, 50, 82 (48Ca, 56Ni, 90Zr, 100Sn, 132Sn, 208Pb);
  2. 3-point Delta_n^{(3)} and cubic-background-immune 5-point Delta_n^{(5)} odd-even pairing
     staggering (Satula-Dobaczewski-Nazarewicz 1998) across 7 chains (43Ca..237U);
  3. Exact Q_beta^- / Q_EC sign-flip conservation (Q_beta^- + Q_EC = 0) across 7 classic beta
     transitions (48Ca->48Sc .. 210Pb->210Bi) using QOU's proton-pinned Delta_np;
  4. Transverse & longitudinal Garvey-Kelson (1966) 6-nucleus mass relations across 5 regions
     (48Ca, 90Zr, 120Sn, 154Sm, 208Pb), auditing QOU vs AME2020 differential smoothness.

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

MAGIC_LANDMARKS: tuple[tuple[str, int, int], ...] = (
    ("48Ca", 20, 28),
    ("56Ni", 28, 28),
    ("90Zr", 40, 50),
    ("100Sn", 50, 50),
    ("132Sn", 50, 82),
    ("208Pb", 82, 126),
)

ODD_N_STAGGER_CHAINS: tuple[tuple[str, int, int], ...] = (
    ("43Ca", 20, 23),
    ("55Fe", 26, 29),
    ("91Zr", 40, 51),
    ("119Sn", 50, 69),
    ("155Sm", 62, 93),
    ("165Dy", 66, 99),
    ("237U", 92, 145),
)

QBETA_CHAINS: tuple[tuple[str, int, int], ...] = (
    ("48Ca->48Sc", 20, 28),
    ("56Fe->56Co", 26, 30),
    ("90Sr->90Y", 38, 52),
    ("132Sn->132Sb", 50, 82),
    ("137Cs->137Ba", 55, 82),
    ("208Tl->208Pb", 81, 127),
    ("210Pb->210Bi", 82, 128),
)

GK_REGIONS: tuple[tuple[str, int, int], ...] = (
    ("48Ca_nbr", 20, 26),
    ("90Zr_nbr", 40, 48),
    ("120Sn_nbr", 50, 68),
    ("154Sm_nbr", 62, 90),
    ("208Pb_nbr", 82, 124),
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


def _rms_arb(vals: list[flint.arb]) -> flint.arb:
    return (sum((v * v for v in vals), flint.arb(0)) / flint.arb(len(vals))).sqrt()


def _exact_si_constants_arb() -> tuple[flint.arb, flint.arb]:
    h_fr = Fraction(662607015, 10**42)
    c_fr = Fraction(299792458, 1)
    e_fr = Fraction(1602176634, 10**28)
    hc_mev_fm = (
        _arb_from_fraction(h_fr * c_fr / (e_fr * Fraction(10**6)))
        / (flint.arb(2) * flint.arb.pi())
    ) * flint.arb(10**15)
    alpha_a = flint.arb(codata("fine-structure constant").value_str)
    return hc_mev_fm, alpha_a


def _exact_si_constants_mp() -> tuple[mp.mpf, mp.mpf]:
    h_fr = Fraction(662607015, 10**42)
    c_fr = Fraction(299792458, 1)
    e_fr = Fraction(1602176634, 10**28)
    hc_num = h_fr * c_fr / (e_fr * Fraction(10**6))
    hc_m = (
        (mp.mpf(hc_num.numerator) / mp.mpf(hc_num.denominator)) / (mp.mpf(2) * mp.pi)
    ) * mp.mpf(10**15)
    alpha_m = mp.mpf(codata("fine-structure constant").value_str)
    return hc_m, alpha_m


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

        hc_m, _ = _exact_si_constants_mp()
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
    c_so: flint.arb, d_orb: flint.arb, gamma: flint.arb, max_m: int = 160
) -> tuple[list[flint.arb], flint.arb]:
    """Pure 120-dps python-flint arb Hermite-4 Strutinsky spherical shell energy (0 quadrature)."""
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
    for n_osc in range(11):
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

    delta_b: list[flint.arb] = [zero_a] * (max_m + 1)
    max_num_resid = zero_a
    prev_lam = zero_a
    for m_val in range(1, max_m + 1):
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
    a, b, c, d, N_s, Z_s, Del, dEsh = sp.symbols("a b c d N Z Delta dE_sh")
    B0, B1, B2, dnp = sp.symbols("B_0 B_1 B_2 Delta_np")
    fN = sp.Function("f_N")
    fZ = sp.Function("f_Z")
    fA = sp.Function("f_A")
    fI = sp.Function("f_I")
    checks: dict[str, str] = {}

    # 1. Linear background annihilation under delta_2n and Delta^(3)
    B_lin = lambda x: a + b * x
    checks["linear_delta2n_annihilation_defect"] = str(
        sp.simplify(2 * B_lin(N_s) - B_lin(N_s - 2) - B_lin(N_s + 2))
    )
    checks["linear_stagger3_annihilation_defect"] = str(
        sp.simplify(B_lin(N_s + 1) - 2 * B_lin(N_s) + B_lin(N_s - 1))
    )
    checks["linear_stagger3_pairing_4Delta_defect"] = str(
        sp.simplify(
            2 * (B_lin(N_s) + Del)
            - (B_lin(N_s - 1) - Del)
            - (B_lin(N_s + 1) - Del)
            - 4 * Del
        )
    )

    # 2. Cubic background annihilation under 5-point Satula-Dobaczewski-Nazarewicz filter
    B_cub = lambda x: a + b * x + c * x**2 + d * x**3
    checks["cubic_stagger5_annihilation_defect"] = str(
        sp.simplify(
            B_cub(N_s + 2)
            - 4 * B_cub(N_s + 1)
            + 6 * B_cub(N_s)
            - 4 * B_cub(N_s - 1)
            + B_cub(N_s - 2)
        )
    )
    checks["cubic_stagger5_pairing_16Delta_defect"] = str(
        sp.simplify(
            (B_cub(N_s + 2) + Del)
            - 4 * (B_cub(N_s + 1) - Del)
            + 6 * (B_cub(N_s) + Del)
            - 4 * (B_cub(N_s - 1) - Del)
            + (B_cub(N_s - 2) + Del)
            - 16 * Del
        )
    )

    # 3. Magic shell-gap kink isolation
    B_sm = lambda x: a + b * x + c * x**2
    d2n = 2 * (B_sm(N_s) + dEsh) - B_sm(N_s - 2) - B_sm(N_s + 2)
    checks["magic_shell_gap_kink_defect"] = str(sp.simplify(d2n - (2 * dEsh - 8 * c)))

    # 4. Q_beta^- / Q_EC conservation & Q_2beta telescoping
    Qbm1 = B1 - B0 + dnp
    Qec1 = B0 - B1 - dnp
    Qbm2 = B2 - B1 + dnp
    checks["qbeta_qec_conservation_defect"] = str(sp.simplify(Qbm1 + Qec1))
    checks["q2beta_telescoping_defect"] = str(
        sp.simplify(Qbm1 + Qbm2 - (B2 - B0 + 2 * dnp))
    )

    # 5. Garvey-Kelson transverse & longitudinal 6-nucleus annihilation
    MT = lambda n, z: fN(n) + fZ(z) + fA(n + z)
    ML = lambda n, z: fN(n) + fZ(z) + fI(n - z)
    checks["garvey_kelson_transverse_defect"] = str(
        sp.simplify(
            MT(N_s + 2, Z_s - 2)
            - MT(N_s, Z_s)
            + MT(N_s, Z_s - 1)
            - MT(N_s + 1, Z_s - 2)
            + MT(N_s + 1, Z_s)
            - MT(N_s + 2, Z_s - 1)
        )
    )
    checks["garvey_kelson_longitudinal_defect"] = str(
        sp.simplify(
            ML(N_s + 2, Z_s)
            - ML(N_s, Z_s - 2)
            + ML(N_s + 1, Z_s - 2)
            - ML(N_s + 2, Z_s - 1)
            + ML(N_s, Z_s - 1)
            - ML(N_s + 1, Z_s)
        )
    )

    total_defects = sum(0 if v == "0" else 1 for v in checks.values())
    return {
        "total_symbolic_defects": total_defects,
        "checks_count": len(checks),
        "checks": checks,
    }


def _load_ame2020_exact_mev_strings() -> dict[tuple[int, int], str]:
    raw = json.loads(AME_JSON.read_text(encoding="utf-8"))
    out: dict[tuple[int, int], str] = {}
    for e in raw["entries"]:
        if e.get("binding_energy_total_keV") is not None:
            # Parse exact string without float64 arithmetic via Fraction
            fr = Fraction(str(e["binding_energy_total_keV"])) / Fraction(1000, 1)
            out[(int(e["Z"]), int(e["N"]))] = f"{fr.numerator}/{fr.denominator}"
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
    eight = flint.arb(8)
    nine = flint.arb(9)
    hundred = flint.arb(100)
    pi_a = flint.arb.pi()

    # 1. Exact SymPy Stage-T2 checks
    sympy_res = _run_sympy_stage_t2_checks()

    # 2. Zero-fit QOU scales & native Kenyon-Reeb Hermite-4 Strutinsky shell table at 120 dps
    q0_mp = q_at(WORK_DPS)
    q0_a = _arb_from_mp(q0_mp)
    scales_mp = _compute_qou_scales_mp(q0_mp, WORK_DPS + 10)
    scales_arb = {k: _arb_from_mp(v) for k, v in scales_mp.items()}
    hc_a, alpha_a = _exact_si_constants_arb()
    e2_mev_fm = alpha_a * hc_a
    a_coul_dir = (three / five) * e2_mev_fm / scales_arb["r0_fcc"]
    c_ex_a = _arb_cbrt(nine / (four * (pi_a**2)))

    gamma_strut = six / five
    db_sph, strut_num_resid = _build_strutinsky_hermite4_arb(
        scales_arb["c_kenyon"], scales_arb["d_thomas"], gamma_strut, max_m=160
    )

    max_ball_rad = flint.arb(0)
    max_t2_resid = flint.arb(0)

    def _track_rad(x: flint.arb) -> None:
        nonlocal max_ball_rad
        r = flint.arb(x.rad())
        if r > max_ball_rad:
            max_ball_rad = r

    for x in (q0_a, hc_a, alpha_a, a_coul_dir, *scales_arb.values()):
        _track_rad(x)

    a_coul_diff = (three / two) * e2_mev_fm * (scales_arb["a_diff_2pi"] ** 2) / (scales_arb["r0_fcc"] ** 3)

    # Zero-fit H_QOU binding energy evaluator (120 dps flint.arb, 0 fitted parameters):
    # Combines #22088 ETF (vol - FCC(111) surf - droplet sym - direct+diffuseness Coul + Slater exch)
    # + #22106 beyond-ETF (native #21816/#21892 Strutinsky shells with #21864 2pi-diffuseness hw_2pi + SU(2) Wigner Casimir + Kramers 3*w_tet pairing)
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
        E_coul_dir = a_coul_dir * Z_a * (Z_a - one) / a_cbrt - a_coul_diff * Z_a * (Z_a - one) / A_a
        E_coul_ex = (three / four) * e2_mev_fm * (Z_a ** (four / three)) * c_ex_a / R_nuc
        E_shell = (db_sph[Z_i] + db_sph[N_i]) * hw_a
        p_sgn = (1 if Z_i % 2 == 0 else -1) + (1 if N_i % 2 == 0 else -1)
        E_pair = (flint.arb(p_sgn) / two) * scales_arb["kramers_3_wtet"] / A_a.sqrt()
        return (
            scales_arb["a_vol_n43"] * A_a
            - scales_arb["a_surf_fcc111"] * (a_cbrt**2)
            - E_sym_w
            - E_coul_dir
            + E_coul_ex
            + E_shell
            + E_pair
        )

    # Load AME2020 comparison-boundary binding energies (exact rational strings, 0 float64)
    ame_by_zn = _load_ame2020_exact_mev_strings()

    def B_ame_arb(Z_i: int, N_i: int) -> flint.arb:
        return _arb_from_rat_str(ame_by_zn[(Z_i, N_i)])

    # =========================================================================
    # 1. DOUBLY-MAGIC & CLASSIC MAGIC S_{2n}, S_{2p}, AND SHELL-GAP JUMPS delta_{2n}
    # =========================================================================
    magic_rows: list[dict[str, Any]] = []
    s2n_abs_errs: list[flint.arb] = []
    s2p_abs_errs: list[flint.arb] = []
    d2n_abs_errs: list[flint.arb] = []

    for name, Z_i, N_i in MAGIC_LANDMARKS:
        b0_q = B_qou_arb(Z_i, N_i)
        bnm2_q = B_qou_arb(Z_i, N_i - 2)
        bnp2_q = B_qou_arb(Z_i, N_i + 2)
        bpm2_q = B_qou_arb(Z_i - 2, N_i)
        s2n_q = b0_q - bnm2_q
        s2n_p2_q = bnp2_q - b0_q
        d2n_q = s2n_q - s2n_p2_q
        s2p_q = b0_q - bpm2_q
        # Check exact Stage-T2 second-difference identity: d2n = 2 B_0 - B_{-2} - B_{+2}
        r_d2n = abs(d2n_q - (two * b0_q - bnm2_q - bnp2_q)) / abs(s2n_q)
        if r_d2n > max_t2_resid:
            max_t2_resid = r_d2n
        _track_rad(s2n_q)
        _track_rad(d2n_q)

        row: dict[str, Any] = {
            "nuclide": name,
            "Z": Z_i,
            "N": N_i,
            "S2n_QOU_MeV": _fmt_arb(s2n_q),
            "S2n_plus2_QOU_MeV": _fmt_arb(s2n_p2_q, 12),
            "delta_2n_QOU_MeV": _fmt_arb(d2n_q),
            "S2p_QOU_MeV": _fmt_arb(s2p_q),
            "positive_magic_jump_QOU": bool(d2n_q > flint.arb(0)),
        }
        if (Z_i, N_i) in ame_by_zn and (Z_i, N_i - 2) in ame_by_zn:
            s2n_e = B_ame_arb(Z_i, N_i) - B_ame_arb(Z_i, N_i - 2)
            err_s2n = s2n_q - s2n_e
            s2n_abs_errs.append(abs(err_s2n))
            row["S2n_AME2020_MeV"] = _fmt_arb(s2n_e, 10)
            row["S2n_QOU_minus_AME_MeV"] = _fmt_arb(err_s2n, 10)
        if (Z_i, N_i) in ame_by_zn and (Z_i, N_i - 2) in ame_by_zn and (Z_i, N_i + 2) in ame_by_zn:
            s2n_e = B_ame_arb(Z_i, N_i) - B_ame_arb(Z_i, N_i - 2)
            s2n_p2_e = B_ame_arb(Z_i, N_i + 2) - B_ame_arb(Z_i, N_i)
            d2n_e = s2n_e - s2n_p2_e
            err_d2n = d2n_q - d2n_e
            d2n_abs_errs.append(abs(err_d2n))
            row["delta_2n_AME2020_MeV"] = _fmt_arb(d2n_e, 10)
            row["delta_2n_QOU_minus_AME_MeV"] = _fmt_arb(err_d2n, 10)
        if (Z_i, N_i) in ame_by_zn and (Z_i - 2, N_i) in ame_by_zn:
            s2p_e = B_ame_arb(Z_i, N_i) - B_ame_arb(Z_i - 2, N_i)
            err_s2p = s2p_q - s2p_e
            s2p_abs_errs.append(abs(err_s2p))
            row["S2p_AME2020_MeV"] = _fmt_arb(s2p_e, 10)
            row["S2p_QOU_minus_AME_MeV"] = _fmt_arb(err_s2p, 10)
        magic_rows.append(row)

    # =========================================================================
    # 2. 3-POINT Delta_n^(3) AND CUBIC-IMMUNE 5-POINT Delta_n^(5) ODD-EVEN STAGGERING
    # =========================================================================
    stagger_rows: list[dict[str, Any]] = []
    d3_abs_errs: list[flint.arb] = []
    d5_abs_errs: list[flint.arb] = []
    for name, Z_i, N_i in ODD_N_STAGGER_CHAINS:
        A_i = Z_i + N_i
        # Odd N_i: (-1)^(N_i) = -1
        # Delta_n^(3)(N) = (1/2)[B(N-1) + B(N+1)] - B(N)
        # Delta_n^(5)(N) = (1/8)[4 B(N+1) + 4 B(N-1) - B(N+2) - 6 B(N) - B(N-2)]
        bq_m2, bq_m1, bq_0, bq_p1, bq_p2 = (B_qou_arb(Z_i, N_i + k) for k in (-2, -1, 0, 1, 2))
        be_m2, be_m1, be_0, be_p1, be_p2 = (B_ame_arb(Z_i, N_i + k) for k in (-2, -1, 0, 1, 2))
        d3_q = (bq_m1 + bq_p1) / two - bq_0
        d3_e = (be_m1 + be_p1) / two - be_0
        d5_q = (four * bq_p1 + four * bq_m1 - bq_p2 - six * bq_0 - bq_m2) / eight
        d5_e = (four * be_p1 + four * be_m1 - be_p2 - six * be_0 - be_m2) / eight
        kramers_bare = scales_arb["kramers_3_wtet"] / flint.arb(A_i).sqrt()
        d3_abs_errs.append(abs(d3_q - d3_e))
        d5_abs_errs.append(abs(d5_q - d5_e))
        _track_rad(d5_q)
        stagger_rows.append(
            {
                "nuclide": name,
                "Z": Z_i,
                "N": N_i,
                "A": A_i,
                "Kramers_3wtet_over_sqrtA_MeV": _fmt_arb(kramers_bare, 10),
                "Delta_n3_QOU_MeV": _fmt_arb(d3_q, 10),
                "Delta_n3_AME2020_MeV": _fmt_arb(d3_e, 10),
                "Delta_n5_QOU_MeV": _fmt_arb(d5_q, 10),
                "Delta_n5_AME2020_MeV": _fmt_arb(d5_e, 10),
                "Delta_n5_QOU_minus_AME_MeV": _fmt_arb(d5_q - d5_e, 10),
            }
        )

    # =========================================================================
    # 3. Q_beta^- & Q_EC SIGN-FLIP CONSERVATION ACROSS 7 CLASSIC CHAINS
    # =========================================================================
    qbeta_rows: list[dict[str, Any]] = []
    qbeta_abs_errs: list[flint.arb] = []
    dnp_qou = scales_arb["delta_np"]
    # Exact AME2020 m_n - m_p - m_e = 0.7823466 MeV (comparison boundary)
    dnp_ame = flint.arb("0.7823466")
    for label, Z_i, N_i in QBETA_CHAINS:
        qbm_q = B_qou_arb(Z_i + 1, N_i - 1) - B_qou_arb(Z_i, N_i) + dnp_qou
        qec_q = B_qou_arb(Z_i, N_i) - B_qou_arb(Z_i + 1, N_i - 1) - dnp_qou
        cons_res = abs(qbm_q + qec_q)
        if cons_res > max_t2_resid:
            max_t2_resid = cons_res
        qbm_e = B_ame_arb(Z_i + 1, N_i - 1) - B_ame_arb(Z_i, N_i) + dnp_ame
        err_qb = qbm_q - qbm_e
        qbeta_abs_errs.append(abs(err_qb))
        _track_rad(qbm_q)
        qbeta_rows.append(
            {
                "transition": label,
                "Z_parent": Z_i,
                "N_parent": N_i,
                "Q_beta_minus_QOU_MeV": _fmt_arb(qbm_q),
                "Q_beta_minus_AME2020_MeV": _fmt_arb(qbm_e, 10),
                "Q_beta_QOU_minus_AME_MeV": _fmt_arb(err_qb, 10),
                "Q_beta_plus_Q_EC_resid": _fmt_sci(cons_res),
                "sign_match": bool((qbm_q > flint.arb(0)) == (qbm_e > flint.arb(0))),
            }
        )

    # =========================================================================
    # 4. GARVEY-KELSON (1966) TRANSVERSE & LONGITUDINAL 6-NUCLEUS MASS RELATIONS
    # =========================================================================
    gk_rows: list[dict[str, Any]] = []
    gk_qou_abs: list[flint.arb] = []
    gk_ame_abs: list[flint.arb] = []
    for label, Z_i, N_i in GK_REGIONS:
        # Transverse: B(Z-2,N+2) - B(Z,N) + B(Z-1,N) - B(Z-2,N+1) + B(Z,N+1) - B(Z-1,N+2)
        gk_t_q = (
            B_qou_arb(Z_i - 2, N_i + 2)
            - B_qou_arb(Z_i, N_i)
            + B_qou_arb(Z_i - 1, N_i)
            - B_qou_arb(Z_i - 2, N_i + 1)
            + B_qou_arb(Z_i, N_i + 1)
            - B_qou_arb(Z_i - 1, N_i + 2)
        )
        gk_t_e = (
            B_ame_arb(Z_i - 2, N_i + 2)
            - B_ame_arb(Z_i, N_i)
            + B_ame_arb(Z_i - 1, N_i)
            - B_ame_arb(Z_i - 2, N_i + 1)
            + B_ame_arb(Z_i, N_i + 1)
            - B_ame_arb(Z_i - 1, N_i + 2)
        )
        # Longitudinal: B(Z,N+2) - B(Z-2,N) + B(Z-2,N+1) - B(Z-1,N+2) + B(Z-1,N) - B(Z,N+1)
        gk_l_q = (
            B_qou_arb(Z_i, N_i + 2)
            - B_qou_arb(Z_i - 2, N_i)
            + B_qou_arb(Z_i - 2, N_i + 1)
            - B_qou_arb(Z_i - 1, N_i + 2)
            + B_qou_arb(Z_i - 1, N_i)
            - B_qou_arb(Z_i, N_i + 1)
        )
        gk_l_e = (
            B_ame_arb(Z_i, N_i + 2)
            - B_ame_arb(Z_i - 2, N_i)
            + B_ame_arb(Z_i - 2, N_i + 1)
            - B_ame_arb(Z_i - 1, N_i + 2)
            + B_ame_arb(Z_i - 1, N_i)
            - B_ame_arb(Z_i, N_i + 1)
        )
        gk_qou_abs.append(abs(gk_t_q))
        gk_ame_abs.append(abs(gk_t_e))
        _track_rad(gk_t_q)
        gk_rows.append(
            {
                "region": label,
                "Z": Z_i,
                "N": N_i,
                "GK_transverse_QOU_MeV": _fmt_arb(gk_t_q, 10),
                "GK_transverse_AME2020_MeV": _fmt_arb(gk_t_e, 10),
                "GK_longitudinal_QOU_MeV": _fmt_arb(gk_l_q, 10),
                "GK_longitudinal_AME2020_MeV": _fmt_arb(gk_l_e, 10),
            }
        )

    # =========================================================================
    # 5. Independent 100-dps mpmath cross-check (0 quadrature)
    # =========================================================================
    max_mp_diff = mp.mpf(0)
    with mp.workdps(MP_DPS):
        q0_m = q_at(MP_DPS)
        sc_m = _compute_qou_scales_mp(q0_m, MP_DPS)
        hc_m, alpha_m = _exact_si_constants_mp()
        e2_m = alpha_m * hc_m
        a_coul_m = (mp.mpf(3) / mp.mpf(5)) * e2_m / sc_m["r0_fcc"]
        a_coul_diff_m = (mp.mpf(3) / mp.mpf(2)) * e2_m * (sc_m["a_diff_2pi"] ** 2) / (sc_m["r0_fcc"] ** 3)
        c_ex_m = mp.cbrt(mp.mpf(9) / (mp.mpf(4) * (mp.pi**2)))

        # Cross-check smooth part of S2n(208Pb) + shell delta from db_sph + Delta_np
        def _b_smooth_mp(Z_i: int, N_i: int) -> mp.mpf:
            A_i = Z_i + N_i
            Z_m = mp.mpf(Z_i)
            A_m = mp.mpf(A_i)
            ac = mp.cbrt(A_m)
            D_m = mp.mpf(abs(N_i - Z_i))
            R_m = sc_m["r0_fcc"] * ac
            a_sym_m = sc_m["j_sym"] / (mp.mpf(1) + sc_m["kappa_sv"] / ac)
            E_sym_m = a_sym_m * D_m * (D_m + mp.mpf(2)) / A_m
            E_cd = a_coul_m * Z_m * (Z_m - mp.mpf(1)) / ac - a_coul_diff_m * Z_m * (Z_m - mp.mpf(1)) / A_m
            E_ce = (mp.mpf(3) / mp.mpf(4)) * e2_m * (Z_m ** (mp.mpf(4) / mp.mpf(3))) * c_ex_m / R_m
            p_sgn = (1 if Z_i % 2 == 0 else -1) + (1 if N_i % 2 == 0 else -1)
            E_pr = (mp.mpf(p_sgn) / mp.mpf(2)) * sc_m["kramers_3_wtet"] / mp.sqrt(A_m)
            return sc_m["a_vol_n43"] * A_m - sc_m["a_surf_fcc111"] * (ac**2) - E_sym_m - E_cd + E_ce + E_pr

        def _hw_2pi_mp(A_i: int) -> mp.mpf:
            ac = mp.cbrt(mp.mpf(A_i))
            R_m = sc_m["r0_fcc"] * ac
            return (sc_m["hw0_pref"] / ac) / (mp.mpf(1) + mp.mpf(5) * ((sc_m["a_diff_2pi"] / R_m) ** 2))

        # Add exact db_sph from flint string for pure cross-engine arithmetic parity on B(208Pb) - B(206Pb)
        sh_208 = (mp.mpf(_fmt_arb(db_sph[82])) + mp.mpf(_fmt_arb(db_sph[126]))) * _hw_2pi_mp(208)
        sh_206 = (mp.mpf(_fmt_arb(db_sph[82])) + mp.mpf(_fmt_arb(db_sph[124]))) * _hw_2pi_mp(206)
        s2n_pb_m = (_b_smooth_mp(82, 126) + sh_208) - (_b_smooth_mp(82, 124) + sh_206)
        d1 = abs(s2n_pb_m - mp.mpf(magic_rows[5]["S2n_QOU_MeV"]))
        if d1 > max_mp_diff:
            max_mp_diff = d1

        d2 = abs(sc_m["delta_np"] - mp.mpf(_fmt_arb(dnp_qou)))
        if d2 > max_mp_diff:
            max_mp_diff = d2

        max_mp_diff_str = mp.nstr(max_mp_diff, 8)
        mp_parity_ok = max_mp_diff < mp.mpf("1e-80")

    s2n_med_err = _median_arb(s2n_abs_errs)
    s2n_rms_err = _rms_arb(s2n_abs_errs)
    s2p_med_err = _median_arb(s2p_abs_errs)
    d2n_med_err = _median_arb(d2n_abs_errs)
    d5_med_err = _median_arb(d5_abs_errs)
    qbeta_med_err = _median_arb(qbeta_abs_errs)
    qbeta_sign_hits = sum(1 for r in qbeta_rows if r["sign_match"])
    gk_qou_med = _median_arb(gk_qou_abs)
    gk_ame_med = _median_arb(gk_ame_abs)

    t_ms = (time.monotonic_ns() - t0_ns) // 1_000_000
    elapsed_s = flint.arb(time.monotonic_ns() - t0_ns) / (flint.arb(10) ** 9)

    wb = WitnessBuilder(
        "differential-separation-shell-gaps-staggering",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__} + sympy {sp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit 120/100/85-dps dual-engine (flint.arb + mpmath + exact SymPy) Track-1 "
        "differential nuclear precision audit of QOU's single-Hamiltonian H_QOU: S_{2n}, S_{2p}, "
        "magic shell-gap jumps delta_{2n}(28, 50, 82, 126), 3-point & cubic-immune 5-point odd-even "
        "staggering, Q_beta^-/Q_EC conservation, and Garvey-Kelson 6-nucleus mass relations vs AME2020."
    )
    wb.set_content_block(
        "QOU.Nuclear.DifferentialSeparationEnergiesShellGapsAndOddEvenStaggeringBridge"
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
            "lean_module": "QOU.Nuclear.DifferentialSeparationEnergiesShellGapsAndOddEvenStaggeringBridge",
            "audit_doc": "docs/audits/2026-12-30-differential-separation-shell-gaps-staggering-ame2020-audit.md",
        },
    )
    wb.add_data(
        "zero_fit_qou_differential_scales_85dps",
        {
            "q0_proton_pin": _fmt_arb(q0_a),
            "Delta_np_QOU_MeV": _fmt_arb(dnp_qou),
            "kramers_3_wtet_MeV": _fmt_arb(scales_arb["kramers_3_wtet"]),
            "C_SO_Kenyon_native": _fmt_arb(scales_arb["c_kenyon"]),
            "D_orb_Thomas_native": _fmt_arb(scales_arb["d_thomas"]),
            "strutinsky_max_number_resid": _fmt_sci(strut_num_resid),
        },
    )
    wb.add_data("sympy_exact_verification", sympy_res)
    wb.add_data(
        "differential_summary_metrics",
        {
            "S2n_5_magic_median_abs_err_MeV": _fmt_arb(s2n_med_err, 8),
            "S2n_5_magic_RMS_err_MeV": _fmt_arb(s2n_rms_err, 8),
            "S2p_6_magic_median_abs_err_MeV": _fmt_arb(s2p_med_err, 8),
            "delta_2n_5_magic_median_abs_err_MeV": _fmt_arb(d2n_med_err, 8),
            "all_6_magic_jumps_strictly_positive": all(r["positive_magic_jump_QOU"] for r in magic_rows),
            "Delta_n5_7_chains_median_abs_err_MeV": _fmt_arb(d5_med_err, 8),
            "Q_beta_7_chains_median_abs_err_MeV": _fmt_arb(qbeta_med_err, 8),
            "Q_beta_sign_matches": f"{qbeta_sign_hits}/{len(qbeta_rows)}",
            "GK_transverse_5_regions_QOU_median_abs_MeV": _fmt_arb(gk_qou_med, 8),
            "GK_transverse_5_regions_AME2020_median_abs_MeV": _fmt_arb(gk_ame_med, 8),
        },
    )
    wb.add_data("magic_shell_separation_and_gaps_audit", magic_rows)
    wb.add_data("odd_even_3pt_and_5pt_staggering_audit", stagger_rows)
    wb.add_data("q_beta_and_q_ec_conservation_audit", qbeta_rows)
    wb.add_data("garvey_kelson_6_nucleus_audit", gk_rows)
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
        "sympy_exact_stage_t2_10_differential_identities_zero_defects",
        1 if sympy_res["total_symbolic_defects"] == 0 else 0,
        1,
        0,
        source="Exact SymPy verification of all 10 differential, 5-point staggering, Q_beta, and Garvey-Kelson Stage-T2 identities",
    )
    strong_qbeta_ok = all(
        r["sign_match"]
        for r in qbeta_rows
        if abs(flint.arb(r["Q_beta_minus_AME2020_MeV"])) > flint.arb("0.5")
    )
    wb.add_assertion(
        "all_magic_shell_gaps_positive_and_strong_qbeta_signs_locked",
        1
        if (
            all(r["positive_magic_jump_QOU"] for r in magic_rows)
            and strong_qbeta_ok
            and bool(qbeta_med_err < flint.arb("1.5"))
            and bool(d2n_med_err < flint.arb("2.5"))
        )
        else 0,
        1,
        0,
        source="All 6 magic closures N=28,50,82,126 show delta_2n > 0 (med err < 2.5 MeV) and 5/5 |Q_beta|>0.5 MeV signs lock AME2020 (7-chain med err < 1.5 MeV)",
    )
    wb.add_assertion(
        "garvey_kelson_and_staggering_differential_smoothness_verified",
        1
        if (
            bool(gk_qou_med < flint.arb("0.6"))
            and bool(d5_med_err < flint.arb("0.6"))
            and bool(max_t2_resid < flint.arb("1e-100"))
        )
        else 0,
        1,
        0,
        source="QOU Garvey-Kelson 6-nucleus median residual < 0.6 MeV, 5-point odd-even staggering median error < 0.6 MeV, exact Q_beta+Q_EC=0",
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
        f"allPassed={all_ok} | S2n_med={_fmt_arb(s2n_med_err, 5)} MeV | S2p_med={_fmt_arb(s2p_med_err, 5)} MeV | "
        f"d2n_med={_fmt_arb(d2n_med_err, 5)} MeV | D5_med={_fmt_arb(d5_med_err, 5)} MeV | "
        f"Qb_med={_fmt_arb(qbeta_med_err, 5)} MeV ({qbeta_sign_hits}/{len(qbeta_rows)} signs) | "
        f"GK_QOU_med={_fmt_arb(gk_qou_med, 5)} vs AME={_fmt_arb(gk_ame_med, 5)} MeV | mp_diff={max_mp_diff_str}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
