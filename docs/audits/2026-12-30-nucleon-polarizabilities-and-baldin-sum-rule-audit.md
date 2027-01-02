# Audit & Preregistration: Nucleon Electromagnetic Polarizabilities (`α_{E1}`, `β_{M1}`), Baldin Sum Rule, Forward/Backward Compton Separation, & Chiral Pion-Cloud / `Δ(1232)` Paramagnetism

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m16-nucleon-polarizabilities-baldin-2026-12-30`
- **Mission:** Nucleon Electromagnetic Polarizabilities & Baldin Sum Rule Mission 16
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Clean Extension of Landed QOU Hadronic Stack:** Connects `#21807` (`f_π`, Goldstone cloud, `M_Δ - M_N`), `#21815` (nucleon EM/axial radii `<r_E^2>_p`), `#21818` (`m_ρ`, chiral partners), `#21826` (`D0/D1/D3` axial coupling `g_A`), and `#21837` (`α`, nucleon magnetic moments `μ_p, μ_n`), cleanly extending `NucleonPolarizabilitiesAndPCACBridge` without duplicating theorems by proving exact Baldin forward/backward Compton angular separation (`θ = 0, π/2, π`), exact `β_M1 > 0` and `γ_0 < 0` sign criteria, and certifying all observables at 105-dps dual-engine precision (`0` quadrature calls).
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); Tier-2 dispersive Baldin integral `I_Baldin`, `Δ(1232)` M1 transition coupling `μ_{NΔ} / b_1`, and NLO chiral core loops (`O(p^4)` / `πΔ` loops) are explicitly quarantined via zero-global-instance Lean premises.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `#21807` (`computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json`): `f_π = 92.9656 MeV`, `m_π = 139.57039 MeV`, `M_N = 938.9101 MeV`, and `M_Δ - M_N = 293.993 MeV` (`static_tripole_MN_over_3`) / `279.246 MeV` (`bare_wave19`).
   - `#21815` (`computations/standard_model/nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json`): `m_p = 938.2721 MeV`, `m_n = 939.5482 MeV`, bag-free Weinberg VMD proton charge radius `r_E^p = 0.837818 fm`.
   - `#21818` (`computations/standard_model/chiral-weinberg-and-chromomagnetic-bridge.witness.json`): Koszul `m_ρ = 775.311 MeV` chiral scale.
   - `#21826` (`computations/standard_model/pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json`): `D0` bare `g_A = 1.25909`, `D1` self-dual Koszul `g_A = 1.27281`, `D3` PCAC `a_1` `g_A = 1.27565`.
   - `#21837` (`computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json`): `α^{-1} = 137.035999`, individual nucleon magnetic moments (`N3` bag-free + pion cloud: `μ_p = 2.8029 μ_N`, `μ_n = -1.9124 μ_N`).

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **Baldin Sum Rule & Low-Energy Compton Scattering:**
     - A. M. Baldin, Nucl. Phys. **18**, 310 (1960); M. Gell-Mann, M. L. Goldberger, and W. E. Thirring, Phys. Rev. **95**, 1612 (1954).
     - J. L. Powell, Phys. Rev. **75**, 32 (1949).
   - **Chiral Perturbation Theory & `Δ(1232)` Paramagnetism:**
     - V. Bernard, N. Kaiser, and U.-G. Meißner, Phys. Rev. Lett. **67**, 1515 (1991); Int. J. Mod. Phys. E **4**, 193 (1995) ($O(p^3)$ HBChPT `10:1` pion-cloud theorem & forward spin polarizability $\gamma_0^{(\pi)}$).
     - T. R. Hemmert, B. R. Holstein, and J. Kambor, Phys. Rev. D **55**, 5598 (1997); Phys. Rev. D **57**, 5746 (1998).
     - H. W. Grießhammer, J. A. McGovern, D. R. Phillips, and G. Feldman, Prog. Part. Nucl. Phys. **67**, 841 (2012).
     - F. Hagelstein, R. Miskimen, and V. Pascalutsa, Prog. Part. Nucl. Phys. **88**, 29 (2016).
   - **Experimental Measurements (PDG 2024 / MAMI / HIγS):**
     - Particle Data Group (PDG 2024), Phys. Rev. D **110**, 030001 (2024): $\alpha_{E1}^p = (11.2 \pm 0.4) \times 10^{-4}\;\mathrm{fm}^3$, $\beta_{M1}^p = (2.5 \pm 0.4) \times 10^{-4}\;\mathrm{fm}^3$, $\alpha_{E1}^n = (11.8 \pm 1.1) \times 10^{-4}\;\mathrm{fm}^3$, $\beta_{M1}^n = (3.7 \pm 1.2) \times 10^{-4}\;\mathrm{fm}^3$.
     - V. Olmos de León et al. (MAMI), Eur. Phys. J. A **10**, 207 (2001); P. P. Martel et al. (MAMI), Phys. Rev. Lett. **114**, 112501 (2015); X. Li et al. (HIγS), Phys. Rev. Lett. **128**, 132502 (2022): Baldin sums $(\alpha_{E1} + \beta_{M1})_p = (13.8 \pm 0.4) \times 10^{-4}\;\mathrm{fm}^3$, $(\alpha_{E1} + \beta_{M1})_n = (15.2 \pm 0.4) \times 10^{-4}\;\mathrm{fm}^3$; forward spin polarizability $\gamma_0^p = (-0.929 \pm 0.105) \times 10^{-4}\;\mathrm{fm}^4$.

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`NucleonPolarizabilitiesAndBaldinSumRuleBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonPolarizabilitiesAndBaldinSumRuleBridge.lean).

1. **§1 Baldin Sum Rule & Forward/Backward Separation:** Proves `2 α_E1 = S_fwd + S_bwd`, `2 β_M1 = S_fwd - S_bwd`, strict Baldin positivity `0 < S_fwd`, and exact sign criteria `0 < β_M1 ↔ S_bwd < S_fwd ↔ α_E1 < S_fwd`.
2. **§2 Chiral `10 : 1` Pion-Cloud Ratio, `Δ(1232)` Paramagnetic-Diamagnetic Cancellation, & `γ_0` Sign Flip:** Proves `α_{E1}^{(π)} = 10 β_{M1}^{(π)}` and `α^{(π)} + β^{(π)} = 11 β^{(π)}`, exact cancellation `β_M1 = β_π + β_Δ - β_dia < α_E1`, and exact negative forward spin polarizability criterion `γ_0 < 0 ↔ Δ_M γ_0^{(π)} < β_Δ`.
3. **§3 Exact Cleared Low-Energy Thomson-to-Rayleigh Compton Cross-Section Separation:** Proves `I(c) = (α+β)(1+c)² + (α-β)(1-c)² = 2α(1+c²) + 4βc`, isolating `4(α+β)` at `θ = 0` (`c = 1`), `4(α-β)` at `θ = π` (`c = -1`), and `2α` at `θ = π/2` (`c = 0`).
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 150 dps + mpmath 140 dps, Zero Quadrature)

1. `sympy_stage_t2_zero_defects`: All exact polynomial Stage-`T2` defects equal `0`.
2. `dual_engine_flint_vs_mpmath_under_1e120`: Max absolute discrepancy `< 1e-120` across all certified quantities (zero quadrature calls).
3. `bkm_ten_to_one_and_baldin_proton_lock`: Exact `α_{E1}^{(π)} / β_{M1}^{(π)} = 10` to `< 1e-135`, and QOU $O(p^3)$ Baldin sum `α_π + β_π = 13.794 × 10⁻⁴ fm³` (on `#21826` `D3`) matches PDG/MAMI `13.8 ± 0.4` within `0.1σ`.
4. `paramagnetic_diamagnetic_cancellation_and_isospin_split`: `β_{M1}^{(Δ)} > 0` and `β_{M1}^{(\mathrm{dia},p)} < 0` cancel to keep `β_{M1}^p ≪ α_{E1}^p`, and the `3:2` Langevin core ratio predicts `β_n - β_p = +1.80 × 10⁻⁴ fm³` (`+0.47σ` vs PDG `1.2 ± 1.26`) and `Baldin_n - Baldin_p = +1.80` (`+0.70σ` vs PDG `1.4 ± 0.57`).
5. `forward_spin_polarizability_negative_sign`: `Δ(1232)` pole flips `γ_0^{(\pi)} = +4.59` negative to `γ_0^p < 0` (`-0.65` on QOU `N3` $\mu_{N\Delta}$ / `-1.29` on static SU(6) `2√2`, bracketing MAMI `-0.929 ± 0.105`).
6. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
