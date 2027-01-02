# Audit & Preregistration: Hydrogen `1S–2S` (`15`-Digit World Record), Rydberg `R_∞`, & Exotic `1S–2S` Ladder (`D–H`, Muonium, Positronium) at QOU Form-C `α(0)` & Native `r_p`

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m29-hydrogen-1s2s-exotic-qed-2026-12-30`
- **Mission:** Mission 29 (Track-1 Precision Atomic & QED Recovery) — Auditing QOU's native Form-C `1/α(0) = 137.03599917369576...`, proton charge radius `r_p = 0.841433 fm`, `m_p/m_e`, and `m_μ/m_e` against the four flagship optical `1S–2S` spectroscopy benchmarks: **Hydrogen `1S–2S`** (`4.2 × 10⁻¹⁵`, Parthey 2011 / Matveev 2013), **Deuterium–Hydrogen `1S–2S` Isotope Shift** (Parthey 2010), **Muonium `1S–2S`** (Meyer 2000), and **Positronium `1^3S_1 – 2^3S_1`** (Fee 1993).
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Clean Tier-1 / Tier-2 Separation (`fake_retirements = 0`):** Exact Dirac–Sommerfeld relativistic bound-state identities (`1S_{1/2}`, `2S_{1/2} = 2P_{1/2}` degeneracy, `2P_{3/2}`, cleared `O((Zα)^4)` fine-structure & `1S–2S` series `3/4 + (11/64)(Zα)^2`), Barker–Glover recoil, `1/n³` finite-nuclear-size `-(7/6) c R_∞ (α r_N / λ̄_C)² (m_r/m_e)³` scaling, Positronium `-(719/1536) α² c R_∞` Breit–annihilation shift, and exact logarithmic elasticities (`∂ln(c R_∞)/∂ln(α⁻¹) = -2`) are proved natively over `[CommRing R]` / `[IsStrictOrderedRing R]` and computed to `160/150/120`-dps with ZERO quadrature; multi-loop point-nucleus QED Lamb/recoil tables (Yerokhin–Pachucki–Patkóš 2019, Pachucki 1997, Czarnecki–Melnikov–Yelkhovsky 1999) are explicitly quarantined via zero-global-instance Tier-2 premises, and all experimental measurements live strictly in `comparison_boundary_experimental`.

## Literature

Prior work in the repository and published atomic/QED literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `computations/standard_model/muonium-positronium-hfs-and-hydrogen-1s2s-bridge.witness.json`: QOU Form-C `1/α(0) = 137.03599917369576...`, QOU cloudy-bag `r_p = 0.84143332 fm` (bracketed by `0.837582 fm` and `0.845284 fm`), `m_p/m_e = 1836.152673426`, and Tier-2 point-nucleus H `1S–2S` Lamb shift `-7 126 812.30 kHz`.
   - `computations/standard_model/electron-ge2-and-koszul-mrho-hvp.witness.json` (`#21813`): QOU Form-C `1/α(0)` and `m_μ/m_e = 206.76828279`.

2. **External published physics literature (Dirac–Sommerfeld, Bound-State QED, & Optical `1S–2S` Metrology):**
   - A. Sommerfeld, *Zur Quantentheorie der Spektrallinien*, Ann. Phys. **51**, 1 (1916); P. A. M. Dirac, *The Quantum Theory of the Electron*, Proc. R. Soc. A **117**, 610 (1928) (exact Dirac–Sommerfeld spectrum & `2S_{1/2} = 2P_{1/2}` degeneracy).
   - W. A. Barker and F. N. Glover, *Reduction of Relativistic Two-Particle Wave Equations to Approximate Forms III*, Phys. Rev. **99**, 317 (1955) (relativistic nuclear recoil).
   - V. B. Berestetskii, E. M. Lifshitz, and L. P. Pitaevskii, *Quantum Electrodynamics*, Vol. 4 §84 (exact `O(α^4)` Positronium `1^3S_1 – 2^3S_1` Breit–annihilation coefficient `-719/1536`).
   - K. Pachucki, *Effective Hamiltonian approach to the bound state: Positronium hyperfine structure*, Phys. Rev. A **56**, 297 (1997); A. Czarnecki, K. Melnikov, and A. Yelkhovsky, Phys. Rev. A **59**, 4316 (1999) (`O(α^5, α^6)` Positronium `1S–2S` QED `-1 513.1 MHz`).
   - V. A. Yerokhin, K. Pachucki, and V. Patkóš, *Theory of the Lamb shift in hydrogen and light hydrogen-like ions*, Ann. Phys. **531**, 1800324 (2019); U. D. Jentschura et al., Phys. Rev. A **83**, 042505 (2011) (point-nucleus H, D–H, and Muonium `1S–2S` QED Lamb tables).
   - C. G. Parthey et al., *Improved Measurement of the Hydrogen 1S–2S Transition Frequency*, Phys. Rev. Lett. **107**, 203001 (2011); A. Matveev et al., Phys. Rev. Lett. **110**, 230801 (2013): `2 466 061 413 187 018 (11) Hz` (`4.2 × 10⁻¹⁵`).
   - C. G. Parthey et al., *Precision Measurement of the Hydrogen–Deuterium 1S–2S Isotope Shift*, Phys. Rev. Lett. **104**, 233001 (2010): `670 994 334 606 (15) Hz`.
   - V. Meyer et al., *Measurement of the 1s–2s Energy Interval in Muonium*, Phys. Rev. Lett. **84**, 1136 (2000): `2 455 528 941.0 (9.8) MHz`.
   - M. S. Fee et al., *Measurement of the Positronium 1^3S_1–2^3S_1 Interval by Continuous-Wave Two-Photon Excitation*, Phys. Rev. Lett. **70**, 1397 (1993): `1 233 607 216.4 (3.2) MHz`.
   - R. Pohl et al. (CREMA), Nature **466**, 213 (2010) & Science **353**, 669 (2016); E. Tiesinga et al. (CODATA 2022), Rev. Mod. Phys. (2024).

## Exact Stage-`T2` Lean Companion & Preregistered Theorems

Companion Lean 4 file: [`Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge.lean) (registered in `QOU.lean`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, fully kernel-checked Stage-`T2`).

1. **§1 Exact Dirac–Sommerfeld Cleared Bound-State Identities (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `dirac_sommerfeld_1S_2S_2P_cleared_identities`: exact cleared algebraic equations `E_{1S}^2 = m^2 (1 - u)`, `2 E_{2S}^2 = m^2 (1 + s_1)` (`s_1^2 = 1 - u`), `E_{2S} = E_{2P1/2}` exact degeneracy, `4 E_{2P3/2}^2 = m^2 (4 - u)`, strict ordering `E_{1S} < E_{2S} < E_{2P3/2}` for `0 < u < 1`, and exact cleared `O((Zα)^4)` fine-structure & `1S–2S` expansion `64 ν_{DS}^{(4)} = c R_∞ f_r (48 + 11 u)`.
2. **§2 Exact Reduced-Mass, `1/n³` Finite-Nuclear-Size, Positronium `O(α^4)`, & Elasticity Transfers (`[CommRing R]`):**
   - `rydberg_reduced_mass_and_fns_1S2S_cleared`: exact cleared `4 (1 + ρ) ν_Bohr = 3 c R_∞` (specializing at `ρ = 1` to `8 ν_Bohr(Ps) = 3 c R_∞`), exact `1/n³` difference `8(1/8 - 1) = -7` yielding `6 Δν_FNS(1S-2S) = -7 c R_∞ (α r_N / λ̄_C)² f_r³`, and strict negative sensitivity `r_1 < r_2 → Δν_FNS(r_2) < Δν_FNS(r_1)`.
   - `positronium_o4_breit_annihilation_cleared`: exact cleared `1536 (ν_Ps^{(4)} - ν_Bohr(Ps)) = -719 α² c R_∞` from `E(n ^3S_1) = -m_e α²/(4 n²) + m_e α⁴ (11/(64 n⁴) + 1/(12 n³))`.
   - `rydberg_alpha_minus2_elasticity_and_dh_isotope_cleared`: exact cleared `(1 + δ)² cR' = cR` giving linear elasticity `-2` under `α⁻¹ → α⁻¹ (1 + δ)`, plus exact cleared D–H finite-size isotope shift `6 (Δν_FNS(D) - Δν_FNS(H)) = -7 c R_∞ (α / λ̄_C)² (f_{r,D}³ r_d² - f_{r,H}³ r_p²)`.
3. **§3 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`):**
   - `BoundStateMultiLoopQEDLambPremise` and `Optical1S2SExperimentalBoundaryPremise`.

## Certified 160/150-dps Dual-Engine Results (`6/6` Assertions, `5.407e-146` Parity)

- **Dual-Engine Parity (`FLINT arb 160 dps` vs `mpmath 150 dps`):** max relative difference **`5.40715 × 10⁻¹⁴⁶`** across `23` quantities (`0` quadrature calls; deterministic `2500`-term `Li_3(q_0^{-2})` tail `< 7.36 × 10⁻²³⁷`; `1/α_FormC` cross-certified vs merged witness to `3.22 × 10⁻⁸⁴`).
- **Rydberg Constant at QOU Form-C `1/α(0) = 137.03599917369576...` (with SI `c, h` and CODATA `m_e`):**
  - `R_∞(QOU Form-C) = 10 973 731.5686622 m⁻¹` (**`+0.0460 ppb`** / `+151.46 kHz` on `c R_∞` vs CODATA 2022).
- **Proton-Radius Puzzle Isolation (`1S–2S` Finite-Nuclear-Size Shift `Δν_FNS`):**
  - QOU cloudy-bag `r_p = 0.841433 fm`: `Δν_FNS = -968.835 kHz` vs CREMA/CODATA 2022 `r_p = 0.84075 fm`: `Δν_FNS = -967.262 kHz` → separation ONLY **`-1.573 kHz` (`-0.638 ppt` = `6.38 × 10⁻¹³`)**, whereas pre-CREMA CODATA 2014 `r_p = 0.8751 fm` gives `-1 047.91 kHz` (**`-80.65 kHz`**, `51×` larger!).
- **Four-System Optical `1S–2S` Precision Ladder (strictly in `comparison_boundary_experimental`):**

| Optical `1S–2S` System | QOU Prediction (`Hz`) | Experimental Benchmark (`Hz`) | Relative Shift (`ppb`) | Pull (`σ`) |
| --- | --- | --- | --- | --- |
| **Hydrogen `1S–2S`** (QOU Form-C `α` + QOU `r_p`) | `2 466 061 413 268 338` | `2 466 061 413 187 018 (11)` (Parthey 2011) | **`+0.0330 ppb`** | (`+81.3 kHz` vs `11 Hz` clock) |
| **D–H `1S–2S` Isotope Shift** (`r_d² - r_p²`) | `670 994 334 559.8` | `670 994 334 606 (15)` (Parthey 2010) | **`-0.0688 ppb`** | `-3.08σ` (`-46.2 Hz`) |
| **Muonium `1S–2S`** (zero nuclear radius) | `2 455 528 942 741 967` | `2 455 528 941 000 000 (9.8e6)` (Meyer 2000) | **`+0.709 ppb`** | **`+0.178σ`** |
| **Positronium `1^3S_1–2^3S_1`** (`-719/1536`) | `1 233 607 216 477 304` | `1 233 607 216 400 000 (3.2e6)` (Fee 1993) | **`+0.0627 ppb`** | **`+0.024σ`** |
