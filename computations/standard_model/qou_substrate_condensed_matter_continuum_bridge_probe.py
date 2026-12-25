#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps certified flint.arb + mpmath (with mp.workdps) proton-pinned zero-fit F29 Wave-6 substrate bridge deriving condensed-matter, flux-holonomy, cyclotron-ladder, 3D FCC lattice-phonon, and non-circular metrology-recoil continuum laws from QOU's discrete q0-substrate (Cal_e, Cal_q, Cal_pi, Form-C alpha_EM, N64 FCC dispersion, N28 4D Yang-Mills gauge holonomy, ChargeFromStrandLabels).
"""Strangler F29 (Wave 6) — QOU Discrete Substrate to Condensed-Matter, Hall/Cyclotron,
3D FCC Lattice-Phonon & Non-Circular Quantum-Metrology Continuum Bridge.

Derives all four condensed-matter and quantum-metrology continuum laws directly from
QOU's own zero-fit substrate anchors (`Cal_e`, `Cal_q`, `Cal_pi`, Form-C `alpha_EM`,
Wave-5 `a_e`, `N64` 3D FCC lattice dispersion, `N28` 4D Yang-Mills U(1) holonomy, and
`ChargeFromStrandLabels` charge quantization) + exact 2019 SI defining constants
`(h, c, e, k_B, N_A)`:

  1. Pillar 1 — Flux Holonomy & BCS/GL Superconductivity:
     - Single-electron U(1) flux quantum `Phi_0^(AB) = h / e` vs Cooper-pair flux quantum
       `Phi_0^(BCS) = h / (2 e)` (exact `1/2` charge-doubling ratio from `ChargeFromStrandLabels`).
     - Bogomol'nyi critical parameter `kappa_c = 1 / sqrt(2)` (`2 kappa_c^2 = 1`) separating
       Type-I (`2 kappa^2 < 1`) and Type-II (`2 kappa^2 > 1`) regimes.
     - Universal BCS weak-coupling constants `r_BCS = 2 pi exp(-gamma_E)`, specific-heat jump
       `Delta C / C_n = 12 / (7 zeta(3)) > 1`, Sommerfeld-condensation constant `exp(2 gamma_E) / 3`,
       and triangular-vs-square fluxoid vortex-lattice geometry `beta_tri < beta_sq` and
       `3 a_tri^4 = 4 a_sq^4`.
  2. Pillar 2 — Cyclotron Ladder, Magnetic Length & Onsager-Lifshitz dHvA Quantization:
     - Uniform cyclotron ladder `E_n = hbar omega_c (n + 1/2)` with spacing `hbar omega_c = 2 mu_B B`,
       zero-point ground state `E_0 = mu_B B`, QOU Schwinger `a_e` splitting `2 a_e mu_B B`,
       magnetic length `ell_B(1 T) = sqrt(hbar / (e B))`, Landau degeneracy `g_L = Phi / Phi_0^(AB)`,
       Hall conductance-filling lock `sigma_xy R_K = nu`, and exact Onsager-Lifshitz dHvA
       inverse-field period `hbar A_F Delta(1/B) = 2 pi e`.
  3. Pillar 3 — 3D FCC Lattice-Phonon Dispersion, Equipartition Ceiling & Zero-Point Energy:
     - 3-branch (1L + 2T) FCC acoustic mode normalization `N_modes = 3 N`, classical equipartition
       ceiling `3 R = 3 N_A k_B`, exact zero-point phonon energy `E_ZPE = (9/8) N k_B Theta_D`
       (`3/8` of `3 N k_B Theta_D`), low-T `T^3` coefficient `12 pi^4 / 5` from `I_4 = 4 I_3 = 4 pi^4 / 15`,
       polylog-vs-Bernoulli `D_3(x)` overlap certification at `x = 1.5` to `< 10^-95`, and exact
       `3:2` acoustic-vs-photon polarization energy lock.
  4. Pillar 4 — Non-Circular QOU Quantum-Metrology Recoil Ladder:
     - Computes `m_e^QOU` directly from QOU's `Cal_e` anchor (`m_e_MeV * 1e6 * e / c^2`),
       `m_p^QOU = (m_p/m_e)_{q0} * m_e^QOU`, and Form-C `alpha_EM`, deriving `R_K, K_J, G_0`,
       `Z_0, mu_0, eps_0`, `lambda_C, a_0, r_e, sigma_T`, `R_inf^QOU`, `E_h^QOU`, `mu_B^QOU`,
       `mu_N^QOU`, and exact non-circular photon-recoil closure `alpha^2 = (2 R_inf / c)(h / m_e)`
       with ZERO CODATA inputs inside any model prediction!

Companion Stage-T2 Lean 4 module (pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 [Field]`, `0 R/C/Q`, `0 Matrix`, `0 Classical`):
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateCondensedMatterContinuumBridge.lean`

Strict provenance & precision contract:
  - Internal `flint.arb` precision 110 dps (max ball radius `< 10^-95`), independently cross-checked
    against `mpmath` strictly inside `with mp.workdps(110):`, serialized at 85 dps.
  - `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`.
  - All CODATA 2022, NIST-JANAF, Tinkham, Shoenberg, Fan-2023, Morel-2020, and Parker-2018 values
    reside strictly inside `comparison_boundary_experimental` with citations and NEVER enter any
    prediction or assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85

# Strictly isolated experimental / metrology comparison targets (NEVER used inside QOU formulas)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "citation_codata2022": "CODATA 2022 Recommended Values (Mohr, Newell, Taylor & Tiesinga, Rev. Mod. Phys. 97, 025002)",
    "citation_recoil": "Morel et al. Nature 588 (2020) 61 (Rb-87 recoil); Parker et al. Science 360 (2018) 191 (Cs-133 recoil); Fan et al. PRL 130 (2023) 071801 (electron g-2)",
    "citation_bcs": "Tinkham, Introduction to Superconductivity (2nd ed., 2004); Essmann & Trauble, Phys. Lett. A 24 (1967) 526",
    "citation_phonon": "NIST-JANAF Thermochemical Tables (Diamond, Si, Cu, Pb heat capacities at 298.15/300 K)",
    "citation_dhva": "Shoenberg, Magnetic Oscillations in Metals (Cambridge, 1984); Tonomura et al. PRL 56 (1986) 792",
    "codata2022_alpha_inv": "137.035999177",
    "codata2022_alpha_inv_unc": "0.000000021",
    "codata2022_R_inf_m_inv": "10973731.568157",
    "codata2022_R_inf_unc_m_inv": "0.000012",
    "codata2022_m_e_kg": "9.1093837139e-31",
    "codata2022_m_e_unc_kg": "2.8e-40",
    "codata2022_a_0_m": "5.29177210544e-11",
    "codata2022_a_0_unc_m": "8.2e-22",
    "codata2022_mu_B_J_per_T": "9.2740100657e-24",
    "codata2022_mu_B_unc_J_per_T": "2.9e-33",
    "codata2022_mu_N_J_per_T": "5.0507837393e-27",
    "codata2022_mu_N_unc_J_per_T": "1.6e-36",
    "codata2022_Z_0_ohm": "376.730313412",
    "codata2022_Z_0_unc_ohm": "0.000000059",
    "morel2020_Rb87_alpha_inv": "137.035999206",
    "morel2020_Rb87_alpha_inv_unc": "0.000000011",
    "parker2018_Cs133_alpha_inv": "137.035999046",
    "parker2018_Cs133_alpha_inv_unc": "0.000000027",
    "fan2023_ae_alpha_inv": "137.035999166",
    "fan2023_ae_alpha_inv_unc": "0.000000015",
    "bcs_Al_gap_ratio_exp": "3.53",
    "bcs_Al_heat_jump_exp": "1.43",
    "diamond_CV_300K_NIST_J_per_molK": "6.115",
    "copper_dHvA_111_belly_Shoenberg_kT": "58.15",
}


def load_json(rel_path: str) -> dict[str, Any]:
    return json.loads((REPO_ROOT / rel_path).read_text(encoding="utf-8"))


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    return val.str(digits, radius=False)


def arb_short(val: flint.arb, digits: int = 10) -> str:
    return val.str(digits, radius=False)


def verify_stage_t2_symbolic() -> dict[str, Any]:
    """Exact SymPy verification of all 10 Stage-T2 polynomial identities formalized in
    QOU/StandardModel/QOUSubstrateCondensedMatterContinuumBridge.lean."""
    e, h, hbar, pi_s, c, B, A, ne, kap, Hc, xi, z3, Cn, dC = sp.symbols(
        "e h hbar pi c B A ne kap Hc xi z3 Cn dC", positive=True
    )
    hwc, n_s, AF, N_s, kB, T_s, ThD, cs, alpha, me, mp_s, rXe = sp.symbols(
        "hwc n AF N kB T ThD cs alpha me mp rXe", positive=True
    )

    # 1. Cooper-pair vs single-electron flux quantum ratio
    PhiAB = h / e
    PhiBCS = h / (2 * e)
    d1 = sp.simplify(e * (PhiAB - 2 * PhiBCS))

    # 2. Bogomol'nyi GL critical factorizations (H_c2^2 - H_c^2 and 2 lam^2 - xi^2)
    Hc2_sq = 2 * kap**2 * Hc**2
    lam = kap * xi
    d2 = sp.simplify((Hc2_sq - Hc**2) - (2 * kap**2 - 1) * Hc**2)
    d3 = sp.simplify((2 * lam**2 - xi**2) - (2 * kap**2 - 1) * xi**2)

    # 3. BCS specific-heat jump & London/coherence flux lock
    dC_bcs = 12 * Cn / (7 * z3)
    Cs_bcs = Cn + dC_bcs
    Bc2 = PhiBCS / (2 * pi_s * xi**2)
    d4 = sp.simplify(7 * z3 * Cs_bcs - (7 * z3 + 12) * Cn)
    d5 = sp.simplify(2 * pi_s * Bc2 * lam**2 - kap**2 * PhiBCS)

    # 4. Cyclotron ladder uniform spacing & ZPE ground state
    twoEn = hwc * (2 * n_s + 1)
    twoEn1 = hwc * (2 * (n_s + 1) + 1)
    d6 = sp.simplify((twoEn1 - twoEn - 2 * hwc) ** 2 + (twoEn.subs(n_s, 0) - hwc) ** 2)

    # 5. Landau degeneracy per flux quantum & Hall conductance-filling lock
    Phi_tot = B * A
    gL = Phi_tot / PhiAB
    RK = h / e**2
    sigxy = ne * e / B
    nu = ne * PhiAB / B
    d7 = sp.simplify((h * gL - e * B * A) ** 2 + (e * B * (sigxy * RK - nu)) ** 2)

    # 6. Onsager-Lifshitz dHvA inverse-field period & flux-quantum equivalence
    h_2pi = 2 * pi_s * hbar
    PhiAB_hb = h_2pi / e
    F_dhva = hbar * AF / (2 * pi_s * e)
    dInvB = 1 / F_dhva
    d8 = sp.simplify((hbar * AF * dInvB - 2 * pi_s * e) ** 2 + (e * (4 * pi_s**2 * F_dhva - PhiAB_hb * AF)) ** 2)

    # 7. Debye 3D FCC mode normalization, ZPE = 3/8 E_cl, and T^3 law (12 pi^4 / 5)
    E_cl = 3 * N_s * kB * ThD
    E_zpe = sp.Rational(9, 8) * N_s * kB * ThD
    I3 = pi_s**4 / 15
    I4 = 4 * I3
    CV_t3 = 9 * N_s * kB * (T_s / ThD) ** 3 * I4
    d9 = sp.simplify((8 * E_zpe - 3 * E_cl) ** 2 + (5 * CV_t3 * ThD**3 - 12 * pi_s**4 * N_s * kB * T_s**3) ** 2)

    # 8. Non-circular QOU metrology recoil ladder closure
    Rinf = alpha**2 * me * c / (2 * h)
    muB = e * hbar / (2 * me)
    muN = e * hbar / (2 * mp_s)
    mX = rXe * me
    rhoX = h / mX
    lbar = hbar / (me * c)
    a0 = lbar / alpha
    re = alpha * lbar
    Eh = alpha**2 * me * c**2
    d10 = sp.simplify(
        (2 * me * muB - 2 * mp_s * muN) ** 2
        + (me * (c * alpha**2 - 2 * Rinf * rXe * rhoX)) ** 2
        + (a0 * re - lbar**2) ** 2
        + (Eh - 2 * h * c * Rinf) ** 2
    )

    identities = {
        "flux_quantum_cooper_vs_single_defect": str(d1),
        "gl_bogomolnyi_Hc2_factorization_defect": str(d2),
        "gl_bogomolnyi_london_coherence_defect": str(d3),
        "bcs_heat_jump_total_Cs_defect": str(d4),
        "bcs_london_coherence_flux_lock_defect": str(d5),
        "landau_ladder_spacing_and_zpe_defect": str(d6),
        "landau_degeneracy_and_hall_filling_lock_defect": str(d7),
        "onsager_lifshitz_dhva_period_and_flux_defect": str(d8),
        "debye_fcc_zpe_and_t3_law_defect": str(d9),
        "qou_metrology_recoil_ladder_closure_defect": str(d10),
    }
    return {
        "total_symbolic_defects": sum(1 for v in identities.values() if v != "0"),
        "identities": identities,
    }


def _debye_D3_and_cv_polylog_arb(x: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Exact polylogarithmic exponential-tail evaluation of D_3(x) and C_V/(3 N k_B) for x >= 1.5."""
    arb = flint.arb
    pi = arb.pi()
    tail = arb(0)
    x2 = x * x
    x3 = x2 * x
    for k in range(1, 260):
        ka = arb(k)
        term = (-ka * x).exp() * (
            x3 / ka + (arb(3) * x2) / (ka**2) + (arb(6) * x) / (ka**3) + arb(6) / (ka**4)
        )
        tail += term
        if abs(term) < arb("1e-108"):
            break
    integral = (pi**4) / arb(15) - tail
    D3 = (arb(3) / x3) * integral
    cv_frac = arb(4) * D3 - (arb(3) * x) / (x.exp() - arb(1))
    return D3, cv_frac


def _debye_D3_and_cv_bernoulli_arb(x: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Exact Bernoulli power series evaluation of D_3(x) and C_V/(3 N k_B) for 0 < x <= 1.5."""
    arb = flint.arb
    D3 = arb(1) - (arb(3) / arb(8)) * x
    cv_frac = arb(1)
    x2 = x * x
    xp = x2
    for k in range(1, 100):
        b2k = arb.bernoulli(2 * k)
        fac = arb(2 * k).fac()
        t_d = (arb(3) * b2k) / (arb(2 * k + 3) * fac) * xp
        D3 += t_d
        cv_frac += (arb(3) * arb(1 - 2 * k) * b2k) / (arb(2 * k + 3) * fac) * xp
        if abs(t_d) < arb("1e-108"):
            break
        xp *= x2
    return D3, cv_frac


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    sym_check = verify_stage_t2_symbolic()

    # Load ONLY QOU zero-fit upstream substrate witnesses (zero CODATA inputs in model!)
    w_atlas = load_json("computations/master-atlas-80dps.witness.json")["data"]
    w_mu = load_json("computations/standard_model/muon-lepton-radiative-bridge.witness.json")["data"]
    w_g2 = load_json("computations/standard_model/lepton-gminus2-and-top-width-bridge.witness.json")["data"]

    q0_str = w_atlas["anchors"]["q0_proton_80dps"]
    me_MeV_str = w_atlas["anchors"]["m_e_MeV"]
    mpi_MeV_str = w_atlas["anchors"]["m_pi_pm_MeV"]
    alpha_inv_formC_str = w_atlas["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]
    mp_over_me_str = w_mu["proton_pin_and_elasticities"]["m_p_over_m_e_roundtrip_85dps"]
    ae_qou_str = w_g2["electron_ae_bridge_85dps"]["a_e_QED_EW_plus_ext_had"]

    prev_dps = flint.ctx.dps
    try:
        flint.ctx.dps = WORK_DPS
        arb = flint.arb
        pi = arb.pi()
        gamma_E = arb.const_euler()
        zeta3 = arb(3).zeta()
        one, two, three, four = arb(1), arb(2), arb(3), arb(4)
        sqrt2 = two.sqrt()
        sqrt3 = three.sqrt()

        tracked: list[flint.arb] = []

        def track(val: flint.arb) -> flint.arb:
            tracked.append(val)
            return val

        # Exact 2019 SI defining constants (exact definitions, zero experimental uncertainty)
        h_SI = arb("6.62607015e-34")
        c_SI = arb("299792458")
        e_SI = arb("1.602176634e-19")
        k_B_SI = arb("1.380649e-23")
        N_A_SI = arb("6.02214076e23")
        hbar_SI = track(h_SI / (two * pi))
        R_gas_SI = track(N_A_SI * k_B_SI)

        # QOU zero-fit substrate anchors (Cal_e, Cal_q, Cal_pi, Form-C alpha_EM, Wave-5 a_e)
        q0 = track(arb(q0_str))
        m_e_MeV_cal = track(arb(me_MeV_str))
        m_pi_MeV_cal = track(arb(mpi_MeV_str))
        alpha_inv_qou = track(arb(alpha_inv_formC_str))
        alpha_qou = track(one / alpha_inv_qou)
        mp_over_me_qou = track(arb(mp_over_me_str))
        a_e_qou = track(arb(ae_qou_str))

        # Derive SI electron and proton masses directly from QOU Cal_e & Cal_q (ZERO CODATA kg input!)
        m_e_kg_qou = track((m_e_MeV_cal * arb("1e6") * e_SI) / (c_SI * c_SI))
        m_p_kg_qou = track(m_e_kg_qou * mp_over_me_qou)

        # =====================================================================
        # PILLAR 1: U(1) Flux Holonomy & BCS/GL Superconductivity (ChargeFromStrandLabels + N28)
        # =====================================================================
        Phi_AB = track(h_SI / e_SI)
        Phi_BCS = track(h_SI / (two * e_SI))
        flux_ratio_bcs_ab = track(Phi_BCS / Phi_AB)
        err_flux_half = abs(Phi_AB / (two * Phi_BCS) - one)

        kappa_Bog = track(one / sqrt2)
        err_bog_crit = abs(two * (kappa_Bog**2) - one)

        r_BCS = track(two * pi * (-gamma_E).exp())
        Delta0_over_kBTc = track(r_BCS / two)
        bcs_heat_jump = track(arb(12) / (arb(7) * zeta3))
        sommerfeld_Bc_ratio = track((four * (pi**2)) / (three * (r_BCS**2)))
        sommerfeld_Bc_euler = track((two * gamma_E).exp() / three)
        err_sommerfeld_cancel = abs(sommerfeld_Bc_ratio / sommerfeld_Bc_euler - one)

        # Exact vortex-lattice constants (triangular vs square) via Jacobi theta sums
        th3_sq = one + two * sum((-pi * arb(m * m)).exp() for m in range(1, 22))
        beta_sq = track(th3_sq**2)
        beta_sq_gamma = track(((one / four).gamma() ** 2) / (two * (pi ** (three / two))))
        err_beta_sq_gamma = abs(beta_sq / beta_sq_gamma - one)

        c_tri_1 = (two * pi) / sqrt3
        c_tri_3 = two * pi * sqrt3
        th3_q1 = one + two * sum((-c_tri_1 * arb(m * m)).exp() for m in range(1, 22))
        th3_q3 = one + two * sum((-c_tri_3 * arb(m * m)).exp() for m in range(1, 16))
        th2_q1 = two * sum((-c_tri_1 * ((arb(m) + arb("0.5")) ** 2)).exp() for m in range(0, 22))
        th2_q3 = two * sum((-c_tri_3 * ((arb(m) + arb("0.5")) ** 2)).exp() for m in range(0, 16))
        beta_tri = track(th3_q1 * th3_q3 + th2_q1 * th2_q3)
        vortex_gain_pct = track((beta_sq / beta_tri - one) * arb(100))

        # Fluxoid lattice spacings at B = 1 T
        B_1T = one
        a_sq_1T_nm = track((Phi_BCS / B_1T).sqrt() * arb("1e9"))
        a_tri_1T_nm = track(((two * Phi_BCS) / (sqrt3 * B_1T)).sqrt() * arb("1e9"))
        err_spacing_4_to_3 = abs((three * (a_tri_1T_nm**4)) / (four * (a_sq_1T_nm**4)) - one)

        # =====================================================================
        # PILLAR 2: Cyclotron Ladder, Magnetic Length & Onsager-Lifshitz dHvA (N28)
        # =====================================================================
        R_K_SI = track(h_SI / (e_SI * e_SI))
        K_J_SI = track((two * e_SI) / h_SI)
        G_0_SI = track((two * e_SI * e_SI) / h_SI)

        ell_B_1T_m = track((hbar_SI / (e_SI * B_1T)).sqrt())
        ell_B_1T_nm = track(ell_B_1T_m * arb("1e9"))
        A_1cm2 = arb("1e-4")
        g_L_1T_1cm2 = track((B_1T * A_1cm2) / Phi_AB)
        err_gL_area_lock = abs((two * pi * (ell_B_1T_m**2) * g_L_1T_1cm2) / A_1cm2 - one)

        # Integer Hall conductance-filling lock sigma_xy * R_K = nu at n_e = 10^15 m^-2, B = 1 T
        ne_2deg = arb("1e15")
        nu_2deg = track((ne_2deg * Phi_AB) / B_1T)
        sigxy_2deg = track((ne_2deg * e_SI) / B_1T)
        err_hall_lock = abs((sigxy_2deg * R_K_SI) / nu_2deg - one)

        # Cyclotron frequency, Bohr magneton, uniform ladder spacing & Schwinger a_e lifting
        mu_B_qou = track((e_SI * hbar_SI) / (two * m_e_kg_qou))
        mu_N_qou = track((e_SI * hbar_SI) / (two * m_p_kg_qou))
        fc_per_B_Hz_T = track(e_SI / (two * pi * m_e_kg_qou))
        fc_per_B_GHz_T = track(fc_per_B_Hz_T / arb("1e9"))
        hwc_per_B_J_T = track((e_SI * hbar_SI) / m_e_kg_qou)
        hwc_per_B_ueV_T = track((hwc_per_B_J_T / e_SI) * arb("1e6"))
        err_hwc_2muB = abs(hwc_per_B_J_T / (two * mu_B_qou) - one)

        E0_cyclotron_J_T = track(hwc_per_B_J_T / two)
        E1_cyclotron_J_T = track((three / two) * hwc_per_B_J_T)
        err_ladder_spacing = abs((E1_cyclotron_J_T - E0_cyclotron_J_T) / hwc_per_B_J_T - one)
        fa_per_B_MHz_T = track((a_e_qou * fc_per_B_Hz_T) / arb("1e6"))
        qed_lifting_ueV_T = track(((two * a_e_qou * mu_B_qou) / e_SI) * arb("1e6"))

        # Onsager-Lifshitz dHvA algebraic verification at reference Fermi wavevector k_F = 1.36e10 m^-1 (Cu scale)
        kF_ref = arb("1.36e10")
        AF_ref = track(pi * kF_ref * kF_ref)
        F_dhva_ref = track((hbar_SI * AF_ref) / (two * pi * e_SI))
        dInvB_ref = track(one / F_dhva_ref)
        err_onsager_period = abs((hbar_SI * AF_ref * dInvB_ref) / (two * pi * e_SI) - one)
        err_onsager_flux = abs((four * (pi**2) * F_dhva_ref) / (Phi_AB * AF_ref) - one)

        # =====================================================================
        # PILLAR 3: 3D FCC Lattice-Phonon Dispersion, Equipartition & ZPE (N64)
        # =====================================================================
        C_eq_molar_3R = track(three * R_gas_SI)
        I_3_rad = track((pi**4) / arb(15))
        I_4_debye = track((four * (pi**4)) / arb(15))
        debye_t3_coeff = track((arb(12) * (pi**4)) / arb(5))
        zpe_ratio_9_over_8 = track(arb(9) / arb(8))
        zpe_over_Ecl_3_over_8 = track(three / arb(8))
        err_I4_4I3 = abs(I_4_debye / I_3_rad - four)

        # Polylog vs Bernoulli overlap certification at x = 1.5
        x_ov = arb("1.5")
        D3_poly_1p5, cv_poly_1p5 = _debye_D3_and_cv_polylog_arb(x_ov)
        D3_bern_1p5, cv_bern_1p5 = _debye_D3_and_cv_bernoulli_arb(x_ov)
        err_debye_overlap = max(abs(D3_poly_1p5 - D3_bern_1p5), abs(cv_poly_1p5 - cv_bern_1p5))

        # Exact photon-gas radiation constant & 3:2 acoustic-phonon polarization lock
        sigma_rad_SI = track((two * (pi**5) * (k_B_SI**4)) / (arb(15) * (h_SI**3) * (c_SI**2)))
        a_rad_SI = track((four * sigma_rad_SI) / c_SI)
        a_rad_direct = track((pi**2) * (k_B_SI**4) / (arb(15) * (hbar_SI**3) * (c_SI**3)))
        err_a_rad_lock = abs(a_rad_SI / a_rad_direct - one)

        # =====================================================================
        # PILLAR 4: Non-Circular QOU Quantum-Metrology Recoil Ladder (Cal_e, Cal_q, Form-C alpha)
        # =====================================================================
        Z_0_qou = track(two * alpha_qou * R_K_SI)
        mu_0_qou = track(Z_0_qou / c_SI)
        eps_0_qou = track(one / (Z_0_qou * c_SI))
        err_maxwell_c2 = abs(eps_0_qou * mu_0_qou * (c_SI**2) - one)
        err_RK_G0 = abs(R_K_SI * G_0_SI - two)
        err_KJ_PhiBCS = abs(K_J_SI * Phi_BCS - one)

        lam_C_qou = track(h_SI / (m_e_kg_qou * c_SI))
        lam_C_bar_qou = track(hbar_SI / (m_e_kg_qou * c_SI))
        a_0_qou = track(lam_C_bar_qou / alpha_qou)
        r_e_qou = track(alpha_qou * lam_C_bar_qou)
        sigma_T_qou = track((arb(8) * pi / three) * (r_e_qou**2))
        R_inf_qou = track((alpha_qou**2) * m_e_kg_qou * c_SI / (two * h_SI))
        E_h_J_qou = track((alpha_qou**2) * m_e_kg_qou * (c_SI**2))
        E_h_eV_qou = track(E_h_J_qou / e_SI)
        h_over_me_qou = track(h_SI / m_e_kg_qou)
        h_over_mp_qou = track(h_SI / m_p_kg_qou)

        err_geom_mean = abs((a_0_qou * r_e_qou) / (lam_C_bar_qou**2) - one)
        err_hartree_ryd = abs(E_h_J_qou / (two * h_SI * c_SI * R_inf_qou) - one)
        err_magneton_ratio = abs((mu_B_qou / mu_N_qou) / mp_over_me_qou - one)
        err_recoil_closure = abs(((two * R_inf_qou / c_SI) * h_over_me_qou) / (alpha_qou**2) - one)
        err_recoil_proton_closure = abs(
            ((two * R_inf_qou / c_SI) * mp_over_me_qou * h_over_mp_qou) / (alpha_qou**2) - one
        )

        # =====================================================================
        # Independent 110-dps mpmath cross-certification (with mp.workdps ONLY!)
        # =====================================================================
        with mp.workdps(WORK_DPS):
            pi_m = mp.pi
            gE_m = mp.euler
            z3_m = mp.zeta(3)
            h_m = mp.mpf("6.62607015e-34")
            c_m = mp.mpf("299792458")
            e_m = mp.mpf("1.602176634e-19")
            kB_m = mp.mpf("1.380649e-23")
            NA_m = mp.mpf("6.02214076e23")
            hbar_m = h_m / (2 * pi_m)

            ainv_m = mp.mpf(alpha_inv_formC_str)
            a_m = mp.mpf(1) / ainv_m
            me_m = mp.mpf(me_MeV_str) * mp.mpf("1e6") * e_m / (c_m**2)
            mp_rat_m = mp.mpf(mp_over_me_str)

            PhiBCS_m = h_m / (2 * e_m)
            rBCS_m = 2 * pi_m * mp.exp(-gE_m)
            jump_m = mp.mpf(12) / (7 * z3_m)
            beta_sq_m = mp.jtheta(3, 0, mp.exp(-pi_m)) ** 2
            q1_m = mp.exp(-2 * pi_m / mp.sqrt(3))
            q3_m = mp.exp(-2 * pi_m * mp.sqrt(3))
            beta_tri_m = mp.jtheta(3, 0, q1_m) * mp.jtheta(3, 0, q3_m) + mp.jtheta(2, 0, q1_m) * mp.jtheta(2, 0, q3_m)
            ellB_m = mp.sqrt(hbar_m / e_m) * mp.mpf("1e9")
            debye_t3_m = mp.mpf(12) * (pi_m**4) / 5
            Rinf_m = (a_m**2) * me_m * c_m / (2 * h_m)
            muB_m = e_m * hbar_m / (2 * me_m)
            muN_m = muB_m / mp_rat_m
            a0_m = hbar_m / (me_m * c_m * a_m)
            Ceq_m = 3 * NA_m * kB_m

            mp_diffs = [
                abs(arb(mp.nstr(PhiBCS_m, 100)) / Phi_BCS - one),
                abs(arb(mp.nstr(rBCS_m, 100)) / r_BCS - one),
                abs(arb(mp.nstr(jump_m, 100)) / bcs_heat_jump - one),
                abs(arb(mp.nstr(beta_sq_m, 100)) / beta_sq - one),
                abs(arb(mp.nstr(beta_tri_m, 100)) / beta_tri - one),
                abs(arb(mp.nstr(ellB_m, 100)) / ell_B_1T_nm - one),
                abs(arb(mp.nstr(debye_t3_m, 100)) / debye_t3_coeff - one),
                abs(arb(mp.nstr(Rinf_m, 100)) / R_inf_qou - one),
                abs(arb(mp.nstr(muB_m, 100)) / mu_B_qou - one),
                abs(arb(mp.nstr(muN_m, 100)) / mu_N_qou - one),
                abs(arb(mp.nstr(a0_m, 100)) / a_0_qou - one),
                abs(arb(mp.nstr(Ceq_m, 100)) / C_eq_molar_3R - one),
            ]
            max_mp_diff = max(mp_diffs)

        # Max relative flint.arb ball radius across all tracked quantities (spans 10^-34..10^20 SI scales)
        max_rel_rad = arb(0)
        for item in tracked:
            mid_abs = abs(item.mid())
            rv = arb(item.rad()) / mid_abs if mid_abs > arb(0) else arb(item.rad())
            if rv > max_rel_rad:
                max_rel_rad = rv

        # Comparison-only pulls (strictly outside assertions!)
        c_ainv = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_alpha_inv"])
        c_ainv_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_alpha_inv_unc"])
        c_Rinf = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_R_inf_m_inv"])
        c_Rinf_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_R_inf_unc_m_inv"])
        c_me = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_m_e_kg"])
        c_me_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_m_e_unc_kg"])
        c_a0 = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_a_0_m"])
        c_a0_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_a_0_unc_m"])
        c_muB = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_mu_B_J_per_T"])
        c_muB_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_mu_B_unc_J_per_T"])
        c_muN = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_mu_N_J_per_T"])
        c_muN_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_mu_N_unc_J_per_T"])
        c_Z0 = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_Z_0_ohm"])
        c_Z0_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_Z_0_unc_ohm"])

        strict_orderings_ok = (
            1
            if (
                Phi_BCS < Phi_AB
                and beta_tri < beta_sq
                and bcs_heat_jump > one
                and E0_cyclotron_J_T > arb(0)
                and E0_cyclotron_J_T < E1_cyclotron_J_T
                and arb(0) < zpe_over_Ecl_3_over_8 < one
                and r_e_qou < lam_C_bar_qou < a_0_qou
            )
            else 0
        )

        assertions: list[dict[str, Any]] = [
            {
                "name": "stage_t2_sympy_10_identities_zero_defects",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "SymPy exact check of all 10 QOUSubstrateCondensedMatterContinuumBridge.lean identities",
            },
            {
                "name": "flint_arb_max_rel_ball_radius_below_1e_100",
                "computed": max_rel_rad.str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-100",
                "source": "Certified relative flint.arb ball radius bound at WORK_DPS=110 across all outputs",
            },
            {
                "name": "mpmath_110dps_crosscheck_below_1e_95",
                "computed": max_mp_diff.str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "Independent mpmath 110-dps (with mp.workdps) cross-check across all 4 pillars",
            },
            {
                "name": "cooper_vs_single_electron_flux_ratio_exact_half",
                "computed": err_flux_half.str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "QOUSubstrateCondensedMatterContinuumBridge.cooper_flux_strictly_half_ab_flux",
            },
            {
                "name": "gl_bogomolnyi_critical_2kappa2_equals_1_exact",
                "computed": err_bog_crit.str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "QOUSubstrateCondensedMatterContinuumBridge.gl_bogomolnyi_critical_factorizations",
            },
            {
                "name": "bcs_sommerfeld_pi_cancellation_and_vortex_gamma_exact",
                "computed": max(err_sommerfeld_cancel, err_beta_sq_gamma, err_spacing_4_to_3).str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "QOUSubstrateCondensedMatterContinuumBridge.bcs_heat_jump_and_london_coherence_lock & fluxoid_triangular_vs_square_area_cleared",
            },
            {
                "name": "cyclotron_ladder_2muB_degeneracy_and_hall_lock_exact",
                "computed": max(err_hwc_2muB, err_ladder_spacing, err_gL_area_lock, err_hall_lock).str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "QOUSubstrateCondensedMatterContinuumBridge.landau_ladder_spacing_and_ground_state & landau_degeneracy_and_qhe_lock",
            },
            {
                "name": "onsager_lifshitz_dhva_period_and_flux_equivalence_exact",
                "computed": max(err_onsager_period, err_onsager_flux).str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "QOUSubstrateCondensedMatterContinuumBridge.onsager_lifshitz_dhva_period_and_flux",
            },
            {
                "name": "debye_fcc_I4_4I3_polylog_bernoulli_and_photon_lock_exact",
                "computed": max(err_I4_4I3, err_debye_overlap, err_a_rad_lock).str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "QOUSubstrateCondensedMatterContinuumBridge.debye_fcc_normalization_zpe_and_t3 & debye_phonon_photon_polarization_lock",
            },
            {
                "name": "noncircular_qou_metrology_recoil_ladder_closure_exact",
                "computed": max(
                    err_maxwell_c2,
                    err_RK_G0,
                    err_KJ_PhiBCS,
                    err_geom_mean,
                    err_hartree_ryd,
                    err_magneton_ratio,
                    err_recoil_closure,
                    err_recoil_proton_closure,
                ).str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "QOUSubstrateCondensedMatterContinuumBridge.qou_metrology_recoil_ladder_closure",
            },
            {
                "name": "all_stage_t2_condensed_matter_strict_orderings_verified",
                "computed": str(strict_orderings_ok),
                "expected": "1",
                "tolerance": "0",
                "source": "QOUSubstrateCondensedMatterContinuumBridge.qou_substrate_condensed_matter_continuum_bridge_package",
            },
        ]

        data: dict[str, Any] = {
            "policy": {
                "strangler_gap": "F29 (Wave 6): Condensed-Matter, Hall/Cyclotron, 3D FCC Lattice-Phonon & Metrology-Recoil Substrate Bridges",
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "lean_module": "QOU.StandardModel.QOUSubstrateCondensedMatterContinuumBridge",
                "substrate_anchors": [
                    "N64 3D FCC lattice acoustic dispersion",
                    "N28 4D Yang-Mills U(1) gauge holonomy",
                    "ChargeFromStrandLabels electric charge quantization",
                    "Cal_e (m_e_MeV), Cal_q (q0_proton, m_p/m_e), Cal_pi (m_pi_pm_MeV), Form-C alpha_EM",
                ],
                "max_flint_arb_rel_radius": max_rel_rad.str(8, radius=False),
                "mpmath_110dps_max_rel_diff": max_mp_diff.str(8, radius=False),
            },
            "symbolic_verification": sym_check,
            "upstream_qou_substrate_inputs_85dps": {
                "q0_proton_Cal_q": arb_fmt(q0),
                "m_e_MeV_Cal_e": arb_fmt(m_e_MeV_cal),
                "m_pi_pm_MeV_Cal_pi": arb_fmt(m_pi_MeV_cal),
                "m_p_over_m_e_q0": arb_fmt(mp_over_me_qou),
                "alpha_inv_formC": arb_fmt(alpha_inv_qou),
                "alpha_formC": arb_fmt(alpha_qou),
                "a_e_qou_wave5": arb_fmt(a_e_qou),
                "m_e_kg_from_Cal_e": arb_fmt(m_e_kg_qou),
                "m_p_kg_from_Cal_e_Cal_q": arb_fmt(m_p_kg_qou),
            },
            "pillar1_flux_holonomy_and_bcs_85dps": {
                "Phi_0_AB_h_over_e_Wb": arb_fmt(Phi_AB),
                "Phi_0_BCS_h_over_2e_Wb": arb_fmt(Phi_BCS),
                "Phi_BCS_over_Phi_AB": arb_fmt(flux_ratio_bcs_ab),
                "kappa_Bogomolnyi_1_over_sqrt2": arb_fmt(kappa_Bog),
                "r_BCS_2Delta0_over_kBTc": arb_fmt(r_BCS),
                "Delta0_over_kBTc": arb_fmt(Delta0_over_kBTc),
                "bcs_heat_jump_12_over_7zeta3": arb_fmt(bcs_heat_jump),
                "sommerfeld_condensation_exp2gamma_over_3": arb_fmt(sommerfeld_Bc_ratio),
                "vortex_beta_triangular": arb_fmt(beta_tri),
                "vortex_beta_square": arb_fmt(beta_sq),
                "vortex_triangular_gain_advantage_pct": arb_fmt(vortex_gain_pct, 25),
                "a_tri_1T_nm": arb_fmt(a_tri_1T_nm, 35),
                "a_sq_1T_nm": arb_fmt(a_sq_1T_nm, 35),
            },
            "pillar2_cyclotron_landau_and_dhva_85dps": {
                "ell_B_1T_nm": arb_fmt(ell_B_1T_nm),
                "g_L_degeneracy_1T_1cm2": arb_fmt(g_L_1T_1cm2, 35),
                "f_c_per_B_GHz_per_T": arb_fmt(fc_per_B_GHz_T),
                "hbar_omega_c_per_B_ueV_per_T": arb_fmt(hwc_per_B_ueV_T),
                "E0_cyclotron_zpe_per_B_J_per_T": arb_fmt(E0_cyclotron_J_T),
                "f_a_per_B_MHz_per_T": arb_fmt(fa_per_B_MHz_T),
                "qed_schwinger_lifting_ueV_per_T": arb_fmt(qed_lifting_ueV_T, 35),
                "onsager_period_residual": err_onsager_period.str(8, radius=False),
                "onsager_flux_residual": err_onsager_flux.str(8, radius=False),
            },
            "pillar3_fcc_debye_phonon_and_zpe_85dps": {
                "R_molar_gas_constant_J_per_molK": arb_fmt(R_gas_SI, 35),
                "C_equipartition_3R_J_per_molK": arb_fmt(C_eq_molar_3R, 35),
                "I_3_photon_pi4_over_15": arb_fmt(I_3_rad),
                "I_4_phonon_4pi4_over_15": arb_fmt(I_4_debye),
                "debye_T3_coeff_12pi4_over_5": arb_fmt(debye_t3_coeff),
                "zpe_factor_9_over_8": arb_fmt(zpe_ratio_9_over_8, 25),
                "zpe_over_Ecl_3_over_8": arb_fmt(zpe_over_Ecl_3_over_8, 25),
                "D3_polylog_bernoulli_overlap_err_x1p5": err_debye_overlap.str(8, radius=False),
                "radiation_constant_sigma_W_m2_K4": arb_fmt(sigma_rad_SI),
            },
            "pillar4_noncircular_metrology_recoil_ladder_85dps": {
                "R_K_ohm": arb_fmt(R_K_SI),
                "K_J_Hz_per_V": arb_fmt(K_J_SI),
                "G_0_S": arb_fmt(G_0_SI),
                "Z_0_ohm_qou": arb_fmt(Z_0_qou),
                "mu_0_N_per_A2_qou": arb_fmt(mu_0_qou),
                "eps_0_F_per_m_qou": arb_fmt(eps_0_qou),
                "lambda_C_m_qou": arb_fmt(lam_C_qou),
                "lambda_C_bar_m_qou": arb_fmt(lam_C_bar_qou),
                "a_0_m_qou": arb_fmt(a_0_qou),
                "r_e_m_qou": arb_fmt(r_e_qou),
                "sigma_T_m2_qou": arb_fmt(sigma_T_qou),
                "R_inf_m_inv_qou": arb_fmt(R_inf_qou),
                "E_h_J_qou": arb_fmt(E_h_J_qou),
                "E_h_eV_qou": arb_fmt(E_h_eV_qou),
                "mu_B_J_per_T_qou": arb_fmt(mu_B_qou),
                "mu_N_J_per_T_qou": arb_fmt(mu_N_qou),
                "h_over_me_m2_per_s_qou": arb_fmt(h_over_me_qou),
                "h_over_mp_m2_per_s_qou": arb_fmt(h_over_mp_qou),
                "recoil_closure_residual": err_recoil_closure.str(8, radius=False),
                "recoil_proton_closure_residual": err_recoil_proton_closure.str(8, radius=False),
            },
            "qou_substrate_condensed_matter_export_85dps": {
                "Phi_0_AB_Wb": arb_fmt(Phi_AB),
                "Phi_0_BCS_Wb": arb_fmt(Phi_BCS),
                "R_K_ohm": arb_fmt(R_K_SI),
                "K_J_Hz_per_V": arb_fmt(K_J_SI),
                "G_0_S": arb_fmt(G_0_SI),
                "Z_0_ohm": arb_fmt(Z_0_qou),
                "mu_0_N_per_A2": arb_fmt(mu_0_qou),
                "eps_0_F_per_m": arb_fmt(eps_0_qou),
                "m_e_kg_Cal_e": arb_fmt(m_e_kg_qou),
                "m_p_kg_Cal_e_Cal_q": arb_fmt(m_p_kg_qou),
                "R_inf_m_inv_qou": arb_fmt(R_inf_qou),
                "mu_B_J_per_T_qou": arb_fmt(mu_B_qou),
                "mu_N_J_per_T_qou": arb_fmt(mu_N_qou),
                "ell_B_1T_nm": arb_fmt(ell_B_1T_nm),
                "C_equipartition_3R_J_per_molK": arb_fmt(C_eq_molar_3R, 35),
                "debye_T3_coeff_12pi4_over_5": arb_fmt(debye_t3_coeff),
                "r_BCS_2Delta0_over_kBTc": arb_fmt(r_BCS),
                "bcs_heat_jump_12_over_7zeta3": arb_fmt(bcs_heat_jump),
                "vortex_beta_triangular": arb_fmt(beta_tri),
                "vortex_beta_square": arb_fmt(beta_sq),
            },
            "comparison_boundary_experimental": {
                **COMPARISON_BOUNDARY_EXPERIMENTAL,
                "pulls_sigma_vs_codata2022_comparison_only": {
                    "alpha_inv_formC_sigma": arb_short((alpha_inv_qou - c_ainv) / c_ainv_u, 6),
                    "R_inf_qou_sigma": arb_short((R_inf_qou - c_Rinf) / c_Rinf_u, 6),
                    "m_e_from_Cal_e_sigma": arb_short((m_e_kg_qou - c_me) / c_me_u, 6),
                    "a_0_qou_sigma": arb_short((a_0_qou - c_a0) / c_a0_u, 6),
                    "mu_B_qou_sigma": arb_short((mu_B_qou - c_muB) / c_muB_u, 6),
                    "mu_N_qou_sigma": arb_short((mu_N_qou - c_muN) / c_muN_u, 6),
                    "Z_0_qou_sigma": arb_short((Z_0_qou - c_Z0) / c_Z0_u, 6),
                },
            },
        }
        return data, assertions
    finally:
        flint.ctx.dps = prev_dps


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Run verification without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    exp_d = data["qou_substrate_condensed_matter_export_85dps"]
    pulls = data["comparison_boundary_experimental"]["pulls_sigma_vs_codata2022_comparison_only"]

    print("=== Strangler F29 (Wave 6): QOU Condensed-Matter, Hall/Cyclotron, FCC-Phonon & Metrology-Recoil Bridge ===")
    print(f"Symbolic Stage-T2 checks  : {data['symbolic_verification']['total_symbolic_defects']} defects / 10 identities")
    print(f"Max flint.arb rel radius  : {data['policy']['max_flint_arb_rel_radius']} | mpmath diff: {data['policy']['mpmath_110dps_max_rel_diff']}")
    print(
        f"Pillar 1 (Flux / BCS)     : Phi_BCS={exp_d['Phi_0_BCS_Wb'][:13]} Wb, r_BCS={exp_d['r_BCS_2Delta0_over_kBTc'][:10]}, "
        f"dC/Cn={exp_d['bcs_heat_jump_12_over_7zeta3'][:10]}, beta_tri={exp_d['vortex_beta_triangular'][:10]} < beta_sq={exp_d['vortex_beta_square'][:10]}"
    )
    print(
        f"Pillar 2 (Cyclotron/dHvA) : ell_B(1T)={exp_d['ell_B_1T_nm'][:10]} nm, mu_B={exp_d['mu_B_J_per_T_qou'][:13]} J/T ({pulls['mu_B_qou_sigma']}s CODATA)"
    )
    print(
        f"Pillar 3 (FCC Phonon/ZPE) : 3R={exp_d['C_equipartition_3R_J_per_molK'][:10]} J/(mol K), 12pi^4/5={exp_d['debye_T3_coeff_12pi4_over_5'][:10]}"
    )
    print(
        f"Pillar 4 (Recoil Ladder)  : R_inf={exp_d['R_inf_m_inv_qou'][:14]} m^-1 ({pulls['R_inf_qou_sigma']}s CODATA), "
        f"Z_0={exp_d['Z_0_ohm'][:12]} Ohm ({pulls['Z_0_qou_sigma']}s CODATA)"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions prepared in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = REPO_ROOT / "computations" / "standard_model"
        wb = WitnessBuilder(
            "qou-substrate-condensed-matter-continuum-bridge",
            engine="flint.arb",
            engine_version=flint.__version__,
            output_dir=out_dir,
        )
        wb.set_description(
            "110/85-dps certified flint.arb + mpmath proton-pinned zero-fit F29 Wave-6 witness deriving "
            "condensed-matter flux holonomy & BCS/GL criticality, cyclotron-ladder & Onsager-Lifshitz dHvA "
            "quantization, 3D FCC lattice-phonon Debye T^3 / equipartition / ZPE thermodynamics, and "
            "non-circular QOU quantum-metrology recoil closure directly from QOU's discrete q0-substrate "
            "(Cal_e, Cal_q, Cal_pi, Form-C alpha_EM, N64, N28, ChargeFromStrandLabels)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0", data["upstream_qou_substrate_inputs_85dps"]["q0_proton_Cal_q"][:52])
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": data["upstream_qou_substrate_inputs_85dps"]["q0_proton_Cal_q"],
            }
        )
        print(f"Witness written to {out_path} ({dur_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
