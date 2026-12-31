# Audit & Preregistration: Exact Closed-Form 1/2/3-Loop Analytic QED Electron `g - 2` (`0.13 ppb`, 12 Significant Digits) & 4/5-Loop Truncation-Error Certification at QOU Form-C `α(0)`

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m27-electron-g2-3loop-exact-2026-12-30`
- **Mission:** Mission 27 (Track-1 Standard-Model 12-Digit Precision Recovery) — Exact closed-form 1/2/3-loop analytic QED `a_e` (`C_2, C_4, C_6` via deterministic `Li_4(1/2)` series, `0` quadrature), exact 4/5-loop alternating truncation-error certification, exact `α/π`-perturbation transfer, and `Rb` vs `Cs` vs `Fan 2023` audit strictly at QOU Form-C `1/α(0) = 137.0359991737...` (`#21813`, `#21857`).
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Clean Separation & Quarantine (`fake_retirements = 0`):** Exact closed-form 1/2/3-loop analytic coefficients `C_2` (Schwinger), `C_4` (Petermann–Sommerfield), and `C_6` (Laporta–Remiddi, cleared denominator `25920`) are proved over `[CommRing R]` and computed to `170/160`-dps with ZERO external fit and ZERO quadrature (`600`-term deterministic `Li_4(1/2)` series, tail `< 1.85e-192`); 4/5-loop numerical coefficients (`C_8` Laporta 2017, `C_{10}` Aoyama–Kinoshita–Nio 2019 & Volkov 2024), mass-dependent `(m_e/m_μ)^2, (m_e/m_τ)^2`, hadronic (`#21813`), and electroweak (`3.59 × 10⁻¹⁴`) terms are explicitly quarantined via zero-global-instance Lean premises, and all external experimental targets (`Fan+2023`, `Morel+2020`, `Parker+2018`, `CODATA 2022`) live strictly in `comparison_boundary_experimental`.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `computations/standard_model/electron-ge2-and-koszul-mrho-hvp.witness.json` (`#21813`): QOU Form-C `1/α(0) = 137.03599917369576...`, QOU Koszul `a_e^{HVP,LO} = 1.88407 × 10⁻¹²`, and 2-loop EW `a_e^{EW,2L} = 3.58845 × 10⁻¹⁴`.
   - `computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json` (`#21857`): proton-pinned `q_0` and Form-C `1/α(0)`.

2. **External published physics literature (Analytic QED, 4/5-Loop Theory, & Experimental Metrology):**
   - **Exact Analytic 1/2/3-Loop Universal QED:**
     - J. Schwinger, *On Quantum-Electrodynamics and the Magnetic Moment of the Electron*, Phys. Rev. **73**, 416 (1948) (`C_2 = 1/2`).
     - A. Petermann, Helv. Phys. Acta **30**, 407 (1957); C. M. Sommerfield, Phys. Rev. **107**, 328 (1957) (`C_4 = 197/144 + π²/12 - (π²/2) ln 2 + (3/4) ζ(3) = -0.328478965579...`).
     - S. Laporta and E. Remiddi, *The analytical value of the electron (g-2) at order α³ in QED*, Phys. Lett. B **379**, 283 (1996) (`C_6 = +1.181241456587200...`).
   - **4/5-Loop Universal QED & Non-QED Corrections:**
     - S. Laporta, *High-precision calculation of the 4-loop contribution to the electron g-2 in QED*, Phys. Lett. B **772**, 232 (2017) (`C_8 = -1.912245764926445574...`).
     - T. Aoyama, T. Kinoshita, and M. Nio, *Theory of the Anomalous Magnetic Moment of the Electron*, Atoms **7**, 28 (2019) (`C_{10}^{\mathrm{AKN19}} = +6.737 ± 0.159`).
     - S. Volkov, Phys. Rev. D **110**, 036001 (2024) (`C_{10}^{\mathrm{Volkov24}} = +5.891 ± 0.126`).
   - **Flagship Experimental Measurements:**
     - X. Fan, T. G. Myers, B. A. D. Sukra, and G. Gabrielse, *Measurement of the Electron Magnetic Moment*, Phys. Rev. Lett. **130**, 071801 (2023): `a_e = 1159652180.59(13) × 10⁻¹²` (`0.11 ppb`!).
     - L. Morel, Z. Yao, P. Cladé, and S. Guellati-Khélifa, Nature **588**, 61 (2020): `α_Rb^{-1} = 137.035999206(11)`.
     - R. H. Parker, C. Yu, W. Zhong, B. Estey, and H. Müller, Science **360**, 191 (2018): `α_Cs^{-1} = 137.035999046(27)` (`5.49σ` tension vs `Rb`).
     - E. Tiesinga et al. (CODATA 2022), Rev. Mod. Phys. (2024): `α^{-1} = 137.035999177(21)`.

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge.lean).

1. **§1 Exact Cleared 1-, 2-, and 3-Loop Analytic Universal QED Identities (`[CommRing R]`):**
   - `qed_universal_1_2_3_loop_cleared_decompositions`: exact integer-cleared `2 C_2 = 1`, `144 C_4 = 197 + 12 π² - 72 π² ln 2 + 108 ζ(3)`, and `25920 C_6 = 29880 π² ζ(3) - 232200 ζ(5) + 864000 Li_4(1/2) + 36000 ln⁴ 2 - 36000 π² ln² 2 - 2868 π⁴ + 200160 ζ(3) - 858240 π² ln 2 + 547232 π² + 141295`.
2. **§2 Exact Alternating Partial-Sum Bracketing & 4/5-Loop Remainder Bounds (`[LinearOrder R] [IsStrictOrderedRing R]`):**
   - `qed_alternating_partial_sum_bracketing`: proves exact alternating sandwich `0 < S_2 < S_4 < S_5 < S_3 < S_1`, exact 3-loop remainder bound `0 < S_3 - S_5 < (-C_8) x⁴`, and exact 4-loop remainder `S_5 - S_4 = C_{10} x⁵ > 0`.
3. **§3 Exact Cleared `α/π`-Perturbation Transfer & `Rb`–`QOU`–`Cs` Strict Bracketing:**
   - `qed_alpha_perturbation_transfer_exact` and `qed_rb_qou_cs_strict_bracketing`: exact 5th-order polynomial shift `a(x(1 + dx)) - a(x)` over `[CommRing R]` and strict monotonicity `x_Rb < x_QOU < x_Cs → a(x_Rb) < a(x_QOU) < a(x_Cs)`.
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**

## Certified 170/160-dps Dual-Engine Results (`9/9` Assertions, `6.755e-147` Parity)

- **Dual-Engine Parity (`FLINT arb 170 dps` vs `mpmath 160 dps`):** max relative difference **`6.75532 × 10⁻¹⁴⁷`** across `29` quantities (`0` quadrature calls; deterministic `600`-term `Li_4(1/2)` and `2600`-term `Li_3(q_0^{-2})` tail bounds `< 1.847 × 10⁻¹⁹²`).
- **Exact Analytic 1/2/3-Loop Universal Coefficients:**
  - `C_2 = +0.5`
  - `C_4 = -0.3284789655791937845821728...` (cleared `144 C_4` residual `0e-167`)
  - `C_6 = +1.18124145658720000627475398...` (`Li_4(1/2) = 0.51747906167389938633...`; cleared `25920 C_6` residual `0e-151`)
- **4/5-Loop Remainder Certification at QOU Form-C `1/α(0) = 137.03599917369576...` (`-0.0241 ppb` / `-0.157σ` vs CODATA 2022):**
  - Alternating sandwich verified: `0 < S_2 < S_4 < S_5 < S_3 < S_1`, with linear elasticity `E_α = 0.99849708225...`.
  - 3-loop remainder `S_3 - S_5 = +5.521243 × 10⁻¹¹` (`47.61 ppb` = `424.7×` Fan 2023 uncertainty) — proving 4-loop `C_8` is mandatory for 12-digit accuracy.
  - 4-loop remainder `S_5 - S_4 = +4.555582 × 10⁻¹³` (`0.393 ppb` = `3.504×` Fan 2023 uncertainty) — proving 5-loop `C_{10}` is mandatory at `0.11 ppb`.
  - `C_{10}` AKN19 vs Volkov24 shift = `5.721 × 10⁻¹⁴` (`0.440σ` of Fan 2023).
- **Cross-Certification vs Merged `#21813`:** `1/α_FormC` matches to `3.22 × 10⁻⁸⁴`; all 5 benchmark arms (`AE1/AE2/AE5/AE6/AE7`) match to `3.51 × 10⁻²⁸` (exact up to `#21813`'s 14-digit serialization of `a_e^{EW,2L} = 3.5884470118313 × 10⁻¹⁴`).
- **12-Significant-Digit `a_e` vs Fan et al. 2023 (`1159652180.59 ± 0.13 × 10⁻¹²`, strictly in `comparison_boundary_experimental`):**

| Benchmark Arm (`1/α` input + 5-loop + HVP) | `a_e × 10¹²` | Shift vs Fan 2023 | Pull (`σ`) |
| --- | --- | --- | --- |
| **QOU Form-C + AKN19 + QOU HVP `K1`** | **`1159652180.5388`** | **`-44.1 ppt` (`-0.044 ppb`)** | **`-0.394σ`** |
| QOU Form-C + Volkov24 + QOU HVP `K1` | `1159652180.4816` | `-93.5 ppt` | `-0.834σ` |
| QOU Form-C + AKN19 + ext HVP (`1.860e-12`) | `1159652180.5147` | `-64.9 ppt` | `-0.579σ` |
| CODATA 2022 + AKN19 + QOU HVP `K1` | `1159652180.5109` | `-68.2 ppt` | `-0.609σ` |
| Morel 2020 (`Rb-87`) + AKN19 + QOU HVP `K1` | `1159652180.2658` | `-279.5 ppt` | `-2.493σ` |
| Parker 2018 (`Cs-133`) + AKN19 + QOU HVP `K1` | `1159652181.6178` | `+886.3 ppt` | `+7.906σ` |

Strict monotonic ordering `a_e(Rb 2020) < a_e(CODATA 2022) < a_e(QOU Form-C) < a_e(Cs 2018)` holds identically: QOU's zero-fit Form-C `α(0)` lands cleanly inside the `+5.488σ` `Rb`-vs-`Cs` recoil tension, within `-0.157σ` of CODATA 2022 and `-0.394σ` (`-0.044 ppb`) of Fan et al. (2023).
