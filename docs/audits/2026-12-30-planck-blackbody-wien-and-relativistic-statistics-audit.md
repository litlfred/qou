# Audit & Preregistration: Quantum Blackbody Thermodynamics — Exact Stefan–Boltzmann `π² / 60`, Wien Wavelength-vs-Frequency Peak Asymmetry, & Relativistic Photon vs. Fermion `7 / 8` & `3 / 4` Ratios

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m21-blackbody-wien-relstat-2026-12-30`
- **Mission:** Quantum Blackbody Thermodynamics, Wien Displacement Peak Asymmetry, & Relativistic Bose/Fermi Statistics (Mission 21)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Clean Extension & Disjointness:** Connects cleanly to `#21857` (COBE/FIRAS), `#21919` (CMB `N_eff`), `#21959` (Hawking), `#21985` (CMB `μ/y`), `#21995` (BCS/BEC), and landed `BlackbodyStefanBoltzmannWienAndCMBBridge` without duplicating theorems: proves the exact alternating-Dirichlet relativistic fermion-to-boson ratios `8 u_F = 7 u_B`, `8 s_F = 7 s_B`, `4 n_F = 3 n_B`, and the exact `7/6` fermion-vs-boson entropy-per-particle amplification `6 (s_F / n_F) = 7 (s_B / n_B)` alongside cleared Euler radiation EOS `T s_rad = u_rad + P_rad`, strict Wien peak asymmetry `λ_max ν_max < c` (`x_ν / x_λ = 0.56825...`), and `s_γ / (k_B n_γ) > 7/2` (`3.60157...`), certified at `160/150/105`-dps dual-engine precision (`0` quadrature calls, deterministic Newton iteration for `x_λ, x_ν`).
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); SI 2019 exact constants `(h, c, k_B)`, Fixsen 2009 `T_CMB = 2.72548 ± 0.00057 K`, IAU 2015 Solar Photosphere `T_eff = 5772 K`, and Planck 2018 `n_γ = 410.7 cm⁻³` are explicitly quarantined via zero-global-instance Lean premises and isolated in `comparison_boundary_experimental`.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json` (`#21857`): proton-pinned `q_0` anchor.
   - `computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json`: cross-certification reference for `σ_SB`, `a_rad`, `x_λ`, `x_ν`, `b_λ`, `b_ν`, and CMB `n_γ`.

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **Blackbody Radiation, Stefan–Boltzmann, Wien, & Quantum Statistics:**
     - J. Stefan, *Über die Beziehung zwischen der Wärmestrahlung und der Temperatur*, Sitzungsber. Akad. Wiss. Wien **79**, 391 (1879).
     - L. Boltzmann, *Ableitung des Stefan'schen Gesetzes, betreffend die Abhängigkeit der Wärmestrahlung von der Temperatur aus der electromagnetischen Lichttheorie*, Ann. Phys. **258**, 291 (1884).
     - W. Wien, *Eine neue Beziehung der Strahlung schwarzer Körper zum zweiten Hauptsatz der Wärmetheorie*, Sitzungsber. Preuss. Akad. Wiss. **1893**, 55 (1893).
     - M. Planck, *Zur Theorie des Gesetzes der Energieverteilung im Normalspectrum*, Verh. Dtsch. Phys. Ges. **2**, 237 (1900); Ann. Phys. **309**, 553 (1901).
     - S. N. Bose, *Plancks Gesetz und Lichtquantenhypothese*, Z. Phys. **26**, 178 (1924).
   - **Metrology & Astrophysical/Cosmological Benchmarks:**
     - BIPM, *The International System of Units (SI)*, 9th edition (2019): exact `h = 6.62607015 × 10⁻³⁴ J·s`, `c = 299,792,458 m/s`, `k_B = 1.380649 × 10⁻²³ J/K`.
     - E. Tiesinga et al. (CODATA 2022), Rev. Mod. Phys. (2024): exact `σ_SB = 5.670374419... × 10⁻⁸ W m⁻² K⁻⁴`, `G = 6.67430(15) × 10⁻¹¹ m³ kg⁻¹ s⁻²`.
     - D. J. Fixsen, *The Temperature of the Cosmic Microwave Background*, Astrophys. J. **707**, 916 (2009): `T_CMB = 2.72548 ± 0.00057 K`.
     - IAU 2015 Resolution B3: nominal Solar effective temperature `T_eff,⊙ = 5772 K`.
     - Planck Collaboration VI (2018), Astron. Astrophys. **641**, A6 (2020): `n_γ = 410.7 cm⁻³`, `Ω_γ h² ≈ 2.47 × 10⁻⁵`.

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`PlanckBlackbodyWienAndRelativisticStatisticsBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PlanckBlackbodyWienAndRelativisticStatisticsBridge.lean).

1. **§1 Exact Stefan–Boltzmann & Radiation-Pressure Equation of State (`[CommRing R]`):**
   - `stefan_boltzmann_radiation_eos_and_entropy_cleared`: from `60 ℏ³ c² σ_SB = π² k_B⁴`, `c u_rad = 4 σ_SB T⁴`, `3 P_rad = u_rad`, and `3 T s_rad = 4 u_rad`, proves `15 ℏ³ c³ u_rad = π² k_B⁴ T⁴`, `45 ℏ³ c³ P_rad = π² k_B⁴ T⁴`, `3 c T s_rad = 16 σ_SB T⁴`, and Euler's `μ = 0` identity `T s_rad = u_rad + P_rad`.
2. **§2 Exact Relativistic Fermi–Dirac vs. Bose–Einstein `7 / 8` & `3 / 4` Ratios (`[CommRing R]`):**
   - `fermi_bose_dirichlet_seven_eighths_and_three_fourths`: from cleared alternating-Dirichlet identities `8 η_4 = 7 ζ_4` and `4 η_3 = 3 ζ_3`, proves `8 u_F = 7 u_B`, `8 s_F = 7 s_B`, `4 n_F = 3 n_B`, and exact `7/6` fermion entropy-per-particle amplification `6 (s_F n_B) = 7 (s_B n_F)`.
3. **§3 Exact Wien Wavelength vs. Frequency Peak Separation & Photon Entropy-Per-Particle Bounds (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `wien_wavelength_vs_frequency_peak_strict_asymmetry`: from `2 < x_ν < 3 < 4 < x_λ < 5`, `λ_max x_λ k_B T = h c`, and `h ν_max = x_ν k_B T`, proves `x_ν < x_λ`, `x_λ (λ_max ν_max) = x_ν c`, and strictly `λ_max ν_max < c`.
   - `photon_and_fermion_entropy_per_particle_bounds`: from `45 ζ_3 r_γ = 2 π⁴`, `135 ζ_3 r_F = 7 π⁴`, and `315 ζ_3 < 4 π⁴`, proves `7 < 2 r_γ` (`s_γ / (k_B n_γ) > 7/2`), `6 r_F = 7 r_γ`, and `r_γ < r_F`.
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 160 dps + mpmath 150 dps, Zero Quadrature)

1. `sympy_all_four_stage_t2_ring_defects_zero`: All four exact polynomial Stage-`T2` defects equal `0`.
2. `flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135`: Max relative discrepancy across all `31` certified quantities is `3.866e-151` (`< 1e-135`, `0` quadrature calls; deterministic Newton iterations for `x_λ, x_ν`).
3. `stefan_boltzmann_and_wien_roots_certified`: Certify exact SI 2019 `σ_SB = 5.670374419... × 10⁻⁸ W m⁻² K⁻⁴`, `x_λ = 4.9651142317...` (`|(x_λ - 5) e^{x_λ} + 5| < 1e-145`), `x_ν = 2.8214393721...` (`|(x_ν - 3) e^{x_ν} + 3| < 1e-145`), `x_ν / x_λ = 0.56825266... < 1`, `b_λ = 2.897771955... mm·K`, `b_ν = 58.78925758... GHz/K`.
4. `relativistic_fermion_boson_ratios_and_entropy_exact`: Certify `η(4)/ζ(4) = 7/8`, `η(3)/ζ(3) = 3/4`, `⟨E_γ⟩/(k_B T) = π⁴/(30 ζ(3)) = 2.70117803...`, `s_γ/(k_B n_γ) = 2π⁴/(45 ζ(3)) = 3.60157071... > 7/2`, and `s_F/(k_B n_F) = 7π⁴/(135 ζ(3)) = 4.20183250...` (`(7/6)` exact ratio!).
5. `cmb_and_solar_photosphere_certified`: Exact CMB (`2.72548 K`) `n_γ = 410.72 cm⁻³`, `ν_max = 160.23 GHz`, `λ_max = 1.0632 mm`, `s_γ/k_B = 1479.2 cm⁻³` (`s_tot/k_B = (43/22) s_γ/k_B = 2891.2 cm⁻³`), `Ω_γ h² = 2.4729 × 10⁻⁵`; Solar Photosphere (`5772 K`) `λ_max = 502.04 nm` vs `c/ν_max = 883.48 nm` (`1.76×` peak shift!).
6. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
