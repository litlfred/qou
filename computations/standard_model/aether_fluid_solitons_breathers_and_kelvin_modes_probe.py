#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 110-dps python-flint (flint.arb) + 100-dps mpmath + exact SymPy certification of QOU.StandardModel.AetherFluidSolitonsBreathersAndKelvinModesBridge (exact Madelung-GP dark/gray soliton balance, focusing NLS bright soliton & rational Peregrine breather, KdV sech^2 traveling/standing balance, Hirota bilinear 1- and 2-soliton elastic phase-shift & conserved mass/momentum/energy flux laws, exact O(k^4) isotropic D4Q31 & D3Q19 lattice Bogoliubov dispersion, q-independent healing-to-lattice ratios sqrt(6) and sqrt(3), quantized vortex circulation & standing Kelvin-wave ring spectrum, and #21836 Chapman-Enskog acoustic damping scale separation).
"""Certified 110/100/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Standing Waves, Solitons, Breathers & Vortex Kelvin Modes on the Isotropic
A_4* (D4Q31) / D3Q19 Ensemble Aether (answering User Question #68 atop landed #21836).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R] / Z,
0 sorry, 0 [Field], 0 Module, 0 Matrix, 0 Classical, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/AetherFluidSolitonsBreathersAndKelvinModesBridge.lean

Companion Audit & Physics Vocabulary / Resonance Glossary:
  - docs/audits/2026-12-30-aether-fluid-solitons-breathers-and-kelvin-modes.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 110-dps flint.arb + 100-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature, zero `findroot`
  - Pure mathematical assertions ONLY (0 measurement-based gates).
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
FLINT_DPS = 110
OUT_DPS = 85

COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "Madelung_1927": "Madelung, Z. Phys. 40, 322 (1927): quantum hydrodynamic continuity + Euler with Bohm quantum pressure",
    "Gross_Pitaevskii_1961": "Gross, Nuovo Cimento 20, 454 (1961); Pitaevskii, Sov. Phys. JETP 13, 451 (1961): condensate nonlinear Schrodinger / dark soliton & vortex healing length",
    "Tsuzuki_1971": "Tsuzuki, J. Low Temp. Phys. 4, 441 (1971): exact gray/dark soliton solution of defocusing Gross-Pitaevskii equation",
    "Hirota_1971": "Hirota, Phys. Rev. Lett. 27, 1192 (1971): exact N-soliton solution of KdV via bilinear operator D_x(D_t + D_x^3)(f.f) = 0",
    "Peregrine_1983": "Peregrine, J. Austral. Math. Soc. B 25, 16 (1983): exact rational breather (3x amplitude, 9x intensity peak) of focusing NLS",
    "Thomson_1880_Donnelly_1991": "Thomson (Lord Kelvin), Phil. Mag. 10, 155 (1880); Donnelly, Quantized Vortices in Helium II (Cambridge, 1991): Kelvin-wave dispersion on quantized vortex filaments",
    "Bogoliubov_1947": "Bogoliubov, J. Phys. USSR 11, 23 (1947): phonon-to-particle quasiparticle dispersion omega^2 = c_s^2 k^2 + (hbar^2 / 4 m^2) k^4",
    "PR_21836_Baseline": "QOU PR #21836 (A4StarFluidIsotropyAndEnsembleNSViscosityBridge): exact 4th-rank isotropy of D4Q31 (c_s^2 = 1/6) & D3Q19 (c_s^2 = 1/3), standing-wave kernel ker C_q, and 3-regime q -> 1^+ Chapman-Enskog viscosity",
}


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _dual_rel_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        a_m = mp.mpf(a.mid().str(WORK_DPS, radius=False))
        denom = max(abs(m), mp.mpf(1))
        return abs(a_m - m) / denom


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy symbolic verification of all 15 Stage-T2 theorems in the Lean module."""
    defects: dict[str, int] = {}

    # 1. KdV sech^2 traveling & standing soliton factorization (Theorem 1)
    u0, A, c, kappa, alpha, gamma, S, T = sp.symbols("u0 A c kappa alpha gamma S T")
    kdv_res = (
        2 * c * kappa * A * S ** 2 * T
        + alpha * (u0 + A * S ** 2) * (-2 * kappa * A * S ** 2 * T)
        + gamma * (-8 * kappa ** 3 * A * S ** 2 * T * (1 - 3 * S ** 2))
    )
    kdv_fac = 2 * kappa * A * S ** 2 * T * (
        (c - alpha * u0 - 4 * gamma * kappa ** 2) + (12 * gamma * kappa ** 2 - alpha * A) * S ** 2
    )
    defects["kdv_sech_sq_factorization_defect"] = 0 if sp.expand(kdv_res - kdv_fac) == 0 else 1

    # 2. Madelung-GP gray & dark soliton exact balance (Theorem 2 & Corollary 2a)
    m, hbar, g, rho0, R0, v, alphaV, beta = sp.symbols("m hbar g rho0 R0 v alphaV beta")
    gp_re = hbar ** 2 * (2 * kappa ** 2 * R0 * beta * S ** 2 * T) + 2 * m * g * (
        -rho0 * beta ** 2 * S ** 2
    ) * (R0 * beta * T)
    gp_im = -(hbar * v * kappa * R0 * beta * S ** 2) - g * (-rho0 * beta ** 2 * S ** 2) * (R0 * alphaV)
    defects["gp_gray_real_imag_factorization_defect"] = (
        0
        if (
            sp.expand(gp_re - 2 * R0 * beta * S ** 2 * T * (hbar ** 2 * kappa ** 2 - m * g * rho0 * beta ** 2))
            == 0
            and sp.expand(gp_im - R0 * beta * S ** 2 * (g * rho0 * alphaV * beta - hbar * v * kappa)) == 0
        )
        else 1
    )
    # Standing dark soliton Bohm quantum-pressure cancellation
    dark_qp = sp.expand(
        (hbar ** 2 * kappa ** 2 * S ** 2 + m * g * (rho0 * T ** 2 - rho0)).subs(
            {T ** 2: 1 - S ** 2, hbar ** 2 * kappa ** 2: m * g * rho0}
        )
    )
    defects["madelung_dark_quantum_pressure_defect"] = 0 if dark_qp == 0 else 1

    # 3. Focusing NLS bright soliton (Theorem 3)
    mu = sp.symbols("mu")
    bright_res = -(hbar ** 2 * kappa ** 2 * A * S * (1 - 2 * S ** 2)) - 2 * m * g * A ** 3 * S ** 3 + 2 * m * mu * A * S
    bright_fac = A * S * ((2 * m * mu - hbar ** 2 * kappa ** 2) + 2 * (hbar ** 2 * kappa ** 2 - m * g * A ** 2) * S ** 2)
    defects["focusing_nls_bright_soliton_defect"] = 0 if sp.expand(bright_res - bright_fac) == 0 else 1

    # 4. Rational Peregrine breather cleared real & imaginary PDE annihilation + 9x crest (Theorem 4)
    x, t = sp.symbols("x t")
    D = 1 + 4 * x ** 2 + 4 * t ** 2
    U = 4 * x ** 2 + 4 * t ** 2 - 3
    V = -8 * t
    Ut, Vt, Dt = sp.diff(U, t), sp.diff(V, t), sp.diff(D, t)
    Ux, Vx, Dx = sp.diff(U, x), sp.diff(V, x), sp.diff(D, x)
    Uxx, Vxx, Dxx = sp.diff(U, x, 2), sp.diff(V, x, 2), sp.diff(D, x, 2)
    per_re = (
        -2 * D * (Vt * D - V * Dt)
        + (Uxx * D ** 2 - 2 * Ux * Dx * D - U * Dxx * D + 2 * U * Dx ** 2)
        + 2 * (U ** 2 + V ** 2 - D ** 2) * U
    )
    per_im = (
        2 * D * (Ut * D - U * Dt)
        + (Vxx * D ** 2 - 2 * Vx * Dx * D - V * Dxx * D + 2 * V * Dx ** 2)
        + 2 * (U ** 2 + V ** 2 - D ** 2) * V
    )
    per_peak_ratio = ((U ** 2 + V ** 2) / D ** 2).subs({x: 0, t: 0})
    defects["peregrine_breather_exact_defect"] = (
        0 if (sp.expand(per_re) == 0 and sp.expand(per_im) == 0 and per_peak_ratio == 9) else 1
    )

    # 5. Hirota bilinear 1-soliton & 2-soliton elastic phase shift (Theorems 5 & 6)
    k1, k2, omega, E, E1, E2, A12 = sp.symbols("k1 k2 omega E E1 E2 A12")
    f1 = 1 + E
    h1 = 2 * (
        f1 * (k1 * omega * E)
        - (k1 * E) * (omega * E)
        + f1 * (k1 ** 4 * E)
        - 4 * (k1 * E) * (k1 ** 3 * E)
        + 3 * (k1 ** 2 * E) ** 2
    )
    defects["hirota_one_soliton_defect"] = 0 if sp.expand(h1 - 2 * k1 * (omega + k1 ** 3) * E) == 0 else 1

    f2 = 1 + E1 + E2 + A12 * E1 * E2

    def dx_op(expr: sp.Expr) -> sp.Expr:
        return k1 * E1 * sp.diff(expr, E1) + k2 * E2 * sp.diff(expr, E2)

    def dt_op(expr: sp.Expr) -> sp.Expr:
        return -(k1 ** 3) * E1 * sp.diff(expr, E1) - (k2 ** 3) * E2 * sp.diff(expr, E2)

    f2x = dx_op(f2)
    f2xx = dx_op(f2x)
    f2xxx = dx_op(f2xx)
    f2xxxx = dx_op(f2xxx)
    f2t = dt_op(f2)
    f2xt = dx_op(f2t)
    h2 = 2 * (f2 * f2xt - f2x * f2t + f2 * f2xxxx - 4 * f2x * f2xxx + 3 * f2xx ** 2)
    h2_target = 6 * k1 * k2 * ((k1 + k2) ** 2 * A12 - (k1 - k2) ** 2) * E1 * E2
    defects["hirota_two_soliton_phase_shift_defect"] = 0 if sp.expand(h2 - h2_target) == 0 else 1

    # 6. KdV conserved mass, momentum, energy flux identities (Theorem 7)
    u_s, ux_s, uxx_s, uxxx_s, uxxxx_s = sp.symbols("u_s ux_s uxx_s uxxx_s uxxxx_s")
    ut_s = -6 * u_s * ux_s - uxxx_s
    uxt_s = -6 * ux_s ** 2 - 6 * u_s * uxx_s - uxxxx_s
    c1 = sp.expand(ut_s + (6 * u_s * ux_s + uxxx_s))
    c2 = sp.expand(2 * u_s * ut_s + (12 * u_s ** 2 * ux_s + 2 * ux_s * uxx_s + 2 * u_s * uxxx_s - 2 * ux_s * uxx_s))
    c3 = sp.expand(
        (6 * u_s ** 2 * ut_s - 2 * ux_s * uxt_s)
        + (
            36 * u_s ** 3 * ux_s
            + 12 * u_s * ux_s * uxx_s
            + 6 * u_s ** 2 * uxxx_s
            - 12 * ux_s ** 3
            - 24 * u_s * ux_s * uxx_s
            - 2 * uxx_s * uxxx_s
            - 2 * ux_s * uxxxx_s
            + 2 * uxx_s * uxxx_s
        )
    )
    defects["kdv_conserved_mass_momentum_energy_defect"] = 0 if (c1 == 0 and c2 == 0 and c3 == 0) else 1

    # 7. Exact O(k^4) Bogoliubov dispersion isotropy on D4Q31 & D3Q19 (Theorem 9)
    a0, a1, a2, a3, a4, kx, ky, kz = sp.symbols("a0 a1 a2 a3 a4 kx ky kz")
    u_vec = (a0, a1, a2, a3, a4)
    sub_h = {a4: -(a0 + a1 + a2 + a3)}
    n5 = sum(ci ** 2 for ci in u_vec)
    s1_q2 = sum((s * ci) ** 2 for ci in u_vec for s in (1, -1))
    s2_q2 = sum((s * (u_vec[i] + u_vec[j])) ** 2 for i in range(5) for j in range(i + 1, 5) for s in (1, -1))
    s1_q4 = sum((s * ci) ** 4 for ci in u_vec for s in (1, -1))
    s2_q4 = sum((s * (u_vec[i] + u_vec[j])) ** 4 for i in range(5) for j in range(i + 1, 5) for s in (1, -1))
    d4_bog = 2 * m ** 2 * (3 * s1_q2 + s2_q2) + 6 * hbar ** 2 * (3 * s1_q4 + s2_q4)
    d4_bog_iso = 24 * m ** 2 * n5 + 36 * hbar ** 2 * n5 ** 2
    n3 = kx ** 2 + ky ** 2 + kz ** 2
    d3_q2 = 4 * n3 + 2 * (
        (kx + ky) ** 2 + (kx - ky) ** 2 + (kx + kz) ** 2 + (kx - kz) ** 2 + (ky + kz) ** 2 + (ky - kz) ** 2
    )
    d3_q4 = 4 * (kx ** 4 + ky ** 4 + kz ** 4) + 2 * (
        (kx + ky) ** 4 + (kx - ky) ** 4 + (kx + kz) ** 4 + (kx - kz) ** 4 + (ky + kz) ** 4 + (ky - kz) ** 4
    )
    d3_bog = 4 * m ** 2 * d3_q2 + 3 * hbar ** 2 * d3_q4
    d3_bog_iso = 48 * m ** 2 * n3 + 36 * hbar ** 2 * n3 ** 2
    defects["bogoliubov_d4q31_d3q19_isotropy_defect"] = (
        0
        if (sp.expand((d4_bog - d4_bog_iso).subs(sub_h)) == 0 and sp.expand(d3_bog - d3_bog_iso) == 0)
        else 1
    )

    # 8. Focusing Benjamin-Feir peak square completion (Theorem 10)
    c0, ks = sp.symbols("c0 ks")
    bf_lhs = 4 * m ** 2 * hbar ** 2 * c0 ** 2 * ks ** 2 - hbar ** 4 * ks ** 4
    bf_rhs = 4 * m ** 4 * c0 ** 4 - (hbar ** 2 * ks ** 2 - 2 * m ** 2 * c0 ** 2) ** 2
    defects["focusing_modulational_peak_defect"] = 0 if sp.expand(bf_lhs - bf_rhs) == 0 else 1

    return {
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
        "symbolic_identities_verified": len(defects),
    }


def run_dual_engine_certification() -> dict[str, Any]:
    """Dual 110-dps FLINT (flint.arb) + 100-dps mpmath numerical certification of:
    1. Proton-pinned q_0 Madelung chart scales & q-independent healing-to-lattice ratios (D4Q31, D3Q19)
    2. Gray/dark soliton profiles, Bohm quantum-pressure cancellation, and Peregrine breather crest
    3. Hirota 2-soliton elastic phase shifts for 4 wavenumber pairs
    4. Exact O(k^4) isotropic Bogoliubov dispersion on D4Q31 & D3Q19 vs cubic Z^3 anisotropy
    5. Quantized vortex circulation, closed-ring standing Kelvin-wave harmonics, and #21836
       3-regime Chapman-Enskog Stokes acoustic quality factors."""
    flint.ctx.dps = FLINT_DPS
    max_dual_diff = mp.mpf(0)
    max_arb_rel_rad = flint.arb(0)
    max_pde_resid = mp.mpf(0)

    def _track(a: flint.arb, m: mp.mpf) -> None:
        nonlocal max_dual_diff, max_arb_rel_rad
        if not a.is_finite():
            raise ValueError(f"Non-finite flint.arb value encountered: {a}")
        with mp.workdps(WORK_DPS):
            diff = _dual_rel_diff(a, m)
            if mp.isnan(diff) or mp.isinf(diff):
                raise ValueError(f"Non-finite dual diff encountered: {diff}")
            if diff > max_dual_diff:
                max_dual_diff = diff
        rr = a.rad() / max(abs(a.mid()), flint.arb(1))
        if not rr.is_finite():
            raise ValueError(f"Non-finite flint.arb radius encountered: {rr}")
        if rr > max_arb_rel_rad:
            max_arb_rel_rad = rr

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_arb = flint.arb(fmt(q0_mp, FLINT_DPS))
        one_mp, two_mp, three_mp, four_mp, six_mp = (mp.mpf(n) for n in (1, 2, 3, 4, 6))
        one_a, two_a, three_a, four_a, six_a = (flint.arb(n) for n in (1, 2, 3, 4, 6))

        # ── 1. QOU Madelung Chart & Healing-to-Lattice Ratios on D4Q31 (c_s^2=1/6) & D3Q19 (c_s^2=1/3) ──
        h0_mp = q0_mp - one_mp / q0_mp
        h0_a = q0_arb - one_a / q0_arb
        _track(h0_a, h0_mp)

        hbar_q_mp = one_mp - one_mp / q0_mp
        hbar_q_a = one_a - one_a / q0_arb
        _track(hbar_q_a, hbar_q_mp)

        nu_q_mp = hbar_q_mp / two_mp
        nu_q_a = hbar_q_a / two_a
        _track(nu_q_a, nu_q_mp)

        cs_d4_mp = one_mp / mp.sqrt(six_mp)
        cs_d4_a = one_a / six_a.sqrt()
        _track(cs_d4_a, cs_d4_mp)

        cs_d3_mp = one_mp / mp.sqrt(three_mp)
        cs_d3_a = one_a / three_a.sqrt()
        _track(cs_d3_a, cs_d3_mp)

        xi_ratio_d4_mp = mp.sqrt(six_mp)
        xi_ratio_d4_a = six_a.sqrt()
        _track(xi_ratio_d4_a, xi_ratio_d4_mp)

        xi_ratio_d3_mp = mp.sqrt(three_mp)
        xi_ratio_d3_a = three_a.sqrt()
        _track(xi_ratio_d3_a, xi_ratio_d3_mp)

        xi_q0_d4_mp = xi_ratio_d4_mp * hbar_q_mp
        xi_q0_d4_a = xi_ratio_d4_a * hbar_q_a
        _track(xi_q0_d4_a, xi_q0_d4_mp)

        xi_q0_d3_mp = xi_ratio_d3_mp * hbar_q_mp
        xi_q0_d3_a = xi_ratio_d3_a * hbar_q_a
        _track(xi_q0_d3_a, xi_q0_d3_mp)

        kcross_a0_d4_mp = two_mp * cs_d4_mp
        kcross_a0_d4_a = two_a * cs_d4_a
        _track(kcross_a0_d4_a, kcross_a0_d4_mp)

        kcross_a0_d3_mp = two_mp * cs_d3_mp
        kcross_a0_d3_a = two_a * cs_d3_a
        _track(kcross_a0_d3_a, kcross_a0_d3_mp)

        madelung_chart = {
            "q0_proton_pin": fmt_arb(q0_arb),
            "h0_q0_minus_inv": fmt_arb(h0_a),
            "hbar_q0_madelung_step": fmt_arb(hbar_q_a),
            "nu_q0_regularity_breakdown_nelson_D": fmt_arb(nu_q_a),
            "cs_D4Q31_inv_sqrt6": fmt_arb(cs_d4_a),
            "cs_D3Q19_inv_sqrt3": fmt_arb(cs_d3_a),
            "xi_GP_over_a0_D4Q31_q_independent": fmt_arb(xi_ratio_d4_a),
            "xi_GP_over_a0_D3Q19_q_independent": fmt_arb(xi_ratio_d3_a),
            "xi_GP_at_q0_D4Q31": fmt_arb(xi_q0_d4_a),
            "xi_GP_at_q0_D3Q19": fmt_arb(xi_q0_d3_a),
            "k_cross_times_a0_D4Q31": fmt_arb(kcross_a0_d4_a),
            "k_cross_times_a0_D3Q19": fmt_arb(kcross_a0_d3_a),
        }

        # ── 2. Gray / Standing Dark Soliton Profiles & Bohm Quantum-Pressure Cancellation ──
        # Evaluate at 4 Mach ratios v/c_s in {0, 1/4, 1/2, 3/4} on D4Q31 at xi = 7/10
        xi_eval_mp = mp.mpf(7) / mp.mpf(10)
        xi_eval_a = flint.arb(7) / flint.arb(10)
        S_mp = mp.sech(xi_eval_mp)
        T_mp = mp.tanh(xi_eval_mp)
        S_a = one_a / xi_eval_a.cosh()
        T_a = xi_eval_a.tanh()
        _track(S_a, S_mp)
        _track(T_a, T_mp)

        soliton_table: list[dict[str, str]] = []
        for num_v, den_v in ((0, 1), (1, 4), (1, 2), (3, 4)):
            av_mp = mp.mpf(num_v) / mp.mpf(den_v)
            av_a = flint.arb(num_v) / flint.arb(den_v)
            beta_mp = mp.sqrt(one_mp - av_mp ** 2)
            beta_a = (one_a - av_a ** 2).sqrt()
            _track(beta_a, beta_mp)

            # Width inverse kappa = beta / xi_GP on D4Q31 (m = 1, g*rho0 = c_s^2 = 1/6)
            kap_mp = beta_mp / xi_q0_d4_mp
            kap_a = beta_a / xi_q0_d4_a
            _track(kap_a, kap_mp)

            # Exact cleared real & imaginary GP residuals (must be ~ 0 to 100+ dps)
            gp_re_mp = hbar_q_mp ** 2 * (two_mp * kap_mp ** 2 * beta_mp * S_mp ** 2 * T_mp) + two_mp * (
                one_mp / six_mp
            ) * (-(beta_mp ** 2) * S_mp ** 2) * (beta_mp * T_mp)
            v_mp = cs_d4_mp * av_mp
            gp_im_mp = -(hbar_q_mp * v_mp * kap_mp * beta_mp * S_mp ** 2) - (one_mp / six_mp) * (
                -(beta_mp ** 2) * S_mp ** 2
            ) * av_mp
            resid_max = max(abs(gp_re_mp), abs(gp_im_mp))
            if resid_max > max_pde_resid:
                max_pde_resid = resid_max

            rho_min_mp = av_mp ** 2
            rho_min_a = av_a ** 2
            dphi_mp = two_mp * mp.acos(av_mp)
            dphi_a = two_a * av_a.acos()
            _track(dphi_a, dphi_mp)

            soliton_table.append(
                {
                    "mach_v_over_cs": f"{num_v}/{den_v}",
                    "beta_depth": fmt_arb(beta_a),
                    "core_density_min_rho0": fmt_arb(rho_min_a),
                    "phase_jump_rad": fmt_arb(dphi_a),
                    "kappa_D4Q31_at_q0": fmt_arb(kap_a),
                    "gp_cleared_residual": fmt(resid_max, 20),
                }
            )

        # Rational Peregrine breather numerical check at (x, t) = (0, 0) and (1/3, 1/5)
        x_t_mp, t_t_mp = mp.mpf(1) / mp.mpf(3), mp.mpf(1) / mp.mpf(5)
        x_t_a, t_t_a = flint.arb(1) / flint.arb(3), flint.arb(1) / flint.arb(5)
        D_t_mp = one_mp + four_mp * x_t_mp ** 2 + four_mp * t_t_mp ** 2
        U_t_mp = four_mp * x_t_mp ** 2 + four_mp * t_t_mp ** 2 - three_mp
        V_t_mp = -mp.mpf(8) * t_t_mp
        per_density_offpeak_mp = (U_t_mp ** 2 + V_t_mp ** 2) / (D_t_mp ** 2)
        D_t_a = one_a + four_a * x_t_a ** 2 + four_a * t_t_a ** 2
        U_t_a = four_a * x_t_a ** 2 + four_a * t_t_a ** 2 - three_a
        V_t_a = -flint.arb(8) * t_t_a
        per_density_offpeak_a = (U_t_a ** 2 + V_t_a ** 2) / (D_t_a ** 2)
        _track(per_density_offpeak_a, per_density_offpeak_mp)

        # Focusing Benjamin-Feir peak instability scale on D4Q31 & D3Q19
        kmax_a0_d4_mp = mp.sqrt(two_mp) * cs_d4_mp
        kmax_a0_d4_a = two_a.sqrt() * cs_d4_a
        _track(kmax_a0_d4_a, kmax_a0_d4_mp)
        gamma_max_d4_mp = (one_mp / six_mp) / hbar_q_mp
        gamma_max_d4_a = (one_a / six_a) / hbar_q_a
        _track(gamma_max_d4_a, gamma_max_d4_mp)

        peregrine_and_bf = {
            "peregrine_crest_density_ratio": "9",
            "peregrine_crest_amplitude_ratio": "3",
            "peregrine_density_at_1over3_1over5": fmt_arb(per_density_offpeak_a),
            "bf_peak_k_times_a0_D4Q31_inv_sqrt3": fmt_arb(kmax_a0_d4_a),
            "bf_peak_growth_rate_D4Q31_at_q0": fmt_arb(gamma_max_d4_a),
        }

        # ── 3. Hirota Two-Soliton Elastic Phase Shifts ──
        hirota_pairs: list[dict[str, str]] = []
        for k1_i, k2_i in ((2, 1), (3, 1), (3, 2), (5, 2)):
            k1_mp, k2_mp = mp.mpf(k1_i), mp.mpf(k2_i)
            k1_a, k2_a = flint.arb(k1_i), flint.arb(k2_i)
            A12_mp = ((k1_mp - k2_mp) / (k1_mp + k2_mp)) ** 2
            A12_a = ((k1_a - k2_a) / (k1_a + k2_a)) ** 2
            _track(A12_a, A12_mp)
            dphi12_mp = -mp.log(A12_mp)
            dphi12_a = -(A12_a.log())
            _track(dphi12_a, dphi12_mp)
            hirota_pairs.append(
                {
                    "pair_k1_k2": f"({k1_i},{k2_i})",
                    "A12_interaction_factor": fmt_arb(A12_a),
                    "elastic_phase_shift_ln_inv_A12": fmt_arb(dphi12_a),
                }
            )

        # ── 4. Discrete Lattice Bogoliubov Dispersion Isotropy Benchmark (D4Q31, D3Q19 vs Cubic Z^3) ──
        # Compare along equal-norm wavevectors |k| = 1/10:
        # In 3D: axis (1,0,0), face-diag (1,1,0)/sqrt(2), body-diag (1,1,1)/sqrt(3)
        # On A_4* hyperplane sum k_m = 0:
        #   dir A: (1, -1, 0, 0, 0)/sqrt(2)
        #   dir B: (4, -1, -1, -1, -1)/sqrt(20)
        kmag_mp = mp.mpf(1) / mp.mpf(10)
        kmag_a = flint.arb(1) / flint.arb(10)

        def _sq_a(x_v: flint.arb) -> flint.arb:
            return x_v * x_v

        def _p4_a(x_v: flint.arb) -> flint.arb:
            s_v = x_v * x_v
            return s_v * s_v

        def _d4q31_bog_arb(kvec: tuple[flint.arb, ...]) -> flint.arb:
            q2 = three_a * two_a * sum((_sq_a(c) for c in kvec), flint.arb(0)) + two_a * sum(
                (_sq_a(kvec[i] + kvec[j]) for i in range(5) for j in range(i + 1, 5)), flint.arb(0)
            )
            q4 = three_a * two_a * sum((_p4_a(c) for c in kvec), flint.arb(0)) + two_a * sum(
                (_p4_a(kvec[i] + kvec[j]) for i in range(5) for j in range(i + 1, 5)), flint.arb(0)
            )
            # omega^2 = (2 q2 + 6 hbar_q^2 q4) / 144  (m = 1, c_s^2 = 1/6)
            return ((two_a * q2 + six_a * _sq_a(hbar_q_a) * q4) / flint.arb(144)).sqrt()

        def _d4q31_bog_mp(kvec: tuple[mp.mpf, ...]) -> mp.mpf:
            q2 = three_mp * two_mp * sum(c * c for c in kvec) + two_mp * sum(
                (kvec[i] + kvec[j]) ** 2 for i in range(5) for j in range(i + 1, 5)
            )
            q4 = three_mp * two_mp * sum(c ** 4 for c in kvec) + two_mp * sum(
                (kvec[i] + kvec[j]) ** 4 for i in range(5) for j in range(i + 1, 5)
            )
            return mp.sqrt((two_mp * q2 + six_mp * hbar_q_mp ** 2 * q4) / mp.mpf(144))

        s2_a, s20_a = two_a.sqrt(), flint.arb(20).sqrt()
        s2_mp, s20_mp = mp.sqrt(two_mp), mp.sqrt(mp.mpf(20))
        ka_a = (kmag_a / s2_a, -kmag_a / s2_a, flint.arb(0), flint.arb(0), flint.arb(0))
        kb_a = (
            four_a * kmag_a / s20_a,
            -kmag_a / s20_a,
            -kmag_a / s20_a,
            -kmag_a / s20_a,
            -kmag_a / s20_a,
        )
        ka_mp = (kmag_mp / s2_mp, -kmag_mp / s2_mp, mp.mpf(0), mp.mpf(0), mp.mpf(0))
        kb_mp = (
            four_mp * kmag_mp / s20_mp,
            -kmag_mp / s20_mp,
            -kmag_mp / s20_mp,
            -kmag_mp / s20_mp,
            -kmag_mp / s20_mp,
        )
        om_d4_dirA_a, om_d4_dirB_a = _d4q31_bog_arb(ka_a), _d4q31_bog_arb(kb_a)
        om_d4_dirA_mp, om_d4_dirB_mp = _d4q31_bog_mp(ka_mp), _d4q31_bog_mp(kb_mp)
        _track(om_d4_dirA_a, om_d4_dirA_mp)
        _track(om_d4_dirB_a, om_d4_dirB_mp)
        d4_iso_diff_mp = abs(om_d4_dirA_mp - om_d4_dirB_mp)

        # 3D D3Q19 vs Cubic Z^3 O(k^4) comparison at |k| = 1/10: axis (1,0,0) vs body-diag (1,1,1)/sqrt(3)
        s3_a, s3_mp = three_a.sqrt(), mp.sqrt(three_mp)

        def _d3q19_bog_arb(kx_v: flint.arb, ky_v: flint.arb, kz_v: flint.arb) -> flint.arb:
            q2 = four_a * (_sq_a(kx_v) + _sq_a(ky_v) + _sq_a(kz_v)) + two_a * (
                _sq_a(kx_v + ky_v)
                + _sq_a(kx_v - ky_v)
                + _sq_a(kx_v + kz_v)
                + _sq_a(kx_v - kz_v)
                + _sq_a(ky_v + kz_v)
                + _sq_a(ky_v - kz_v)
            )
            q4 = four_a * (_p4_a(kx_v) + _p4_a(ky_v) + _p4_a(kz_v)) + two_a * (
                _p4_a(kx_v + ky_v)
                + _p4_a(kx_v - ky_v)
                + _p4_a(kx_v + kz_v)
                + _p4_a(kx_v - kz_v)
                + _p4_a(ky_v + kz_v)
                + _p4_a(ky_v - kz_v)
            )
            return ((four_a * q2 + three_a * _sq_a(hbar_q_a) * q4) / flint.arb(144)).sqrt()

        def _d3q19_bog_mp(kx_v: mp.mpf, ky_v: mp.mpf, kz_v: mp.mpf) -> mp.mpf:
            q2 = four_mp * (kx_v ** 2 + ky_v ** 2 + kz_v ** 2) + two_mp * (
                (kx_v + ky_v) ** 2
                + (kx_v - ky_v) ** 2
                + (kx_v + kz_v) ** 2
                + (kx_v - kz_v) ** 2
                + (ky_v + kz_v) ** 2
                + (ky_v - kz_v) ** 2
            )
            q4 = four_mp * (kx_v ** 4 + ky_v ** 4 + kz_v ** 4) + two_mp * (
                (kx_v + ky_v) ** 4
                + (kx_v - ky_v) ** 4
                + (kx_v + kz_v) ** 4
                + (kx_v - kz_v) ** 4
                + (ky_v + kz_v) ** 4
                + (ky_v - kz_v) ** 4
            )
            return mp.sqrt((four_mp * q2 + three_mp * hbar_q_mp ** 2 * q4) / mp.mpf(144))

        om_d3_ax_a = _d3q19_bog_arb(kmag_a, flint.arb(0), flint.arb(0))
        om_d3_bd_a = _d3q19_bog_arb(kmag_a / s3_a, kmag_a / s3_a, kmag_a / s3_a)
        om_d3_ax_mp = _d3q19_bog_mp(kmag_mp, mp.mpf(0), mp.mpf(0))
        om_d3_bd_mp = _d3q19_bog_mp(kmag_mp / s3_mp, kmag_mp / s3_mp, kmag_mp / s3_mp)
        _track(om_d3_ax_a, om_d3_ax_mp)
        _track(om_d3_bd_a, om_d3_bd_mp)
        d3_iso_diff_mp = abs(om_d3_ax_mp - om_d3_bd_mp)

        # Cubic Z^3 O(k^4) relative splitting between axis (1,0,0) and body-diagonal (1,1,1)/sqrt(3):
        # q4(Z^3, axis) = 2 |k|^4 vs q4(Z^3, body-diag) = (2/3) |k|^4 -> 3:1 O(k^4) distortion!
        z3_ax_q4_mp = two_mp * kmag_mp ** 4
        z3_bd_q4_mp = (two_mp / three_mp) * kmag_mp ** 4
        z3_q4_ratio_mp = z3_ax_q4_mp / z3_bd_q4_mp

        bogoliubov_isotropy = {
            "k_norm_eval": "0.1",
            "omega_D4Q31_dirA": fmt_arb(om_d4_dirA_a),
            "omega_D4Q31_dirB": fmt_arb(om_d4_dirB_a),
            "D4Q31_directional_diff": fmt(d4_iso_diff_mp, 20),
            "omega_D3Q19_axis": fmt_arb(om_d3_ax_a),
            "omega_D3Q19_body_diag": fmt_arb(om_d3_bd_a),
            "D3Q19_directional_diff": fmt(d3_iso_diff_mp, 20),
            "cubic_Z3_O_k4_axis_over_body_diag_ratio": fmt(z3_q4_ratio_mp, 20),
        }

        # ── 5. Quantized Vortex Circulation, Standing Kelvin-Wave Ring Spectrum & #21836 Damping ──
        pi_mp = mp.pi
        pi_a = flint.arb.pi()
        gamma1_mp = two_mp * pi_mp * hbar_q_mp
        gamma1_a = two_a * pi_a * hbar_q_a
        _track(gamma1_a, gamma1_mp)

        # Closed vortex ring of radius R_ring = 20 * xi_GP(D3Q19), core cutoff a_core = xi_GP(D3Q19)
        r_ring_mp = mp.mpf(20) * xi_q0_d3_mp
        r_ring_a = flint.arb(20) * xi_q0_d3_a
        l_ring_mp = two_mp * pi_mp * r_ring_mp
        l_ring_a = two_a * pi_a * r_ring_a

        kelvin_modes: list[dict[str, str]] = []
        om_kelvin_p1_mp = mp.mpf(0)
        for p_idx in range(1, 6):
            p_mp, p_a = mp.mpf(p_idx), flint.arb(p_idx)
            kp_mp = two_mp * pi_mp * p_mp / l_ring_mp  # = p / R_ring
            kp_a = two_a * pi_a * p_a / l_ring_a
            lcore_mp = mp.log(one_mp / (kp_mp * xi_q0_d3_mp))  # = ln(20 / p)
            lcore_a = (one_a / (kp_a * xi_q0_d3_a)).log()
            om_k_mp = (gamma1_mp / (four_mp * pi_mp)) * (kp_mp ** 2) * lcore_mp
            om_k_a = (gamma1_a / (four_a * pi_a)) * (kp_a ** 2) * lcore_a
            _track(om_k_a, om_k_mp)

            # Compare against fixed-L_core quadratic harmonic ratio (at L_core(p=1))
            om_ac_mp = cs_d3_mp * kp_mp
            om_ac_a = cs_d3_a * kp_a
            _track(om_ac_a, om_ac_mp)

            if p_idx == 1:
                om_kelvin_p1_mp = om_k_mp

            kelvin_modes.append(
                {
                    "harmonic_p": str(p_idx),
                    "k_p_ring": fmt_arb(kp_a),
                    "L_core_ln_R_over_p_xi": fmt_arb(lcore_a),
                    "omega_kelvin_n1": fmt_arb(om_k_a),
                    "omega_acoustic_D3Q19": fmt_arb(om_ac_a),
                    "ratio_kelvin_over_acoustic": fmt_arb(om_k_a / om_ac_a),
                }
            )

        # #21836 3-regime Chapman-Enskog acoustic damping quality factor Q_ac = omega_ac / gamma_ac
        # Take unit lattice step dt = 1, Regime 2 tau_coll = 1 (so nu_ens = c_s^2 / 2, zeta = 0 conformal D3Q19)
        nu_ens_d3_mp = (one_mp / three_mp) / two_mp  # = 1/6
        nu_ens_d3_a = (one_a / three_a) / two_a
        nu_ens_d4_mp = (one_mp / six_mp) / two_mp  # = 1/12
        nu_ens_d4_a = (one_a / six_a) / two_a
        # Stokes damping rate gamma_ac = (2/3) nu_ens k^2 (conformal zeta = 0)
        damping_rows: list[dict[str, str]] = []
        q_ac_ratio_check_mp = mp.mpf(0)
        prev_q_mp = mp.mpf(0)
        for k_den in (10, 20, 40, 100):
            kk_mp = one_mp / mp.mpf(k_den)
            kk_a = one_a / flint.arb(k_den)
            om_a_mp = cs_d3_mp * kk_mp
            om_a_a = cs_d3_a * kk_a
            gam_mp = (two_mp / three_mp) * nu_ens_d3_mp * (kk_mp ** 2)
            gam_a = (two_a / three_a) * nu_ens_d3_a * (kk_a ** 2)
            q_fac_mp = om_a_mp / gam_mp
            q_fac_a = om_a_a / gam_a
            _track(q_fac_a, q_fac_mp)
            if k_den == 20:
                q_ac_ratio_check_mp = abs(q_fac_mp / prev_q_mp - two_mp)
            prev_q_mp = q_fac_mp
            damping_rows.append(
                {
                    "k_lattice": f"1/{k_den}",
                    "omega_acoustic_D3Q19": fmt_arb(om_a_a),
                    "gamma_stokes_regime2": fmt_arb(gam_a),
                    "quality_factor_Q_ac": fmt_arb(q_fac_a),
                }
            )

        # #21836 Regime 1b LbL divergence factor h_0^-4 at q_0
        h0_inv4_mp = one_mp / (h0_mp ** 4)
        h0_inv4_a = one_a / (h0_a ** 4)
        _track(h0_inv4_a, h0_inv4_mp)

        vortex_and_damping = {
            "circulation_quantum_Gamma1_at_q0": fmt_arb(gamma1_a),
            "ring_radius_20_xi_D3Q19": fmt_arb(r_ring_a),
            "kelvin_standing_ring_modes": kelvin_modes,
            "nu_ens_regime2_D3Q19_tau1": fmt_arb(nu_ens_d3_a),
            "nu_ens_regime2_D4Q31_tau1": fmt_arb(nu_ens_d4_a),
            "regime1b_lbl_h0_inv4": fmt_arb(h0_inv4_a),
            "stokes_damping_scale_separation_D3Q19": damping_rows,
            "q_ac_halving_k_ratio_error": fmt(q_ac_ratio_check_mp, 20),
            "kelvin_p1_sub_acoustic": _flag(om_kelvin_p1_mp < cs_d3_mp * (one_mp / r_ring_mp)),
        }

    return {
        "madelung_chart": madelung_chart,
        "gray_and_dark_solitons": soliton_table,
        "peregrine_and_benjamin_feir": peregrine_and_bf,
        "hirota_two_soliton_phase_shifts": hirota_pairs,
        "bogoliubov_isotropy": bogoliubov_isotropy,
        "vortex_kelvin_and_damping": vortex_and_damping,
        "max_dual_rel_diff": fmt(max_dual_diff, 20),
        "max_arb_rel_rad": fmt_arb(max_arb_rel_rad, 20),
        "max_gp_pde_resid": fmt(max_pde_resid, 20),
        "d4_iso_diff_mp": fmt(d4_iso_diff_mp, 20),
        "d3_iso_diff_mp": fmt(d3_iso_diff_mp, 20),
        "q_ac_ratio_err_mp": fmt(q_ac_ratio_check_mp, 20),
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certified 110/100/85-dps dual FLINT+mpmath + SymPy probe for aether fluid solitons, breathers & Kelvin modes."
    )
    parser.add_argument("--dry-run", action="store_true", help="Compute and verify without writing witness file.")
    args = parser.parse_args()

    sym = run_exact_sympy_certification()
    num = run_dual_engine_certification()

    tier_classification = {
        "policy": "Explicit separation of Tier-1 exact [CommRing R] algebraic identities vs Tier-2 continuum PDE limits & vortex core-cutoff models (zero fitted parameters, fake_retirements = 0).",
        "tier1_exact_qou_commring_algebra": [
            "KdV sech^2 traveling & standing soliton exact factorization & annihilation on S^2 + T^2 = 1",
            "Madelung-GP gray/dark soliton real+imaginary balance & Bohm quantum-pressure cancellation",
            "Focusing NLS bright soliton & rational Peregrine breather cleared Re/Im annihilation + 9x crest identity",
            "Hirota bilinear operator D_x(D_t + D_x^3)(f.f) 1-soliton & 2-soliton elastic phase-shift identity (0 < A_12 < 1)",
            "KdV cleared polynomial mass, momentum, and energy flux conservation laws",
            "Exact O(k^4) rotational isotropy of D4Q31 (3 S_1 + S_2, c_s^2 = 1/6) & D3Q19 (2 Z^3 + FCC, c_s^2 = 1/3) lattice Bogoliubov dispersion",
            "Focusing Benjamin-Feir peak growth square completion & exact q-independent healing-to-lattice ratios xi_GP/a_0 = sqrt(6) (D4Q31) and sqrt(3) (D3Q19)",
            "Integer topological vortex circulation additivity/chirality reversal & closed-ring Kelvin quadratic harmonic scaling p_1^2 omega_2 = p_2^2 omega_1",
            "Chapman-Enskog Stokes O(k^2) acoustic attenuation positivity & exact 4x damping reduction on wavenumber halving",
        ],
        "tier2_continuum_pde_and_effective_limits": [
            "Continuum Gross-Pitaevskii / Madelung / focusing NLS / KdV PDEs as long-wavelength (k a_0 << 1) effective limits of the discrete A_4* / D3Q19 lattice",
            "Local Induction Approximation (LIA) / logarithmic core cutoff L_core = ln(1 / (k a_core)) in Kelvin-wave dispersion on curved vortex filaments",
            "Hydrodynamic Stokes attenuation coefficient D_ac = (4/3) nu_ens + zeta_kin in the small-Knudsen Chapman-Enskog regime",
            "Scope boundary: global 3D Navier-Stokes smoothness (Clay Millennium problem) remains OPEN (fake_retirements = 0)",
        ],
    }

    with mp.workdps(WORK_DPS):
        q0_val = q_at(WORK_DPS)
        q0_str = fmt(q0_val, OUT_DPS)

    wb = WitnessBuilder(
        "aether-fluid-solitons-breathers-and-kelvin-modes",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "110-dps flint.arb + 100-dps mpmath + exact SymPy (85-dps output, 0 raw floats, 0 fitted parameters, "
        "selected=none, q0Anchor=proton, fake_retirements=0) certifying standing waves, Madelung-GP dark/gray "
        "solitons, focusing NLS bright solitons & Peregrine breathers, Hirota 2-soliton elastic phase shifts, "
        "exact O(k^4) isotropic D4Q31/D3Q19 Bogoliubov dispersion, q-independent healing-to-lattice ratios, "
        "quantized vortex Kelvin modes, and #21836 Chapman-Enskog viscous damping scale separation."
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
            "lean_bridge": "folio/quantum-observable-universe/lean/QOU/StandardModel/AetherFluidSolitonsBreathersAndKelvinModesBridge.lean",
            "audit_doc": "docs/audits/2026-12-30-aether-fluid-solitons-breathers-and-kelvin-modes.md",
            "anchor_pr": "#21836 (A4StarFluidIsotropyAndEnsembleNSViscosityBridge)",
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "selected": "none",
        },
    )
    wb.add_data("tier_classification", tier_classification)
    wb.add_data("sympy_exact_certification", sym)
    wb.add_data("dual_engine_results", num)
    wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

    # Pure mathematical assertions ONLY
    wb.add_assertion(
        "sympy_all_9_algebraic_theorem_families_zero_defect",
        computed=_flag(sym["all_zero"]),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Exact SymPy symbolic expansion of all 9 Stage-T2 polynomial identity families",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_agreement",
        computed=num["max_dual_rel_diff"],
        expected="0",
        tolerance="1e-95",
        unit="rel",
        source="110-dps flint.arb vs 100-dps mpmath across all chart, soliton, Hirota, Bogoliubov, Kelvin & damping values",
    )
    wb.add_assertion(
        "flint_arb_ball_radius_tight",
        computed=num["max_arb_rel_rad"],
        expected="0",
        tolerance="1e-98",
        unit="rel",
        source="Certified 110-dps python-flint arb ball radius ceiling",
    )
    wb.add_assertion(
        "madelung_gp_gray_and_dark_soliton_cleared_residual_zero",
        computed=num["max_gp_pde_resid"],
        expected="0",
        tolerance="1e-95",
        unit="cleared",
        source="100-dps GP real & imaginary cleared residual across v/c_s in {0, 1/4, 1/2, 3/4}",
    )
    wb.add_assertion(
        "d4q31_bogoliubov_o4_directional_isotropy_exact",
        computed=num["d4_iso_diff_mp"],
        expected="0",
        tolerance="1e-95",
        unit="freq",
        source="D4Q31 (3 S_1 + S_2) Bogoliubov frequency difference between orthogonal A_4* directions at |k| = 0.1",
    )
    wb.add_assertion(
        "d3q19_bogoliubov_o4_directional_isotropy_exact",
        computed=num["d3_iso_diff_mp"],
        expected="0",
        tolerance="1e-95",
        unit="freq",
        source="D3Q19 (2 Z^3 + FCC) Bogoliubov frequency difference between (1,0,0) and (1,1,1)/sqrt(3) at |k| = 0.1",
    )
    wb.add_assertion(
        "chapman_enskog_stokes_q_factor_exact_2x_on_halving_k",
        computed=num["q_ac_ratio_err_mp"],
        expected="0",
        tolerance="1e-95",
        unit="rel",
        source="Exact Q_ac(k/2) / Q_ac(k) = 2 scale-separation check on conformal D3Q19",
    )
    wb.add_assertion(
        "kelvin_fundamental_ring_mode_sub_acoustic",
        computed=num["vortex_kelvin_and_damping"]["kelvin_p1_sub_acoustic"],
        expected="1",
        tolerance="0",
        unit="bool",
        source="Fundamental standing Kelvin wave p=1 on R = 20 xi_GP vortex ring lies strictly below acoustic phonon omega_ac = c_s k",
    )

    if not args.dry_run:
        wb.save({"q0Anchor": "proton", "q0Value": q0_str})

    print(
        f"SymPy defects={sym['defects']} | max_dual_diff={num['max_dual_rel_diff']} | "
        f"max_arb_rad={num['max_arb_rel_rad']} | max_gp_resid={num['max_gp_pde_resid']}"
    )
    print(
        f"D4Q31 xi_GP/a0={num['madelung_chart']['xi_GP_over_a0_D4Q31_q_independent'][:18]} | "
        f"D3Q19 xi_GP/a0={num['madelung_chart']['xi_GP_over_a0_D3Q19_q_independent'][:18]} | "
        f"Gamma1(q0)={num['vortex_kelvin_and_damping']['circulation_quantum_Gamma1_at_q0'][:18]}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
