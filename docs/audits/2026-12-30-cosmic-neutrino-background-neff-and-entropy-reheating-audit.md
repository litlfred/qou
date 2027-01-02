# Audit & Preregistration: Cosmic Neutrino Background (`CνB`), Exact $e^+e^-$ Entropy Reheating (`4/11` Cubed Law), $N_{\rm eff} = 3.044$, `SU(7)_dark` $\Delta N_{\rm eff}$ Ceiling, & `PTOLEMY` Capture Kinematics

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m22-cnb-neff-reheating-2026-12-30`
- **Mission:** Cosmic Neutrino Background (`CνB`), $e^+e^-$ Entropy Reheating, `N_eff = 3.044`, `SU(7)_dark` $\Delta N_{\rm eff}$ Ceiling, & `PTOLEMY` Capture Kinematics (Mission 22)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Clean Extension & Disjointness:** Directly extends `#22009`'s `43/22` entropy factor and `#21770`'s 5 normal-ordering neutrino mass arms into exact $e^+e^-$ annihilation entropy reheating (`11 T_ν³ = 4 T_γ³`), exact `N_eff` radiation decomposition, exact dark-radiation $\Delta N_{\rm eff}(g_D, g_{*s}^{\rm dec})$ scaling proving confined `SU(7)_dark` yields `ΔN_eff = 0` (`+0.32σ` vs `Planck 2018`) while unconfined 48 dark gluons (`g_D = 96`) are excluded at `> 15σ`, and exact `PTOLEMY` tritium CνB capture kinematics (`ΔE_i = E_{ν,i} + m_1`, `2 m_ν` gap), all certified at `160/150/105`-dps dual-engine precision (`0` quadrature calls).
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); SM non-instantaneous decoupling `N_eff = 3.044` (`Mangano+2005`, `Akita–Yamaguchi 2020`, `Froustey+2020`, `Bennett+2021`), `Planck 2018` (`N_eff = 2.99 ± 0.17`), `CMB-S4` (`σ(N_eff) = 0.03`), and `PTOLEMY` tritium capture are explicitly quarantined via zero-global-instance Lean premises and isolated in `comparison_boundary_experimental`.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json` (`#21770`): 5 QOU zero-fit normal-ordering neutrino mass arms (`Σ m_ν = 59.27–60.91 meV`, `m_3 = 50.53 meV`, `m_2 = 8.74–8.83 meV`, `m_1 = 0–1.54 meV`).
   - `computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json`: cross-certification reference for `T_ν0`, `n_γ0`, `n_ν0`, and `Ω_γ h²`.
   - `computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json` (`#21857`): proton-pinned `q_0` provenance.

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **Cosmic Neutrino Background, `e^+e^-` Reheating & `N_eff = 3.044`:**
     - S. Weinberg, *Gravitation and Cosmology*, Wiley (1972); E. W. Kolb and M. S. Turner, *The Early Universe*, Addison-Wesley (1990).
     - G. Mangano, G. Miele, S. Pastor, T. Pinto, O. Pisanti, and P. D. Serpico, Nucl. Phys. B **729**, 221 (2005) (`m_conv = 93.14 eV`, QED + non-instantaneous decoupling).
     - K. Akita and M. Yamaguchi, JCAP **08**, 012 (2020); J. Froustey, C. Pitrou, and M. C. Volpe, JCAP **12**, 015 (2020); J. J. Bennett et al., JCAP **04**, 073 (2021) (`N_eff = 3.0440 ± 0.0002`).
   - **CMB Constraints & Dark Radiation:**
     - D. J. Fixsen, Astrophys. J. **707**, 916 (2009): `T_CMB = 2.72548 ± 0.00057 K`.
     - Planck Collaboration VI (2018), Astron. Astrophys. **641**, A6 (2020): `N_eff = 2.99 ± 0.17` (`TT,TE,EE+lowE+lensing+BAO`), `Σ m_ν < 0.12 eV` (95% CL).
     - DESI Collaboration (2024), arXiv:2404.03002: `Σ m_ν < 0.072 eV` (95% CL, `ΛCDM`).
     - K. Abazajian et al. (CMB-S4 Science Book), arXiv:1610.02743: projected `σ(N_eff) ≈ 0.03`.
   - **CνB Direct Detection (`PTOLEMY`):**
     - S. Weinberg, Phys. Rev. **128**, 1457 (1962) (universal neutrino degeneracy capture).
     - A. G. Cocco, G. Mangano, and M. Messina, JCAP **06**, 015 (2007); M. G. Betti et al. (PTOLEMY Collaboration), JCAP **07**, 047 (2019).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge.lean).

1. **§1 Exact $e^+e^-$ Annihilation Entropy Conservation (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `ee_annihilation_entropy_reheating_4_over_11`: proves `2 g_before = 11`, `11 T_ν³ = 4 T_γ³`, and strictly `T_ν < T_γ`.
2. **§2 Exact `N_eff` Radiation Energy Density, `43/22` Total Entropy Ratio, & `3/11` Per-Flavor Number Density:**
   - `cnb_neff_radiation_entropy_and_number_closure`: proves cleared `8 (11 ρ_rad) = ρ_γ (88 + 28 N_eff r)` (`11 r³ = 4`), `ρ_γ < ρ_rad`, `22 s_tot = 43 s_γ`, `11 n_{ν_i} = 3 n_γ`, and `11 n_{ν,tot} = 9 n_γ < 11 n_γ`.
3. **§3 Exact Dark-Radiation $\Delta N_{\rm eff}(g_D, g_{*s}^{\rm dec})$ Scaling & Confined `SU(7)_dark` Lock:**
   - `dark_radiation_dneff_and_su7_confinement_lock`: proves `g_D = 0 → ΔN_eff = 0`, `0 < g_D → 0 < ΔN_eff`, strict monotonicity `g_{D1} < g_{D2} → ΔN_{eff,1} < ΔN_{eff,2}`, and exact 48× ratio between unconfined `SU(7)_dark` gluons (`g_D = 96`) and a single dark photon (`g_D = 2`).
4. **§4 Exact `PTOLEMY` Capture Endpoint Gap (`2 m_ν`) & Cosmological Relic Density:**
   - `ptolemy_tritium_capture_endpoint_gap_and_omega_nu`: proves `K_cap - K_end = E_ν + m_1`, `2 m_1` non-relativistic gap, strict 3-peak ordering `K_end < K_cap1 < K_cap2 < K_cap3` for normal ordering `0 < m_1 < m_2 < m_3`, and linear `m_conv Ω_ν h² = m_1 + m_2 + m_3`.
5. **§5 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 160 dps + mpmath 150 dps, Zero Quadrature)

1. `sympy_all_four_stage_t2_ring_defects_zero`: All four exact polynomial Stage-`T2` defects equal `0`.
2. `flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135`: Max relative discrepancy across all `74` certified quantities is `3.888e-150` (`< 1e-135`, `0` quadrature calls).
3. `cnb_reheating_4_over_11_43_over_22_and_3_over_11_exact`: Certify `T_ν0 = 1.94535456... K` (`k_B T_ν0 = 0.167638... meV`), `n_{ν_i} = 112.01395 cm⁻³`, `n_{ν,tot} = 336.0418 cm⁻³`, `s_tot / s_γ = 43/22`, and `Ω_rad h² (N_eff = 3.044) = 4.1825 × 10⁻⁵`.
4. `su7_dark_confinement_dneff_zero_vs_unconfined_96_dof`: Confined `SU(7)_dark` gives `ΔN_eff = 0` (`N_eff = 3.044`, `+0.318σ` vs `Planck 2018` in isolated comparison boundary), whereas unconfined 48 dark gluons (`g_D = 96`, `g_{*s}^{\rm dec} = 106.75`) yield `ΔN_eff = 2.5701` (`+15.44σ` excluded!).
5. `ptolemy_capture_kinematics_and_omega_nu_across_all_5_qou_21770_arms`: Across all 5 merged `#21770` QOU normal-ordering arms (`Σ m_ν = 59.27–60.91 meV < 72 meV` DESI bound), certify `Ω_ν h² = 6.36–6.54 × 10⁻⁴`, deeply non-relativistic `m_3` (`m_3 / (k_B T_ν0) = 301.4`) and `m_2` (`52.1–52.7`), and exact PTOLEMY capture peaks `ΔE_1 = 0–3.09 meV`, `ΔE_2 = 8.74–10.38 meV`, `ΔE_3 = 50.53–52.08 meV`.
6. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
