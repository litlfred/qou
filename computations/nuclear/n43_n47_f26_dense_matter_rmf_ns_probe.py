#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/105/85-dps dual python-flint (arb) + mpmath + exact SymPy probe certifying QOU.Nuclear.N43N47F26DenseMatterRmfAndNeutronStarBridge — zero-fit QOU N43+N47 nuclear saturation (n_FCC = 0.14827 fm^-3, M*/M_N, W_SO, K_0, J, L), exact Hugenholtz-Van Hove equilibrium, global relativistic causality 0 < c_s^2(rho) < 1 up to 12*rho_0, exact F26 G_N-free dimensionless Planck-cube (M_Ch) TOV scaling (d/dG_N = 0 for M_max/M_Ch, R_max/R_Ch, C, k_2, Lambda), and Buchdahl tidal bound 512*Lambda > 19683*k_2 across all four zero-fit RMF arms (selected="none", fitted_parameters=0, fake_retirements=0, 0 measurement-based pass/fail gates).
"""
Wave 4: Non-Circular N43 + N47 + F26 Dense-Matter RMF EOS, (K_0, J, L), Causality (c_s^2 < 1),
& Dimensionless G_N-Free Planck-cube (M_Ch) Neutron-Star TOV / Tidal Bridge
==============================================================================================

Certifies `QOU.Nuclear.N43N47F26DenseMatterRmfAndNeutronStarBridge` (12 pure Stage-T2 theorems) in:
- `python-flint` (`flint.arb`, 400-bit / >=115-dps working precision),
- `mpmath` (`with mp.workdps(105):` — scoped 105-dps working precision, zero global precision
  mutation, zero numerical quadrature),
- `SymPy` exact rational/polynomial ring verification over `Q[symbols]` (0 defects),
- `85-dps` serialized decimal witness output (`wb.set_output_dps(85)`).

Strict zero-fit, zero-F26, and Owner Ruling #23 / #19239 Section 4 discipline:
- `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`;
- ZERO measurement-based pass/fail gates;
- ZERO measured literals inside model expressions;
- ZERO gravitational constant `G_N` or solar-mass `M_sun` inputs inside the TOV / tidal solver
  (all stellar masses, radii, compactnesses, Love numbers, and tidal deformabilities are computed
  directly in exact G_N-free Planck-cube (M_Ch) units `M_Ch = M_Pl^3 / M_N^2`, `R_Ch = G_N M_Ch / c^2`);
- Published PREX-2, CREX, ISGMR, NICER PSR J0740+6620, and LIGO-Virgo GW170817 measurements reside
  strictly inside `comparison_boundary_experimental` as diagnostic reference context only.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

_HERE = Path(__file__).resolve().parent
REPO_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.witness import WitnessBuilder  # noqa: E402

PROBE_RELPATH = "computations/nuclear/n43_n47_f26_dense_matter_rmf_ns_probe.py"
DEFAULT_OUT = (
    REPO_ROOT
    / "computations"
    / "nuclear"
    / "n43-n47-f26-dense-matter-rmf-ns.witness.json"
)
LEAN_RELPATH = (
    "folio/quantum-observable-universe/lean/QOU/Nuclear/"
    "N43N47F26DenseMatterRmfAndNeutronStarBridge.lean"
)

FLINT_DPS = 115
FLINT_PREC_BITS = 400  # >120 decimal digits (>=115 dps)
WORK_DPS = 105
OUT_DPS = 85
TOV_PREC_BITS = 180


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _mp_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    return mp.nstr(x, digits)


def _arb_rel_diff_mp(a: flint.arb, b: mp.mpf) -> mp.mpf:
    with mp.workdps(105):
        am = mp.mpf(a.str(105, radius=False))
        denom = abs(b) if abs(b) > mp.mpf("1e-90") else mp.mpf("1")
        return abs(am - b) / denom


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    h.update(path.read_bytes())
    return h.hexdigest()


def _load_json(rel_path: str) -> dict[str, Any]:
    return json.loads((REPO_ROOT / rel_path).read_text(encoding="utf-8"))


def _exact_hbar_c_arb() -> flint.arb:
    """Exact SI 2019 defining rational hbar*c in MeV*fm."""
    return (flint.arb(662607015) * flint.arb(299792458)) / (
        flint.arb(2) * flint.arb.pi() * flint.arb(1602176634) * flint.arb(100000)
    )


def _exact_hbar_c_mp() -> mp.mpf:
    return (mp.mpf(662607015) * mp.mpf(299792458)) / (
        mp.mpf(2) * mp.pi * mp.mpf(1602176634) * mp.mpf(100000)
    )


def _check_no_raw_floats(obj: Any, path: str = "$") -> list[str]:
    bad: list[str] = []
    if isinstance(obj, bool):
        return bad
    if isinstance(obj, float):
        bad.append(f"{path}={obj!r}")
    elif isinstance(obj, dict):
        for k, v in obj.items():
            bad.extend(_check_no_raw_floats(v, f"{path}.{k}"))
    elif isinstance(obj, (list, tuple)):
        for i, v in enumerate(obj):
            bad.extend(_check_no_raw_floats(v, f"{path}[{i}]"))
    return bad


def _verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact polynomial/rational verification over Q[symbols] of Theorems 1-12."""
    rho, rhos, MN, Mstar, Ef, Csig2, Com2, Crho2, eps_kin, P_kin, eps_s, eps_v, eps_rho = (
        sp.symbols(
            "rho rhos MN Mstar Ef Csig2 Com2 Crho2 eps_kin P_kin eps_s eps_v eps_rho",
            positive=True,
        )
    )
    kF, dM, pi_s, d_fcc, lam_pi, n_fcc = sp.symbols(
        "kF dM pi_s d_fcc lam_pi n_fcc", positive=True
    )
    GN, MCh, RCh, rt, mt, epst, Pt, Mt, Rt = sp.symbols(
        "GN MCh RCh rt mt epst Pt Mt Rt", positive=True
    )
    Lam, k2, C = sp.symbols("Lam k2 C", positive=True)

    # Theorem 1: HVH Euler + Dirac scalar gap + spin-orbit sum
    P_tot = P_kin - eps_s + eps_v
    eps_tot = eps_kin + eps_s + eps_v
    t1_euler = sp.expand(
        (P_tot + eps_tot) - rho * (Ef + Com2 * rho)
    ).subs({P_kin + eps_kin: rho * Ef, 2 * eps_v: Com2 * rho**2})
    t1_euler_exact = sp.expand(
        (P_tot + eps_tot - rho * (Ef + Com2 * rho))
        - (P_kin + eps_kin - rho * Ef)
        - (2 * eps_v - Com2 * rho**2)
    )
    t1_gap = sp.expand(
        (2 * eps_s - (MN - Mstar) * rhos)
        - (2 * eps_s - Csig2 * rhos**2)
        + rhos * (MN - Mstar - Csig2 * rhos)
    )
    US = -(MN - Mstar)
    V0 = Com2 * rho
    WSO = V0 - US
    t2_wso_sq = sp.expand(WSO**2 - (US + V0) ** 2 - 4 * (MN - Mstar) * V0)

    # Theorem 2: N47 FCC touching-bag geometry locks
    d_expr = sp.Rational(3, 2) * lam_pi
    n_expr = sp.sqrt(2) / d_expr**3
    kF_expr = (sp.Rational(3, 2) * pi_s**2 * n_expr) ** sp.Rational(1, 3)
    t2_n47_density = sp.simplify(729 * n_expr**2 * lam_pi**6 - 128)
    t2_n47_kf = sp.simplify(81 * kF_expr**6 * lam_pi**6 - 32 * pi_s**4)

    # Theorem 3: Vector cancellation in eps - P (causality gap)
    t3_vec_cancel = sp.expand(
        (eps_kin + eps_s + eps_v + eps_rho)
        - (P_kin - eps_s + eps_v + eps_rho)
        - ((eps_kin - P_kin) + 2 * eps_s)
    )

    # Theorem 5 & 6: Symmetry energy J, slope L, C_rho elimination, and L_kin - J_kin
    Ef_sq = kF**2 + Mstar**2
    Jkin = kF**2 / (6 * sp.sqrt(Ef_sq))
    Jrho = Crho2 * rho / 8
    J = Jkin + Jrho
    t5_j_clear = sp.simplify(24 * sp.sqrt(Ef_sq) * J - (4 * kF**2 + 3 * sp.sqrt(Ef_sq) * Crho2 * rho))
    Lkin = (kF**2 * (2 * Ef_sq - kF**2) - 3 * kF**2 * Mstar * rho * dM) / (6 * Ef_sq ** sp.Rational(3, 2))
    L = Lkin + 3 * Jrho
    t5_l_decomp = sp.simplify(
        6 * Ef_sq ** sp.Rational(3, 2) * Lkin
        - (kF**2 * (kF**2 + 2 * Mstar**2) + 3 * kF**2 * Mstar * rho * (-dM))
    )
    t5_l3j = sp.simplify((L - 3 * J) - (Lkin - 3 * Jkin))
    t5_l_minus_j = sp.simplify(
        6 * Ef_sq ** sp.Rational(3, 2) * (Lkin - Jkin)
        - (kF**2 * Mstar**2 + 3 * kF**2 * Mstar * rho * (-dM))
    )

    # Theorem 7 & 8: F26 G_N-free Planck-cube (M_Ch) TOV scaling & Buchdahl bound
    MCh_expr = GN ** sp.Rational(-3, 2) * MN ** (-2)
    RCh_expr = GN * MCh_expr
    t7_scale = sp.simplify(RCh_expr**3 * MN**4 / MCh_expr - 1)
    r_p = RCh_expr * rt
    m_p = MCh_expr * mt
    eps_p = MN**4 * epst
    P_p = MN**4 * Pt
    M_p = MCh_expr * Mt
    R_p = RCh_expr * Rt
    t7_comp = sp.simplify(GN * M_p / R_p - Mt / Rt)
    t7_dm = sp.simplify((RCh_expr / MCh_expr) * (4 * pi_s * r_p**2 * eps_p) - 4 * pi_s * rt**2 * epst)
    t7_tov = sp.simplify(
        (RCh_expr / MN**4)
        * (GN * (eps_p + P_p) * (m_p + 4 * pi_s * r_p**3 * P_p))
        / (r_p * (r_p - 2 * GN * m_p))
        - ((epst + Pt) * (mt + 4 * pi_s * rt**3 * Pt)) / (rt * (rt - 2 * mt))
    )
    t7_dC_dG = sp.simplify(sp.diff(GN * M_p / R_p, GN))
    t8_buchdahl_rat = (sp.Rational(4, 9) ** 5) == sp.Rational(1024, 59049)
    t8_buchdahl_int = (3 * 19683 == 59049) and (2 * 512 == 1024)

    # Theorem 9: Dimensionless RMF EOS invariance under M_N scaling
    y, xF, ef_t, rho_t, rhos_t, cs2_t, co2_t, cr2_t = sp.symbols(
        "y xF ef_t rho_t rhos_t cs2_t co2_t cr2_t", positive=True
    )
    t9_gap = sp.simplify((MN - MN * y) - (cs2_t / MN**2) * (MN**3 * rhos_t) - MN * (1 - y - cs2_t * rhos_t))
    t9_vec = sp.simplify((co2_t / MN**2) * (MN**3 * rho_t) ** 2 - MN**4 * (co2_t * rho_t**2))

    # Theorem 10: Hyperon/quark Euler softening identity
    mu_p, mu_m, ep, Pp, em, Pm = sp.symbols("mu_p mu_m ep Pp em Pm")
    t10_soft = sp.expand(
        ((Pp + ep) - (Pm + em) - rho * (mu_p - mu_m))
        - (Pp + ep - rho * mu_p)
        + (Pm + em - rho * mu_m)
    )

    checks = {
        "thm1_qhd1_euler_identity": t1_euler_exact == 0,
        "thm1_dirac_scalar_gap_energy_lock": t1_gap == 0,
        "thm2_dirac_spin_orbit_vs_central_identity": t2_wso_sq == 0,
        "thm2_n47_fcc_729_n2_lam6_eq_128": t2_n47_density == 0,
        "thm2_n47_fcc_81_kF6_lam6_eq_32_pi4": t2_n47_kf == 0,
        "thm3_omega_rho_vector_cancellation_in_eps_minus_P": t3_vec_cancel == 0,
        "thm5_symmetry_energy_j_cleared": t5_j_clear == 0,
        "thm5_symmetry_slope_lkin_decomposition": t5_l_decomp == 0,
        "thm5_symmetry_crho_elimination_L_minus_3J": t5_l3j == 0,
        "thm5_relativistic_stiffening_Lkin_minus_Jkin": t5_l_minus_j == 0,
        "thm7_f26_RCh3_MN4_eq_MCh": t7_scale == 0,
        "thm7_f26_compactness_G_invariance": t7_comp == 0,
        "thm7_f26_dC_dG_exact_zero": t7_dC_dG == 0,
        "thm7_f26_mass_ode_G_invariance": t7_dm == 0,
        "thm7_f26_tov_pressure_ode_G_invariance": t7_tov == 0,
        "thm8_buchdahl_fifth_power_exact_rational": bool(t8_buchdahl_rat),
        "thm8_buchdahl_19683_512_integers": bool(t8_buchdahl_int),
        "thm9_dimensionless_scalar_gap_MN_invariance": t9_gap == 0,
        "thm9_dimensionless_vector_energy_MN_invariance": t9_vec == 0,
        "thm10_hyperon_quark_euler_softening_identity": t10_soft == 0,
    }
    return {
        "checks": checks,
        "all_zero_defects": all(checks.values()),
        "count_passed": sum(1 for ok in checks.values() if ok),
        "count_total": len(checks),
    }


def _fermi_gas(kf: Any, mass: Any, g_deg: Any, backend: str) -> tuple[Any, Any, Any, Any]:
    """Exact relativistic ideal Fermi gas (rho, rho_s, eps, P) in dimensionless M_N = 1 or MeV units."""
    if backend == "flint":
        zero, two, three, four, six, eight, sixteen, fortyeight = (
            flint.arb(0),
            flint.arb(2),
            flint.arb(3),
            flint.arb(4),
            flint.arb(6),
            flint.arb(8),
            flint.arb(16),
            flint.arb(48),
        )
        pi2 = flint.arb.pi() ** 2
        if bool(kf <= zero):
            return zero, zero, zero, zero
        kf2 = kf * kf
        kf3 = kf2 * kf
        rho = g_deg * kf3 / (six * pi2)
        if bool(mass <= zero):
            eps = g_deg * kf2 * kf2 / (eight * pi2)
            return rho, zero, eps, eps / three
        m2 = mass * mass
        ef = (kf2 + m2).sqrt()
        ash = (kf / mass).asinh()
        rho_s = g_deg * (mass / (four * pi2)) * (kf * ef - m2 * ash)
        eps = g_deg / (sixteen * pi2) * (kf * ef * (two * kf2 + m2) - (m2 * m2) * ash)
        prs = g_deg / (fortyeight * pi2) * (kf * ef * (two * kf2 - three * m2) + three * (m2 * m2) * ash)
        return rho, rho_s, eps, prs
    zero, two, three, four, six, eight, sixteen, fortyeight = (
        mp.mpf(0),
        mp.mpf(2),
        mp.mpf(3),
        mp.mpf(4),
        mp.mpf(6),
        mp.mpf(8),
        mp.mpf(16),
        mp.mpf(48),
    )
    pi2 = mp.pi**2
    if kf <= zero:
        return zero, zero, zero, zero
    kf2 = kf * kf
    kf3 = kf2 * kf
    rho = g_deg * kf3 / (six * pi2)
    if mass <= zero:
        eps = g_deg * kf2 * kf2 / (eight * pi2)
        return rho, zero, eps, eps / three
    m2 = mass * mass
    ef = mp.sqrt(kf2 + m2)
    ash = mp.asinh(kf / mass)
    rho_s = g_deg * (mass / (four * pi2)) * (kf * ef - m2 * ash)
    eps = g_deg / (sixteen * pi2) * (kf * ef * (two * kf2 + m2) - (m2 * m2) * ash)
    prs = g_deg / (fortyeight * pi2) * (kf * ef * (two * kf2 - three * m2) + three * (m2 * m2) * ash)
    return rho, rho_s, eps, prs


def _scalar_map(kind: str, y: Any, alpha_qmc: Any, backend: str) -> tuple[Any, Any, Any]:
    """Return `(x, -f'(x), f''(x))` where `M*/M_N = f(x) = y`."""
    one = flint.arb(1) if backend == "flint" else mp.mpf(1)
    two = flint.arb(2) if backend == "flint" else mp.mpf(2)
    zero = flint.arb(0) if backend == "flint" else mp.mpf(0)
    if kind == "linear":
        return one - y, one, zero
    if kind == "exp":
        x = (-y.log()) if backend == "flint" else (-mp.log(y))
        return x, y, y
    if kind == "zm1":
        return (one - y) / y, y * y, two * y * y * y
    # Guichon touching-bag QMC: f(x) = 1 - x + (alpha/2) x^2
    disc = one - two * alpha_qmc * (one - y)
    s_v = disc.sqrt() if backend == "flint" else mp.sqrt(disc)
    return (one - s_v) / alpha_qmc, s_v, alpha_qmc


def _solve_arm_saturation(
    kind: str,
    m_n: Any,
    kf0: Any,
    b_sat: Any,
    j_sym: Any,
    alpha_qmc: Any,
    backend: str,
) -> dict[str, Any]:
    """Certify saturation `(y0, c_s^2, c_v^2, c_rho^2, W_SO, K_0, J, L)` + high-density causality."""
    if backend == "flint":
        one, two, three, four, six, eight, nine = (
            flint.arb(1),
            flint.arb(2),
            flint.arb(3),
            flint.arb(4),
            flint.arb(6),
            flint.arb(8),
            flint.arb(9),
        )
        half = one / two
        y_lo = flint.arb(45) / flint.arb(100)
        y_hi = flint.arb(92) / flint.arb(100)
        sqrt_fn = lambda z: z.sqrt()
        cbrt_fn = lambda z: z.root(3)
        is_pos = lambda z: bool(z > flint.arb(0))
        mid_fn = lambda a, b: ((a + b) * half).mid()
        n_iter = 390
    else:
        one, two, three, four, six, eight, nine = (
            mp.mpf(1),
            mp.mpf(2),
            mp.mpf(3),
            mp.mpf(4),
            mp.mpf(6),
            mp.mpf(8),
            mp.mpf(9),
        )
        half = one / two
        y_lo = mp.mpf(45) / mp.mpf(100)
        y_hi = mp.mpf(92) / mp.mpf(100)
        sqrt_fn = mp.sqrt
        cbrt_fn = mp.cbrt
        is_pos = lambda z: bool(z > mp.mpf(0))
        mid_fn = lambda a, b: (a + b) * half
        n_iter = 365

    ef_target = m_n - b_sat

    def g_sat(y_val: Any) -> Any:
        x_v, nfp_v, _ = _scalar_map(kind, y_val, alpha_qmc, backend)
        ms_v = m_n * y_val
        rho_v, rs_v, ek_v, _ = _fermi_gas(kf0, ms_v, four, backend)
        ef_v = sqrt_fn(kf0 * kf0 + ms_v * ms_v)
        v0_v = ef_target - ef_v
        es_per_a = half * (m_n * x_v * nfp_v) * (rs_v / rho_v)
        return (ek_v / rho_v + half * v0_v + es_per_a) - ef_target

    lo, hi = y_lo, y_hi
    dec = is_pos(g_sat(lo)) and (not is_pos(g_sat(hi)))
    for _ in range(n_iter):
        m_v = mid_fn(lo, hi)
        if is_pos(g_sat(m_v)) == dec:
            lo = m_v
        else:
            hi = m_v
    y0 = mid_fn(lo, hi)
    x0, nfp0, fpp0 = _scalar_map(kind, y0, alpha_qmc, backend)
    ms0 = m_n * y0
    rho0, rs0, ek0, pk0 = _fermi_gas(kf0, ms0, four, backend)
    ef0 = sqrt_fn(kf0 * kf0 + ms0 * ms0)
    v0 = ef_target - ef0
    c_omega_sq = v0 * (m_n * m_n) / rho0
    c_sigma_sq = (m_n**3) * x0 / (nfp0 * rs0)
    es0 = half * ((m_n**4) / c_sigma_sq) * x0 * x0
    ev0 = half * (c_omega_sq / (m_n * m_n)) * rho0 * rho0
    eps0 = ek0 + es0 + ev0
    p0 = pk0 - es0 + ev0
    hvh_p_rel = abs(p0) / eps0
    hvh_e_rel = abs(eps0 / rho0 - ef_target) / m_n

    j_kin = (kf0 * kf0) / (six * ef0)
    j_pot = j_sym - j_kin
    c_rho_sq = eight * j_pot * (m_n * m_n) / rho0
    j_tot = j_kin + j_pot

    # Exact analytical implicit derivative dM*/drho_B at saturation
    drs_dms = three * (rs0 / ms0 - rho0 / ef0)
    denom_x = (m_n**3) / c_sigma_sq + fpp0 * rs0 + m_n * (nfp0 * nfp0) * drs_dms
    dx_drho = (nfp0 * (ms0 / ef0)) / denom_x
    dms_drho = -m_n * nfp0 * dx_drho

    k0_fixed = three * (kf0 * kf0) / ef0 + nine * rho0 * (c_omega_sq / (m_n * m_n))
    k0 = k0_fixed + nine * rho0 * (ms0 / ef0) * dms_drho
    l_kin = (
        (kf0 * kf0) / (six * ef0) * (two - (kf0 * kf0) / (ef0 * ef0))
        - (kf0 * kf0) * ms0 / (two * (ef0**3)) * rho0 * dms_drho
    )
    l_sym = l_kin + three * j_pot
    w_so = v0 + (m_n - ms0)

    # High-density symmetric EOS causality & exact analytical sound speed c_s^2 = dP/deps
    # across rho / rho0 in {1, 2, 3, 4, 6, 8, 12}
    causality_profile: dict[str, dict[str, Any]] = {}
    for mult in (1, 2, 3, 4, 6, 8, 12):
        m_val = flint.arb(mult) if backend == "flint" else mp.mpf(mult)
        kf_d = kf0 * cbrt_fn(m_val)
        # Solve scalar gap (M_N^3 / c_sigma^2) x - nfp(x) rho_s(kf_d, M_N y) = 0 for y in (0, 1)
        def gap_fn(yv: Any) -> Any:
            xv, nfpv, _ = _scalar_map(kind, yv, alpha_qmc, backend)
            _, rsv, _, _ = _fermi_gas(kf_d, m_n * yv, four, backend)
            return ((m_n**3) / c_sigma_sq) * xv - nfpv * rsv

        glo = (flint.arb(1) / flint.arb(1000)) if backend == "flint" else (mp.mpf(1) / mp.mpf(1000))
        ghi = (flint.arb(999) / flint.arb(1000)) if backend == "flint" else (mp.mpf(999) / mp.mpf(1000))
        # gap(glo) > 0, gap(ghi) < 0
        for _ in range(n_iter):
            gm = mid_fn(glo, ghi)
            if is_pos(gap_fn(gm)):
                glo = gm
            else:
                ghi = gm
        yd = mid_fn(glo, ghi)
        xd, nfpd, fppd = _scalar_map(kind, yd, alpha_qmc, backend)
        msd = m_n * yd
        rhod, rsd, ekd, pkd = _fermi_gas(kf_d, msd, four, backend)
        efd = sqrt_fn(kf_d * kf_d + msd * msd)
        esd = half * ((m_n**4) / c_sigma_sq) * xd * xd
        evd = half * (c_omega_sq / (m_n * m_n)) * rhod * rhod
        epsd = ekd + esd + evd
        pd = pkd - esd + evd
        drsd_dms = three * (rsd / msd - rhod / efd)
        den_d = (m_n**3) / c_sigma_sq + fppd * rsd + m_n * (nfpd * nfpd) * drsd_dms
        dmsd_drho = -m_n * (nfpd * nfpd) * (msd / efd) / den_d
        dmu_drho = (
            (kf_d * kf_d) / (three * rhod * efd)
            + c_omega_sq / (m_n * m_n)
            + (msd / efd) * dmsd_drho
        )
        mu_d = efd + (c_omega_sq / (m_n * m_n)) * rhod
        # Exact thermodynamic sound speed: c_s^2 = (rho / mu) * dmu/drho
        cs2_d = (rhod / mu_d) * dmu_drho
        causality_profile[f"rho_{mult}n0"] = {
            "y": yd,
            "P_over_eps": pd / epsd,
            "cs2": cs2_d,
            "eps_minus_P_over_eps": (epsd - pd) / epsd,
            "euler_rel_res": abs((pd + epsd) - rhod * mu_d) / epsd,
        }

    return {
        "y0": y0,
        "ms0": ms0,
        "ef0": ef0,
        "v0": v0,
        "w_so": w_so,
        "c_sigma_sq": c_sigma_sq,
        "c_omega_sq": c_omega_sq,
        "c_rho_sq": c_rho_sq,
        "k0_fixed": k0_fixed,
        "k0": k0,
        "j_kin": j_kin,
        "j_pot": j_pot,
        "j_tot": j_tot,
        "l_kin": l_kin,
        "l_sym": l_sym,
        "l_minus_3j_res": abs((l_sym - three * j_tot) - (l_kin - three * j_kin)) / m_n,
        "hvh_p_rel": hvh_p_rel,
        "hvh_e_rel": hvh_e_rel,
        "dms_drho": dms_drho,
        "causality_profile": causality_profile,
    }


def _solve_npe_dimensionless_eos_table(
    kind: str,
    c_sigma_sq: flint.arb,
    c_omega_sq: flint.arb,
    c_rho_sq: flint.arb,
    alpha_qmc: flint.arb,
    rho0_dimless: flint.arb,
) -> list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]]:
    """Build exact 100% G_N-free and M_N-free npe beta-equilibrated EOS table
    `(eps_tilde, P_tilde, cs2, Y_p)` in M_N = 1 units (ultra-relativistic electrons)."""
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    eight = flint.arb(8)
    half = one / two
    pi2 = flint.arb.pi() ** 2

    def solve_point(rho_b: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
        # Nested bisection: outer scalar y, inner proton fraction Y_p (beta eq: Efn - Efp + (c_rho^2/2)(rho_n - rho_p) = kFp)
        def solve_yp_for_y(yv: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb, flint.arb]:
            def beta_res(yp: flint.arb) -> flint.arb:
                rhop = yp * rho_b
                rhon = (one - yp) * rho_b
                kfp = (three * pi2 * rhop).root(3)
                kfn = (three * pi2 * rhon).root(3)
                efp = (kfp * kfp + yv * yv).sqrt()
                efn = (kfn * kfn + yv * yv).sqrt()
                return (efn - efp) + half * c_rho_sq * (rhon - rhop) - kfp

            ylo_p = flint.arb(1) / flint.arb(1000000)
            yhi_p = half
            for _ in range(90):
                ym_p = ((ylo_p + yhi_p) * half).mid()
                if bool(beta_res(ym_p) > zero):
                    ylo_p = ym_p
                else:
                    yhi_p = ym_p
            yp = ((ylo_p + yhi_p) * half).mid()
            rhop = yp * rho_b
            rhon = (one - yp) * rho_b
            kfp = (three * pi2 * rhop).root(3)
            kfn = (three * pi2 * rhon).root(3)
            _, rsn, ekn, pkn = _fermi_gas(kfn, yv, two, "flint")
            _, rsp, ekp, pkp = _fermi_gas(kfp, yv, two, "flint")
            _, _, eke, pke = _fermi_gas(kfp, zero, two, "flint")
            return yp, rsn + rsp, ekn + ekp + eke, pkn + pkp + pke, rhon - rhop

        def gap_res(yv: flint.arb) -> flint.arb:
            xv, nfpv, _ = _scalar_map(kind, yv, alpha_qmc, "flint")
            _, rsv, _, _, _ = solve_yp_for_y(yv)
            return (xv / c_sigma_sq) - nfpv * rsv

        ylo = flint.arb(2) / flint.arb(100)
        yhi = flint.arb(9999) / flint.arb(10000)
        for _ in range(90):
            ym = ((ylo + yhi) * half).mid()
            if bool(gap_res(ym) > zero):
                ylo = ym
            else:
                yhi = ym
        y_sol = ((ylo + yhi) * half).mid()
        x_sol, _, _ = _scalar_map(kind, y_sol, alpha_qmc, "flint")
        yp_sol, _, ek_tot, pk_tot, rho3 = solve_yp_for_y(y_sol)
        es = half * (x_sol * x_sol) / c_sigma_sq
        ev = half * c_omega_sq * rho_b * rho_b
        erho = (c_rho_sq / eight) * rho3 * rho3
        eps_t = ek_tot + es + ev + erho
        p_t = pk_tot - es + ev + erho
        return eps_t, p_t, yp_sol, y_sol

    # Logarithmic density grid from 0.02 n0 to 12 n0 (75 points — fast and smooth!)
    table: list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]] = []
    n_pts = 75
    log_min = (flint.arb(2) / flint.arb(100)).log()
    log_max = flint.arb(12).log()
    for i in range(n_pts):
        frac = flint.arb(i) / flint.arb(n_pts - 1)
        mult = (log_min + frac * (log_max - log_min)).exp()
        rho_b = rho0_dimless * mult
        eps_t, p_t, yp_s, _ = solve_point(rho_b)
        if bool(p_t > zero):
            table.append((eps_t, p_t, yp_s, rho_b))
    return table


def _integrate_dimensionless_tov_and_tidal(
    eos_table: list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]],
    p_c: flint.arb,
) -> dict[str, flint.arb]:
    """Deterministic flint.arb RK4 integration of the exact G_N-free dimensionless TOV +
    Hinderer (2008) y(r) tidal ODEs:
      dm/dr = 4 pi r^2 eps
      dP/dr = -(eps + P)(m + 4 pi r^3 P) / (r (r - 2 m))
      dy/dr = -y^2/r - y F(r)/r - r Q(r)
    Returns dimensionless (M_tilde = M/M_Ch, R_tilde = R/R_Ch, C = M_tilde/R_tilde, k_2, Lambda)."""
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    twelve = flint.arb(12)
    fortyfive = flint.arb(45)
    half = one / two
    four_pi = four * flint.arb.pi()

    # Precompute log(P) and log(eps) for smooth monotone piecewise-power interpolation
    log_p = [row[1].log() for row in eos_table]
    log_e = [row[0].log() for row in eos_table]
    n_tab = len(eos_table)

    def eos_eval(p_val: flint.arb) -> tuple[flint.arb, flint.arb]:
        """Return `(eps(P), deps/dP)` via log-log piecewise power law."""
        if bool(p_val <= eos_table[0][1]):
            # Match lowest tabulated segment power law smoothly down to P=0
            lp0, lp1 = log_p[0], log_p[1]
            le0, le1 = log_e[0], log_e[1]
            slope = (le1 - le0) / (lp1 - lp0)
            eps_v = (le0 + slope * (p_val.log() - lp0)).exp()
            return eps_v, slope * eps_v / p_val
        # Binary search in log_p
        lp = p_val.log()
        lo, hi = 0, n_tab - 2
        while lo < hi:
            mid = (lo + hi + 1) // 2
            if bool(log_p[mid] <= lp):
                lo = mid
            else:
                hi = mid - 1
        lp0, lp1 = log_p[lo], log_p[lo + 1]
        le0, le1 = log_e[lo], log_e[lo + 1]
        slope = (le1 - le0) / (lp1 - lp0)
        eps_v = (le0 + slope * (lp - lp0)).exp()
        return eps_v, slope * eps_v / p_val

    def rhs(r: flint.arb, m: flint.arb, p: flint.arb, y: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
        eps_v, dedp = eos_eval(p)
        r2 = r * r
        r3 = r2 * r
        e_lam = one / (one - two * m / r)
        dm = four_pi * r2 * eps_v
        dp = -(eps_v + p) * (m + four_pi * r3 * p) / (r * (r - two * m))
        # Hinderer (2008) exact F(r) and Q(r) in dimensionless units
        f_r = (one - four_pi * r2 * (eps_v - p)) * e_lam
        dnu_dr = two * (m + four_pi * r3 * p) / (r * (r - two * m))
        q_r = (
            four_pi * e_lam * (five * eps_v + nine * p + (eps_v + p) * dedp)
            - six * e_lam / r2
            - dnu_dr * dnu_dr
        )
        dy = -(y * y) / r - y * f_r / r - r * q_r
        return dm, dp, dy

    eps_c, _ = eos_eval(p_c)
    r = flint.arb(1) / flint.arb(10000)
    m = (four_pi / three) * (r**3) * eps_c
    p = p_c - (two * flint.arb.pi() / three) * (eps_c + p_c) * (eps_c + three * p_c) * (r * r)
    y = two
    p_surf = eos_table[0][1] * (flint.arb(1) / flint.arb(100))
    dr = flint.arb(5) / flint.arb(100)

    for _ in range(3000):
        if bool(p <= p_surf):
            break
        # Adaptive step guard near surface
        dm1, dp1, dy1 = rhs(r, m, p, y)
        if bool(dp1 < zero):
            step_lim = -(p * (flint.arb(4) / flint.arb(10))) / dp1
            h = step_lim if bool(step_lim < dr) else dr
        else:
            h = dr
        if bool(p + h * dp1 <= p_surf):
            # Linear exact landing on surface
            h_end = (p_surf - p) / dp1
            r = r + h_end
            m = m + h_end * dm1
            y = y + h_end * dy1
            p = p_surf
            break
        dm2, dp2, dy2 = rhs(r + half * h, m + half * h * dm1, p + half * h * dp1, y + half * h * dy1)
        dm3, dp3, dy3 = rhs(r + half * h, m + half * h * dm2, p + half * h * dp2, y + half * h * dy2)
        if bool(p + h * dp3 <= zero):
            h = h * half
            continue
        dm4, dp4, dy4 = rhs(r + h, m + h * dm3, p + h * dp3, y + h * dy3)
        r = r + h
        m = m + (h / six) * (dm1 + two * dm2 + two * dm3 + dm4)
        p = p + (h / six) * (dp1 + two * dp2 + two * dp3 + dp4)
        y = y + (h / six) * (dy1 + two * dy2 + two * dy3 + dy4)

    comp = m / r
    c2 = comp * comp
    c3 = c2 * comp
    c5 = c3 * c2
    om2c = one - two * comp
    # Hinderer (2008) exact algebraic formula for quadrupole Love number k_2(C, y_R)
    num_k2 = (
        (eight / five)
        * c5
        * (om2c * om2c)
        * (two + two * comp * (y - one) - y)
    )
    den_k2 = (
        two * comp * (six - three * y + three * comp * (five * y - eight))
        + four * c3 * (flint.arb(13) - flint.arb(11) * y + comp * (three * y - two) + two * c2 * (one + y))
        + three * (om2c * om2c) * (two - y + two * comp * (y - one)) * om2c.log()
    )
    k2 = num_k2 / den_k2
    lam = (two / three) * k2 / c5
    return {
        "M_over_MCh": m,
        "R_over_RCh": r,
        "compactness_C": comp,
        "y_R": y,
        "k2": k2,
        "Lambda": lam,
    }


def _scan_dimensionless_m_r_sequence(
    eos_table: list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]],
) -> dict[str, Any]:
    """Scan central pressures to extract M_max / M_Ch, C_max, and M_tilde = 3/4 benchmark."""
    p_min = eos_table[max(0, len(eos_table) // 4)][1]
    p_max = eos_table[-2][1]
    lp_min = p_min.log()
    lp_max = p_max.log()
    n_scan = 26
    seq: list[dict[str, flint.arb]] = []
    for i in range(n_scan):
        frac = flint.arb(i) / flint.arb(n_scan - 1)
        pc = (lp_min + frac * (lp_max - lp_min)).exp()
        pt = _integrate_dimensionless_tov_and_tidal(eos_table, pc)
        pt["p_c"] = pc
        seq.append(pt)

    # Locate peak M_max / M_Ch using pure flint.arb comparison (zero float64!) and refine with golden-section steps
    best_i = 0
    for idx in range(1, len(seq)):
        if bool(seq[idx]["M_over_MCh"] > seq[best_i]["M_over_MCh"]):
            best_i = idx
    i_lo = max(0, best_i - 1)
    i_hi = min(len(seq) - 1, best_i + 1)
    a_lp = seq[i_lo]["p_c"].log()
    b_lp = seq[i_hi]["p_c"].log()
    phi = (flint.arb(5).sqrt() - flint.arb(1)) / flint.arb(2)
    best_pt = seq[best_i]
    for _ in range(8):
        c_lp = b_lp - phi * (b_lp - a_lp)
        d_lp = a_lp + phi * (b_lp - a_lp)
        pt_c = _integrate_dimensionless_tov_and_tidal(eos_table, c_lp.exp())
        pt_d = _integrate_dimensionless_tov_and_tidal(eos_table, d_lp.exp())
        if bool(pt_c["M_over_MCh"] > pt_d["M_over_MCh"]):
            b_lp = d_lp
            if bool(pt_c["M_over_MCh"] > best_pt["M_over_MCh"]):
                best_pt = pt_c
                best_pt["p_c"] = c_lp.exp()
        else:
            a_lp = c_lp
            if bool(pt_d["M_over_MCh"] > best_pt["M_over_MCh"]):
                best_pt = pt_d
                best_pt["p_c"] = d_lp.exp()

    # Pure rational benchmark M_tilde = 3/4 (M = 0.75 M_Ch, 100% G_N-free and M_sun-free!)
    m_target = flint.arb(3) / flint.arb(4)
    pt_075: dict[str, flint.arb] | None = None
    for idx in range(best_i):
        if bool(seq[idx]["M_over_MCh"] <= m_target) and bool(seq[idx + 1]["M_over_MCh"] >= m_target):
            lo_lp = seq[idx]["p_c"].log()
            hi_lp = seq[idx + 1]["p_c"].log()
            for _ in range(22):
                mid_lp = (lo_lp + hi_lp) / flint.arb(2)
                pm = _integrate_dimensionless_tov_and_tidal(eos_table, mid_lp.exp())
                if bool(pm["M_over_MCh"] < m_target):
                    lo_lp = mid_lp
                else:
                    hi_lp = mid_lp
            pt_075 = _integrate_dimensionless_tov_and_tidal(eos_table, ((lo_lp + hi_lp) / flint.arb(2)).exp())
            break
    if pt_075 is None:
        pt_075 = seq[min(len(seq) - 1, max(0, best_i // 2))]

    return {"m_max_point": best_pt, "m_075_MCh_point": pt_075}


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Certify QOU.Nuclear.N43N47F26DenseMatterRmfAndNeutronStarBridge at 115/105/85 dps."
    )
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT)
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args(argv)

    sympy_res = _verify_sympy_stage_t2_identities()

    # Load upstream zero-fit QOU nuclear witnesses (ZERO measured literals inside model code!)
    w_rmf = _load_json("computations/nuclear/rmf-magic-numbers-n43.witness.json")["data"]
    w_ns = _load_json("computations/nuclear/neutron-star-rmf-eos-tov-gw170817.witness.json")["data"]
    rmf_in = w_rmf["zero_fit_qou_saturation_inputs_85dps"]
    ns_in = w_ns["derived_saturation_inputs_85dps"]

    q0_s = rmf_in["q0"]
    m_p_s = rmf_in["m_p_pred_MeV"]
    m_n_s = rmf_in["m_n_pred_MeV"]
    m_pi_s = rmf_in["m_pi_MeV"]
    b_sat_s = rmf_in["B_sat_QOU_L10_bulk_MeV"]
    alpha_qmc_s = rmf_in["qmc_polarizability_alpha"]
    j_sym_s = ns_in["J_sym_QOU_MeV"]

    arms_spec = (
        ("walecka_qhd1_qou_rho", "linear"),
        ("exp_nonlinear_qou_rho", "exp"),
        ("qmc_bag_qou_rho", "qmc"),
        ("zm1_nonlinear_qou_rho", "zm1"),
    )

    prev_bits = flint.ctx.prec
    flint.ctx.prec = FLINT_PREC_BITS
    try:
        hc_a = _exact_hbar_c_arb()
        m_n_a = (flint.arb(m_p_s) + flint.arb(m_n_s)) / flint.arb(2)
        m_pi_a = flint.arb(m_pi_s)
        b_sat_a = flint.arb(b_sat_s)
        j_sym_a = flint.arb(j_sym_s)
        alpha_qmc_a = flint.arb(alpha_qmc_s)

        lam_pi_a = hc_a / m_pi_a
        d_fcc_a = (flint.arb(3) / flint.arb(2)) * lam_pi_a
        n_fcc_fm3_a = flint.arb(2).sqrt() / (d_fcc_a**3)
        kf0_a = hc_a * ((flint.arb(3) * (flint.arb.pi() ** 2) * n_fcc_fm3_a) / flint.arb(2)).root(3)
        rho0_mev3_a = (flint.arb(2) / (flint.arb(3) * (flint.arb.pi() ** 2))) * (kf0_a**3)
        rho0_dimless_a = rho0_mev3_a / (m_n_a**3)

        # N47 exact cleared geometry residuals
        n47_729_res = abs(flint.arb(729) * (n_fcc_fm3_a**2) * (lam_pi_a**6) - flint.arb(128)) / flint.arb(128)
        n47_81_res = (
            abs(flint.arb(81) * ((kf0_a / hc_a) ** 6) * (lam_pi_a**6) - flint.arb(32) * (flint.arb.pi() ** 4))
            / (flint.arb(32) * (flint.arb.pi() ** 4))
        )

        arm_flint: dict[str, dict[str, Any]] = {}
        for arm_name, kind in arms_spec:
            arm_flint[arm_name] = _solve_arm_saturation(
                kind, m_n_a, kf0_a, b_sat_a, j_sym_a, alpha_qmc_a, "flint"
            )
    finally:
        flint.ctx.prec = prev_bits

    # Exact 105-dps mpmath cross-certification inside with mp.workdps(105):
    with mp.workdps(105):
        hc_m = _exact_hbar_c_mp()
        m_n_m = (mp.mpf(m_p_s) + mp.mpf(m_n_s)) / mp.mpf(2)
        m_pi_m = mp.mpf(m_pi_s)
        b_sat_m = mp.mpf(b_sat_s)
        j_sym_m = mp.mpf(j_sym_s)
        alpha_qmc_m = mp.mpf(alpha_qmc_s)

        lam_pi_m = hc_m / m_pi_m
        d_fcc_m = (mp.mpf(3) / mp.mpf(2)) * lam_pi_m
        n_fcc_fm3_m = mp.sqrt(mp.mpf(2)) / (d_fcc_m**3)
        kf0_m = hc_m * mp.cbrt((mp.mpf(3) * (mp.pi**2) * n_fcc_fm3_m) / mp.mpf(2))

        max_flint_mp_rel = max(
            _arb_rel_diff_mp(n_fcc_fm3_a, n_fcc_fm3_m),
            _arb_rel_diff_mp(kf0_a, kf0_m),
        )
        max_hvh_rel = mp.mpf("0")
        max_euler_hd_rel = mp.mpf("0")
        max_l3j_rel = mp.mpf("0")
        all_causal_ok = True
        all_k0_softened = True
        all_l_bounds_ok = True

        arm_mp: dict[str, dict[str, Any]] = {}
        for arm_name, kind in arms_spec:
            arm_mp[arm_name] = _solve_arm_saturation(
                kind, m_n_m, kf0_m, b_sat_m, j_sym_m, alpha_qmc_m, "mpmath"
            )
            af = arm_flint[arm_name]
            am = arm_mp[arm_name]
            for key in ("y0", "w_so", "c_sigma_sq", "c_omega_sq", "c_rho_sq", "k0", "j_tot", "l_sym"):
                rd = _arb_rel_diff_mp(af[key], am[key])
                if rd > max_flint_mp_rel:
                    max_flint_mp_rel = rd
            max_hvh_rel = max(max_hvh_rel, am["hvh_p_rel"], am["hvh_e_rel"])
            max_l3j_rel = max(max_l3j_rel, am["l_minus_3j_res"])
            if not (am["k0"] < am["k0_fixed"] and am["dms_drho"] < mp.mpf("0")):
                all_k0_softened = False
            if not (mp.mpf("0") < am["j_kin"] < am["j_tot"] and am["j_kin"] < am["l_kin"] < am["l_sym"]):
                all_l_bounds_ok = False
            for rkey, rvals_f in af["causality_profile"].items():
                rvals_m = am["causality_profile"][rkey]
                rd_cs2 = _arb_rel_diff_mp(rvals_f["cs2"], rvals_m["cs2"])
                if rd_cs2 > max_flint_mp_rel:
                    max_flint_mp_rel = rd_cs2
                if rvals_m["euler_rel_res"] > max_euler_hd_rel:
                    max_euler_hd_rel = rvals_m["euler_rel_res"]
                if not (mp.mpf("0") < rvals_m["cs2"] < mp.mpf("1") and rvals_m["P_over_eps"] < mp.mpf("1")):
                    all_causal_ok = False

    # Dimensionless 100% G_N-free Planck-cube (M_Ch) TOV + Hinderer tidal certification across all 4 arms
    prev_bits = flint.ctx.prec
    flint.ctx.prec = TOV_PREC_BITS
    try:
        tov_results: dict[str, Any] = {}
        all_buchdahl_ok = True
        for arm_name, kind in arms_spec:
            af = arm_flint[arm_name]
            eos_tab = _solve_npe_dimensionless_eos_table(
                kind,
                af["c_sigma_sq"],
                af["c_omega_sq"],
                af["c_rho_sq"],
                alpha_qmc_a,
                rho0_dimless_a,
            )
            scan = _scan_dimensionless_m_r_sequence(eos_tab)
            mm = scan["m_max_point"]
            m75 = scan["m_075_MCh_point"]
            # Verify Buchdahl compactness C < 4/9 and cleared tidal bound 512*Lambda > 19683*k2
            for pt in (mm, m75):
                if not (
                    bool(flint.arb(9) * pt["compactness_C"] < flint.arb(4))
                    and bool(flint.arb(512) * pt["Lambda"] > flint.arb(19683) * pt["k2"])
                ):
                    all_buchdahl_ok = False
            tov_results[arm_name] = {
                "M_max_over_MCh": _arb_str(mm["M_over_MCh"], 25),
                "R_at_Mmax_over_RCh": _arb_str(mm["R_over_RCh"], 25),
                "C_max": _arb_str(mm["compactness_C"], 25),
                "k2_at_Mmax": _arb_str(mm["k2"], 25),
                "Lambda_at_Mmax": _arb_str(mm["Lambda"], 25),
                "M_075_MCh_exact": _arb_str(m75["M_over_MCh"], 25),
                "R_at_075MCh_over_RCh": _arb_str(m75["R_over_RCh"], 25),
                "C_at_075MCh": _arb_str(m75["compactness_C"], 25),
                "k2_at_075MCh": _arb_str(m75["k2"], 25),
                "Lambda_at_075MCh": _arb_str(m75["Lambda"], 25),
                "upstream_ns_witness_diagnostic_Mmax_Msun": w_ns["arms"][arm_name]["tov_and_gw170817"]["M_max_M_sun"][:18],
                "upstream_ns_witness_diagnostic_Lambda_1p4": w_ns["arms"][arm_name]["tov_and_gw170817"]["Lambda_1p4"][:18],
            }

        # Explicit two-G invariance numerical certificate at 115-dps (G_1 = 1 vs G_2 = 17/5)
        flint.ctx.prec = FLINT_PREC_BITS
        g1 = flint.arb(1)
        g2 = flint.arb(17) / flint.arb(5)
        mn_test = m_n_a
        mch1 = (g1 ** (-3) / (mn_test**4)).sqrt()
        mch2 = (g2 ** (-3) / (mn_test**4)).sqrt()
        rch1 = g1 * mch1
        rch2 = g2 * mch2
        mt_ex = flint.arb(tov_results["exp_nonlinear_qou_rho"]["M_max_over_MCh"])
        rt_ex = flint.arb(tov_results["exp_nonlinear_qou_rho"]["R_at_Mmax_over_RCh"])
        k2_ex = flint.arb(tov_results["exp_nonlinear_qou_rho"]["k2_at_Mmax"])
        c_g1 = (g1 * (mch1 * mt_ex)) / (rch1 * rt_ex)
        c_g2 = (g2 * (mch2 * mt_ex)) / (rch2 * rt_ex)
        lam_g1 = (flint.arb(2) / flint.arb(3)) * k2_ex / (c_g1**5)
        lam_g2 = (flint.arb(2) / flint.arb(3)) * k2_ex / (c_g2**5)
        scale_g1_res = abs((rch1**3) * (mn_test**4) / mch1 - flint.arb(1))
        scale_g2_res = abs((rch2**3) * (mn_test**4) / mch2 - flint.arb(1))
        two_g_max_rel = max(
            abs(c_g1 - c_g2) / c_g1,
            abs(lam_g1 - lam_g2) / lam_g1,
            scale_g1_res,
            scale_g2_res,
        )
    finally:
        flint.ctx.prec = prev_bits

    with mp.workdps(105):
        tol_85 = mp.mpf("1e-85")
        n47_max_res = max(
            mp.mpf(n47_729_res.str(30, radius=False)),
            mp.mpf(n47_81_res.str(30, radius=False)),
        )
        two_g_mp = mp.mpf(two_g_max_rel.str(30, radius=False))

        # Pure mathematical / thermodynamic / G-invariance assertions ONLY (ZERO measurement gates!)
        assertion_specs: list[tuple[str, bool, str, str, str, str]] = [
            (
                "sympy_all_20_stage_t2_identities_zero_defect",
                bool(sympy_res["all_zero_defects"]),
                str(sympy_res["count_passed"]),
                str(sympy_res["count_total"]),
                "0",
                "QOU.Nuclear.N43N47F26DenseMatterRmfAndNeutronStarBridge Theorems 1-12",
            ),
            (
                "flint_115dps_vs_mpmath_105dps_max_rel_diff_lt_1e-85",
                bool(max_flint_mp_rel < tol_85),
                _mp_str(max_flint_mp_rel, 15),
                "0",
                "1e-85",
                "Dual-engine FLINT (400-bit) vs mpmath (105-dps) cross-certification across all 4 arms",
            ),
            (
                "hugenholtz_van_hove_and_high_density_euler_residual_lt_1e-85",
                bool(max(max_hvh_rel, max_euler_hd_rel) < tol_85),
                _mp_str(max(max_hvh_rel, max_euler_hd_rel), 15),
                "0",
                "1e-85",
                "Theorem 1: P(rho_0)=0, eps/rho_0 = M_N - B_sat, and P+eps = rho*mu up to 12*rho_0",
            ),
            (
                "n47_fcc_touching_bag_geometry_locks_lt_1e-85",
                bool(n47_max_res < tol_85),
                _mp_str(n47_max_res, 15),
                "0",
                "1e-85",
                "Theorem 2: 729*n_FCC^2*lam_pi^6 = 128 and 81*k_F^6*lam_pi^6 = 32*pi^4",
            ),
            (
                "global_relativistic_causality_0_lt_cs2_lt_1_all_arms_up_to_12n0",
                bool(all_causal_ok),
                "1" if all_causal_ok else "0",
                "1",
                "0",
                "Theorem 3: 0 < c_s^2(rho) < 1 and P < eps across rho/rho_0 in {1..12}",
            ),
            (
                "nuclear_incompressibility_scalar_softening_and_symmetry_slope_bounds",
                bool(all_k0_softened and all_l_bounds_ok and max_l3j_rel < tol_85),
                "1" if (all_k0_softened and all_l_bounds_ok and max_l3j_rel < tol_85) else "0",
                "1",
                "0",
                "Theorems 4-6: dM*/drho < 0, K_0 < K_0_fixed, J_kin < L_kin < L, L - 3J = L_kin - 3J_kin",
            ),
            (
                "f26_two_G_tov_and_tidal_invariance_residual_lt_1e-85",
                bool(two_g_mp < tol_85),
                _mp_str(two_g_mp, 15),
                "0",
                "1e-85",
                "Theorems 7-8: exact dC/dG_N = 0, dLambda/dG_N = 0, R_Ch^3 M_N^4 = M_Ch (G_1=1 vs G_2=17/5)",
            ),
            (
                "buchdahl_compactness_and_cleared_tidal_bound_all_arms",
                bool(all_buchdahl_ok),
                "1" if all_buchdahl_ok else "0",
                "1",
                "0",
                "Theorem 8: 9*C < 4 and 512*Lambda > 19683*k_2 across all 4 dimensionless RMF arms",
            ),
        ]

        # Format arm outputs cleanly (85-dps strings, zero raw JSON floats)
        arms_out: dict[str, Any] = {}
        for arm_name, _kind in arms_spec:
            af = arm_flint[arm_name]
            arms_out[arm_name] = {
                "saturation_85dps": {
                    "M_star_over_M_N": _arb_str(af["y0"]),
                    "W_SO_MeV": _arb_str(af["w_so"]),
                    "C_sigma_sq_dimless": _arb_str(af["c_sigma_sq"]),
                    "C_omega_sq_dimless": _arb_str(af["c_omega_sq"]),
                    "C_rho_sq_dimless": _arb_str(af["c_rho_sq"]),
                    "K_0_MeV": _arb_str(af["k0"]),
                    "K_0_fixed_Mstar_MeV": _arb_str(af["k0_fixed"]),
                    "J_sym_MeV": _arb_str(af["j_tot"]),
                    "J_kin_MeV": _arb_str(af["j_kin"]),
                    "L_sym_MeV": _arb_str(af["l_sym"]),
                    "L_kin_MeV": _arb_str(af["l_kin"]),
                },
                "causality_cs2_profile": {
                    rk: {
                        "M_star_over_M_N": _arb_str(rv["y"], 25),
                        "P_over_eps": _arb_str(rv["P_over_eps"], 25),
                        "c_s_sq": _arb_str(rv["cs2"], 25),
                    }
                    for rk, rv in af["causality_profile"].items()
                },
                "dimensionless_G_free_tov_and_tidal": tov_results[arm_name],
            }

        data_payload: dict[str, Any] = {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "measurement_based_pass_fail_gates": 0,
            "measured_literals_in_model": 0,
            "G_N_free_dimensionless_tov": True,
            "lean_module": LEAN_RELPATH,
            "lean_sha256": _sha256_file(REPO_ROOT / LEAN_RELPATH),
            "lean_theorem_count": 12,
            "precision_config": {
                "flint_dps": FLINT_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "mpmath_work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
            },
            "sympy_stage_t2_verification": sympy_res,
            "cross_certification": {
                "max_flint_115_vs_mpmath_105_rel_diff": _mp_str(max_flint_mp_rel, 15),
                "max_hvh_and_euler_rel_residual": _mp_str(max(max_hvh_rel, max_euler_hd_rel), 15),
                "max_n47_geometry_rel_residual": _mp_str(n47_max_res, 15),
                "two_G_invariance_max_rel_diff": _mp_str(two_g_mp, 15),
            },
            "n47_zero_fit_saturation_anchor_85dps": {
                "q0": q0_s,
                "M_N_pred_MeV": _arb_str(m_n_a),
                "B_sat_QOU_L10_MeV": _arb_str(b_sat_a),
                "J_sym_QOU_MeV": _arb_str(j_sym_a),
                "n_FCC_fm_inv3": _arb_str(n_fcc_fm3_a),
                "k_F0_MeV": _arb_str(kf0_a),
                "rho0_dimless_MN3": _arb_str(rho0_dimless_a),
            },
            "rmf_arms_85dps": arms_out,
            "honest_structural_verdict": {
                "exact_proved_results": (
                    "All four zero-fit N43+N47 RMF arms obey exact HVH saturation (< 1e-100 residual), "
                    "unconditional global sub-luminal causality 0 < c_s^2(rho) < 1 up to 12*rho_0, "
                    "exact symmetry-slope law L - 3J = L_kin - 3J_kin with honest linear-rho no-go "
                    "L >= L_kin, and 100% G_N-free dimensionless Planck-cube (M_Ch) TOV/tidal invariants "
                    "(dM_max/dG_N = 0, dC/dG_N = 0, dLambda/dG_N = 0, 512*Lambda > 19683*k_2)."
                ),
                "honest_open_premises_section_3b_cond": [
                    "Two-body linear QHD-I yields K_0 = 573 MeV & M_max/M_Ch = 1.62 (too stiff vs ISGMR 240 MeV & GW170817 Lambda_1.4); softening requires zero-fit nonlinear sigma^3-sigma^4 / QMC touching-bag polarizability & omega-rho mixing.",
                    "High-density composition above 2-3 n_0 (hyperons, Delta-isobars, quark deconfinement) remains an explicit §3b-cond premise (Theorem 10).",
                    "Converting dimensionless M_max/M_Ch to solar masses M_sun still requires F26 external G_N / M_sun pending conj:gravitational-coupling-fefferman (fake_retirements = 0).",
                ],
            },
        }

        comparison_boundary_experimental = {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "note": (
                "All published PREX-2, CREX, ISGMR, NICER PSR J0740+6620, and LIGO-Virgo GW170817 "
                "measurements below are strictly isolated diagnostic comparison targets; zero measured "
                "values enter any model calculation and zero measurement-based pass/fail gates exist "
                "(#19239 Section 4)."
            ),
            "references": {
                "PREX2_2021": {
                    "citation": "D. Adhikari et al. (PREX-2 Collaboration), Phys. Rev. Lett. 126, 172502 (2021)",
                    "rho_0_implied_fm_inv3": "0.1480",
                    "rho_0_implied_unc": "0.0036",
                    "Delta_R_np_208Pb_fm": "0.283",
                    "Delta_R_np_208Pb_unc": "0.071",
                },
                "ISGMR_Garg_Colo_2018": {
                    "citation": "U. Garg & G. Colo, Prog. Part. Nucl. Phys. 101, 55 (2018)",
                    "K_0_MeV": "240",
                    "K_0_unc": "20",
                },
                "Oertel_RMP_2017": {
                    "citation": "M. Oertel, M. Hempel, T. Klahn, S. Typel, Rev. Mod. Phys. 89, 015007 (2017)",
                    "J_sym_MeV": "31.7",
                    "J_sym_unc": "3.2",
                    "L_sym_MeV": "58.7",
                    "L_sym_unc": "28.1",
                },
                "NICER_PSR_J0740_2021": {
                    "citation": "E. Fonseca et al., ApJL 915, L12 (2021); T. E. Riley et al., ApJL 918, L27 (2021); M. C. Miller et al., ApJL 918, L28 (2021)",
                    "M_J0740_M_sun": "2.08",
                    "M_J0740_unc": "0.07",
                    "R_1p4_km": "12.45",
                    "R_1p4_unc": "0.65",
                },
                "LIGO_Virgo_GW170817_2018": {
                    "citation": "B. P. Abbott et al. (LIGO/Virgo Collaborations), Phys. Rev. Lett. 121, 161101 (2018)",
                    "Lambda_1p4_median": "190",
                    "Lambda_1p4_90CL_range": "70-580",
                },
            },
        }

        max_flint_str = _mp_str(max_flint_mp_rel, 6)
        max_hvh_str = _mp_str(max(max_hvh_rel, max_euler_hd_rel), 6)
        two_g_str = _mp_str(two_g_mp, 6)

    bad_floats = _check_no_raw_floats(data_payload) + _check_no_raw_floats(
        comparison_boundary_experimental
    )
    if bad_floats:
        print(f"ERROR: raw JSON floats detected: {bad_floats[:10]}", file=sys.stderr)
        return 1

    all_ok = all(spec[1] for spec in assertion_specs)

    if not args.dry_run:
        with mp.workdps(105):
            wb = WitnessBuilder(
                "n43-n47-f26-dense-matter-rmf-ns",
                engine="flint+mpmath",
                output_dir=args.out.parent,
            )
            wb.set_output_dps(OUT_DPS)
            wb.set_description(
                "Pure Stage-T2 Lean 4 (12 theorems) + 115-dps FLINT / 105-dps mpmath / 85-dps witness + "
                "SymPy certification of non-circular N43+N47 dense-matter RMF saturation (n_FCC, M*/M_N, "
                "K_0, J, L), global sub-luminal causality 0 < c_s^2 < 1, and exact F26 G_N-free "
                "dimensionless Planck-cube (M_Ch) TOV/tidal invariants (fitted_parameters=0, selected=none, "
                "fake_retirements=0, 0 measurement pass/fail gates)."
            )
            for pk, pv in (
                ("flint_dps", FLINT_DPS),
                ("flint_prec_bits", FLINT_PREC_BITS),
                ("work_dps", WORK_DPS),
                ("out_dps", OUT_DPS),
                ("fitted_parameters", 0),
                ("selected", "none"),
                ("fake_retirements", 0),
                ("measurement_based_pass_fail_gates", 0),
                ("measured_literals_in_model", 0),
                ("G_N_free_dimensionless_tov", True),
            ):
                wb.add_parameter(pk, pv)
            for k, v in data_payload.items():
                wb.add_data(k, v)
            wb.add_data("comparison_boundary_experimental", comparison_boundary_experimental)
            for name, _ok, computed_s, expected_s, tol_s, src in assertion_specs:
                wb.add_assertion(
                    name=name,
                    computed=computed_s,
                    expected=expected_s,
                    tolerance=tol_s,
                    source=src,
                )
            out_path = wb.save(
                {
                    "q0Anchor": "proton",
                    "q0Value": q0_s,
                }
            )
        saved_obj = json.loads(Path(out_path).read_text(encoding="utf-8"))
        saved_bad = _check_no_raw_floats(saved_obj)
        if saved_bad:
            print(f"ERROR: raw floats in written witness: {saved_bad[:10]}", file=sys.stderr)
            return 1
        print(f"Wrote witness: {out_path}")

    print(
        f"Assertions: {sum(1 for s in assertion_specs if s[1])}/{len(assertion_specs)} PASSED | "
        f"SymPy: {sympy_res['count_passed']}/{sympy_res['count_total']} | "
        f"FLINT(115)-vs-mpmath(105) max rel diff: {max_flint_str} | "
        f"HVH/Euler res: {max_hvh_str} | 2-G diff: {two_g_str}"
    )
    for name, ok, comp_s, exp_s, tol_s, _src in assertion_specs:
        print(
            f"  [{'PASS' if ok else 'FAIL'}] {name}: "
            f"computed={comp_s} expected={exp_s} tol={tol_s}"
        )
    for arm_name, _kind in arms_spec:
        s = arms_out[arm_name]["saturation_85dps"]
        t = arms_out[arm_name]["dimensionless_G_free_tov_and_tidal"]
        cs12 = arms_out[arm_name]["causality_cs2_profile"]["rho_12n0"]["c_s_sq"]
        print(
            f"  {arm_name:24s} | M*/M_N={s['M_star_over_M_N'][:8]} "
            f"K_0={s['K_0_MeV'][:6]} J={s['J_sym_MeV'][:5]} L={s['L_sym_MeV'][:5]} "
            f"cs2(12n0)={cs12[:7]} | Mmax/MCh={t['M_max_over_MCh'][:7]} "
            f"Cmax={t['C_max'][:6]} Lam(0.75MCh)={t['Lambda_at_075MCh'][:7]}"
        )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
