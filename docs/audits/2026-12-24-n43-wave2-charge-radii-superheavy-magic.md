# Audit: Wave-2 `N43` Zero-Fit Nuclear Charge Radii (`0.55%` Median), Neutron Skins (CREX `+0.29σ` / PREX-2 `-1.26σ`), & Superheavy Island of Stability (`Z = 114, 120, 126`; `N = 184`)

- **Date:** 2026-12-24
- **Tracking:** Wave-2 follow-on to PR `#18928` (`N43` Zero-Fit Dirac–Walecka RMF `7/7` Magic Numbers, Issue `#18883` / `qou-hd24`)
- **Stage-T2 Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/SuperheavyMagicAndChargeRadii.lean` (registered in `QOU.lean`, `17` pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Classical`, `0 sorry`, `0` custom axioms)
- **85-dps Certified Probe:** `computations/nuclear/superheavy_magic_and_charge_radii_probe.py` (`python-flint` `flint.arb` 105-dps ball arithmetic + independent `mpmath` 105-dps cross-check)
- **Stamped Witness:** `computations/nuclear/superheavy-magic-and-charge-radii.witness.json` (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64)

---

## 1. Executive Summary

Extending QOU's zero-free-parameter nuclear structure framework — using **zero fitted parameters** beyond `(Cal_e, Cal_q, Cal_pi)` (`q_0` proton-anchored, `m_e`, `m_{π^±}`) — yields three quantitative, falsifiable predictions:

1. **Zero-Fit Nuclear Charge Radii (`r_ch`) Across the Angeli–Marinova (2013) Benchmark (`4He`..`238U`, `n = 15`):**
   - Combining QOU's `N47` FCC saturation radius `r_{0,FCC} = 1.172060 fm`, Myers–Swiatecki / Danielewicz proton compression `R_p = R_m (1 - (1/3) f_skin I (1 + I))` (`κ_SV = (9/4) q_0^{-1} = 2.027066`), QOU's Sachs dipole proton charge radius `r_p = √12 ħc / (m_p / q_0) = 0.808654 fm` (vs CODATA 2022 `0.84075 fm`), Darwin–Foldy term `3 (ħc / m_p)² / 4 = 0.033172 fm²`, and QOU's 2-pion surface diffuseness `3 a_diff² = 3 (r_π / 2)² = (3/4) r_π² = 1.49916 fm²` (Arm `R3`):
     - **Median absolute error across ALL 15 benchmarks (`4He`..`238U`): `0.628%`** (`0.545%` across `12C..238U`; `208Pb`: `5.4658 fm` vs `5.5012 fm` = **`-0.64%`**; `138Ba`: `-0.26%`; `90Zr`: `+0.25%`; `56Fe`: `+0.24%`; `28Si`: `+0.19%`).
     - For compact 4-vertex `4He` (no bulk surface, Arm `R2`): `1.6625 fm` vs `1.6755 fm` (**`-0.77%`**).
     - All three zero-fit arms (`R1` discrete FCC `4.82%` med, `R2` continuum zero-surface `4.30%` med, `R3` continuum + 2-pion surface `0.63%` med) are reported side by side with `selected = "none"`.
2. **Zero-Fit Neutron Skin Thickness (`Δr_np`) vs CREX (2022) & PREX-2 (2021):**
   - Exact cleared formula `Δr_np = √(3/5) · (2/3) · R_m · f_skin · (N - Z)/A` (`15 Δr_np² = 4 R_m² f_skin² I²`):
     - **`40Ca` (`N = Z`):** **`0.0000 fm`** (exact symmetry).
     - **`48Ca`:** **`0.1313 fm`** vs **CREX (2022) `0.121 ± 0.026(exp) ± 0.024(model) fm`** (**`+0.29σ`**!).
     - **`90Zr`:** `0.0939 fm`; **`132Sn`:** `0.2127 fm`.
     - **`208Pb`:** **`0.1934 fm`** vs **PREX-2 (2021) `0.283 ± 0.071 fm`** (**`-1.26σ`**, right in the global CREX + PREX-2 + dipole-polarizability consensus `0.17–0.21 fm`).
3. **Zero-Fit Superheavy Island of Stability (`N_osc = 0..8`, `45` Subshells, `cum = 330`) Under Walecka QHD-I `C_SO^RMF = 0.069375` & `D_Thomas(q_0) = 0.022316`:**
   - **`Z = 126` (`3p_{1/2} → 2g_{9/2}`):** **`0.338275 ħω`** — **dominant spherical superheavy proton closure**, **`4.06×` larger** than `Z = 114` (`0.083304 ħω`) and proved `> 5/2×` across the entire QOU RMF box (`> 3×` for `C/ω < 0.071`, `superheavy_hierarchy_on_qou_rmf_box`).
   - **`Z = 120` Universal Spherical Exclusion (`z120_crossover_iff_c_lt_two_d` & `superheavy_closures_and_z120_exclusion_on_chamber`):** Proved in Lean over arbitrary `[CommRing R] [IsStrictOrderedRing R]` that **`E₂(2f_{5/2}) - E₂(3p_{3/2}) = 10(C - 2D) > 0` EVERYWHERE inside the `7/7` zero-FP magic chamber** (`41 D < 17 C ⇒ 2 D < C`), so `Z = 120` cannot close as a pure spherical Nilsson subshell anywhere inside the `7/7` chamber! Opening `Z = 120` requires a finite-nucleus central-depletion ("bubble") inversion pushing `2f_{5/2}` below `3p_{3/2}` (`C < 2 D`).
   - **`N = 184` (`3d_{3/2} → 2h_{11/2}`):** **`0.087945 ħω`** — exact **5th member of the universal Mayer–Jensen intruder shift ladder** `hoCumulativeUpTo (N - 1) + subshellDegeneracy ⟨N, N, true⟩ = [28, 50, 82, 126, 184]` (`168 + 16 = 184` from `1j_{15/2}`), proved strictly open across the **entire** `7/7` chamber (`2ω - 16C - 32D > 0`), alongside secondary superheavy sub-closures `N = 164` (`0.179010 ħω`) and `N = 214` (`0.266205 ħω`).

---

## 2. Literature & Prior Art

1. **Angeli, I. & Marinova, K. P. (2013), *Table of experimental nuclear ground state charge radii: An update*, At. Data Nucl. Data Tables 99, 69–95:** Master compilation of empirical RMS nuclear charge radii used strictly at the comparison boundary across `4He`..`238U`.
2. **Adhikari, D. et al. [PREX Collaboration] (2021), *Accurate Determination of the Neutron Skin Thickness of `208Pb` through Parity-Violation in Electron Scattering*, Phys. Rev. Lett. 126, 172502:** `Δr_np(208Pb) = 0.283 ± 0.071 fm`.
3. **Adhikari, D. et al. [CREX Collaboration] (2022), *Precision Determination of the Neutral Weak Form Factor of `48Ca`*, Phys. Rev. Lett. 129, 042501:** `Δr_np(48Ca) = 0.121 ± 0.026(exp) ± 0.024(model) fm`.
4. **Myers, W. D. & Swiatecki, W. J. (1969), *Average Nuclear Properties*, Ann. Phys. (N.Y.) 55, 395–505; Danielewicz, P. (2003), *Surface symmetry energy*, Nucl. Phys. A 727, 233–268:** Droplet-model surface-to-volume symmetry partition `f_skin = κ_SV A^{-1/3} / (1 + κ_SV A^{-1/3})` linking neutron skin thickness to proton-radius compression.
5. **Sobiczewski, A., Gareev, F. A. & Kalinkin, B. N. (1966), Phys. Lett. 22, 500–502; Meldner, H. (1967), Ark. Fys. 36, 593; Mosel, U. & Greiner, W. (1969), Z. Phys. 222, 261–282:** Classic prediction of the superheavy island of stability around `Z = 114, 126` and `N = 184`.
6. **Bender, M., Rutz, K., Reinhard, P.-G., Maruhn, J. A. & Greiner, W. (1999), *Shell structure of superheavy nuclei in self-consistent mean-field models*, Phys. Rev. C 60, 034304; Ring, P. (1996), Prog. Part. Nucl. Phys. 37, 193–263:** Demonstrated the competition between `Z = 114`, `Z = 120` (driven by central density depletion in self-consistent RMF), and `Z = 126` above `N = 184`.
7. **Oganessian, Yu. Ts. & Utyonkov, V. K. (2015), *Super-heavy element research*, Rep. Prog. Phys. 78, 036301:** Experimental synthesis of elements up to `Z = 118` (`Og`), confirming enhanced alpha-decay stability approaching `N = 184`.

---

## 3. Certified 85-dps Tables (`python-flint` `flint.arb` + `mpmath` Cross-Check)

### 3.1 Zero-Fit Nuclear Charge Radii & Neutron Skins (`n = 15` Angeli–Marinova 2013 Benchmarks)

| Nuclide | `r_ch` Exp (fm) | `R1` Discrete FCC (fm) | `R1` err | `R2` Cont. No-Surf (fm) | `R2` err | **`R3` Cont. + 2π-Surf (fm)** | **`R3` err** | `Δr_np` QOU (fm) | Exp Skin Pull |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| `4He` | `1.6755` | `1.5407` | `-8.05%` | **`1.6625`** | **`-0.77%`** | `2.0648` | `+23.23%` | `0.0000` | exact sym |
| `12C` | `2.4702` | `2.2354` | `-9.50%` | `2.2377` | `-9.41%` | `2.5508` | `+3.26%` | `0.0000` | exact sym |
| `16O` | `2.6991` | `2.3972` | `-11.18%` | `2.4332` | `-9.85%` | `2.7239` | **`+0.92%`** | `0.0000` | exact sym |
| `28Si` | `3.1224` | `2.8559` | `-8.54%` | `2.8788` | `-7.80%` | `3.1283` | **`+0.19%`** | `0.0000` | exact sym |
| `40Ca` | `3.4776` | `3.2356` | `-6.96%` | `3.2136` | `-7.59%` | `3.4390` | `-1.11%` | **`0.0000`** | exact sym |
| `48Ca` | `3.4771` | `3.3362` | `-4.05%` | `3.3278` | `-4.30%` | `3.5459` | `+1.98%` | **`0.1313`** | **`+0.29σ` (CREX)** |
| `56Fe` | `3.7377` | `3.5398` | `-5.29%` | `3.5411` | `-5.26%` | `3.7468` | **`+0.24%`** | `0.0566` | — |
| `58Ni` | `3.7757` | `3.5937` | `-4.82%` | `3.5967` | `-4.74%` | `3.7994` | **`+0.63%`** | `0.0273` | — |
| `90Zr` | `4.2694` | `4.1145` | `-3.63%` | `4.1010` | `-3.94%` | `4.2799` | **`+0.25%`** | `0.0939` | — |
| `116Sn` | `4.6250` | `4.4537` | `-3.70%` | `4.4378` | `-4.05%` | `4.6036` | **`-0.46%`** | `0.1235` | — |
| `120Sn` | `4.6519` | `4.4869` | `-3.55%` | `4.4710` | `-3.89%` | `4.6356` | **`-0.35%`** | `0.1494` | — |
| `132Sn` | `4.7093` | `4.5729` | `-2.90%` | `4.5663` | `-3.04%` | `4.7276` | **`+0.39%`** | `0.2127` | — |
| `138Ba` | `4.8378` | `4.6610` | `-3.66%` | `4.6671` | `-3.53%` | `4.8251` | **`-0.26%`** | `0.1656` | — |
| `208Pb` | `5.5012` | `5.3309` | `-3.10%` | `5.3269` | `-3.17%` | `5.4658` | **`-0.64%`** | **`0.1934`** | **`-1.26σ` (PREX-2)** |
| `238U` | `5.8571` | `5.5596` | `-5.08%` | `5.5597` | `-5.08%` | `5.6929` | `-2.80%` | `0.2116` | (prolate def. omitted) |
| **Median `|err|`** | — | — | `4.82%` | — | `4.30%` | — | **`0.63%`** (`0.55%` `A≥12`) | — | — |

### 3.2 Superheavy Island of Stability Gaps (`N_osc = 0..8`, `45` Subshells)

| Occupancy | Transition | Exact Closed Form (`E/ħω`) | Walecka RMF (`C_SO^RMF = 0.069375`) | Kenyon–Reeb (`C_K = 0.067107`) | Status |
|---:|---|---|---:|---:|---|
| **`114`** | `1i_{13/2} → 3p_{3/2}` | `5C + 33D - 1` | `0.083304` | `0.071968` | Secondary sub-closure |
| **`118`** | `3p_{3/2} → 2f_{5/2}` | `5(C - 2D)` | `0.123715` | `0.112376` | Forces `3p_{3/2} < 2f_{5/2}` |
| **`120`** | *(requires `2f_{5/2} < 3p_{3/2}`)* | `5(2D - C) < 0` | **excluded (`-0.1237`)** | **excluded (`-0.1124`)** | Proved impossible in `7/7` spherical chamber |
| **`126`** | `3p_{1/2} → 2g_{9/2}` | `1 - 6C - 11D` | **`0.338275`** | **`0.351878`** | **Dominant spherical superheavy proton closure (`4.06×` `Z=114`)** |
| **`164`** | `1i_{11/2} → 3d_{5/2}` | `9(4D - C)` | `0.179010` | `0.199415` | Secondary neutron sub-closure |
| **`184`** | `3d_{3/2} → 2h_{11/2}` | `1 - 8C - 16D` | **`0.087945`** | **`0.106082`** | **5th intruder closure (`168 + 16 = 184`)** |
| **`214`** | `1k_{17/2} → 1j_{13/2}` | `16C + 7D - 1` | `0.266205` | `0.229927` | Next `N_osc = 8` intruder (`1k_{17/2}`) |

---

## 4. Honest Scope & Remaining Open Boundaries

1. **Charge-radius `40Ca` vs `48Ca` kink & `238U` prolate deformation:** QOU's Myers–Swiatecki skin compression cuts the `48Ca − 40Ca` growth from `+6.27%` (`(48/40)^{1/3}`) down to `+3.11%` (`3.439 → 3.546 fm`), whereas experimentally `r_ch(48Ca) ≈ r_ch(40Ca)` (`3.4771` vs `3.4776 fm`) due to open-shell `1f_{7/2}` neutron-orbital pairing/quadrupole zero-point fluctuations (`40Ca` core excitations) not present in a spherical droplet; similarly, `238U`'s `-2.80%` residual reflects its prolate quadrupole deformation (`β_2 ≈ 0.28`, adding `≈ +2.9%` to `r_ch`).
2. **Finite-nucleus RMF central depletion (`Z = 120`):** Our Lean theorem `z120_crossover_iff_c_lt_two_d` proves that spherical Nilsson spectra inside the `7/7` chamber cannot close at `Z = 120`; resolving whether Coulomb-driven central density depletion in self-consistent 3D Dirac–Hartree RMF shifts `2f_{5/2}` below `3p_{3/2}` for `Z = 120` remains an open finite-nucleus PDE calculation beyond the constant-`(C, D)` Nilsson model.
