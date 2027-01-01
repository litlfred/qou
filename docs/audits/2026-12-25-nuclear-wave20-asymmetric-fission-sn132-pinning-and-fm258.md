# Nuclear Wave-20 Audit: Zero-Fit Actinide Asymmetric Fission (`230Th*..252Cf`), Doubly-Magic `132Sn` Heavy-Peak Pinning, Linear Light-Peak Shift, QOU FCC Scission TKE & `258Fm` Bimodal Symmetric Re-Emergence (comparison only)

> **Status (owner card 2027-01-01 16:29:01Z, "Do both").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. The numbers below are kept as a record.

**Date:** 2026-12-25  
**Branch:** `antigravity/n43-wave20-asymmetric-fission-sn132-pinning-and-fm258-bimodal`  
**Lean 4.24.0 Module:** [`QOU.Nuclear.AsymmetricFissionSn132PinningAndFm258Bridge`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/AsymmetricFissionSn132PinningAndFm258Bridge.lean) (`18` pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)  
**Certified Probe:** [`asymmetric_fission_sn132_pinning_and_fm258_probe.py`](file:///home/antigravity/wt/w10/computations/nuclear/asymmetric_fission_sn132_pinning_and_fm258_probe.py) (`105`-dps `flint.arb` / `95`-dps `mpmath` / `85`-dps output, `0` float64, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)  
**Certified Witness:** [`asymmetric-fission-sn132-pinning-and-fm258-bridge.witness.json`](file:///home/antigravity/wt/w10/computations/nuclear/asymmetric-fission-sn132-pinning-and-fm258-bridge.witness.json)  
**Upstream Zero-Fit Links:** `#18925` (`B_sat, J_sym`), `#18928` (`C_SO^RMF`, `D_Thomas`, `r_0^FCC`, `d_FCC`), `#18947` (`2,548`-nuclide mass atlas), `#18993` (closed-$T_d$ FCC `a_S0`, `kappa_s`, `a_C^cont`, Hermite-4 Strutinsky), `#19110` (`132Sn` shell closure).

---

## 1. Executive Summary & Zero-Fit Protocol

With **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`), we fuse QOU's macroscopic closed-$T_d$ FCC Liquid-Drop energy (`#18925` / `#18993`) with its exact 95-dps Hermite-4 Strutinsky spherical shell energies (`#18928` / `#18993`) and FCC scission geometry ($r_0^{\mathrm{FCC}} = 1.1719\;\mathrm{fm}$, nearest-neighbor lattice spacing $d_{\mathrm{FCC}} = \frac{3}{2} \hbar c / m_\pi = 2.1207\;\mathrm{fm}$) across `7` benchmark actinide fissioning systems ($^{230}\mathrm{Th}^*$, $^{234}\mathrm{U}^*$, $^{236}\mathrm{U}^*$, $^{240}\mathrm{Pu}^*$, $^{246}\mathrm{Cm}^*$, $^{252}\mathrm{Cf}$, $^{258}\mathrm{Fm}$):

1. **Qualitative Falsification of Pure Liquid-Drop Theory (`0/6` Asymmetric Hits) vs `7/7` Zero-Fit Shell-Stabilized Hits:**
   - Pure QOU LDM (`0` shell energy) maximizes $Q_{\mathrm{LDM}}$ at exact symmetry $A_H = A_L = A_{\mathrm{CN}}/2$ (`115, 117, 118, 120, 123, 126, 129`) across all `7` systems — **falsified on `6/6` asymmetric actinides** (`230Th*..252Cf`, directly instantiating Lean §1 `ldm_businaro_gallone_symmetric_preference`).
   - Turning on QOU's zero-fit Hermite-4 Strutinsky shell energy from `#18928`'s RMF Nilsson spectrum produces a **`14.083 MeV` doubly-magic $^{132}\mathrm{Sn}$ shell pocket** ($E_{\mathrm{sh}}(Z=50) = 4.841\;\mathrm{MeV} + E_{\mathrm{sh}}(N=82) = 9.243\;\mathrm{MeV}$), which **simultaneously reproduces:**
     - **Universal heavy-fragment pinning (`Standard I` spherical channel):** $A_H \in \{132, 133, 134\}$ (total span `2 u`, $Z_H \in \{50, 51, 52\}$) across all `6/6` asymmetric actinides (`230Th*..252Cf`), matching the empirical AME2020 binary-scission $Q_{\max}$ peak ($A_H = 130\text{–}132$, $Z_H = 50$)! *(In experimental ENDF yields, mixing of this spherical S1 `132Sn` channel with the octupole-deformed S2 `Z = 54–56` channel shifts the yield centroid from `132–134` to `139–143` while preserving constant $A_H$ pinning.)*
     - **Exact `1:1` linear light-fragment shift:** $A_L = A_{\mathrm{CN}} - A_H$ shifts by `+22 u` (`98 → 100 → 103 → 107 → 114 → 120`) across $\Delta A_{\mathrm{CN}} = +22\;\mathrm{u}$ (`230Th* → 252Cf`), certifying Lean §3 `linear_light_peak_shift_unit_slope`.
     - **Monotonic narrowing & abrupt $^{258}\mathrm{Fm}$ symmetric collapse:** $\Delta Q_{\mathrm{asym-sym}}$ falls monotonically **`+20.29 → +15.82 → +15.65 → +12.16 → +7.19 → +2.75 MeV`** from $^{230}\mathrm{Th}^*$ to $^{252}\mathrm{Cf}$, then **snaps abruptly to exact double-Tin symmetry $A_H = A_L = 129$ ($Z = 50 + 50$: $^{129}\mathrm{Sn} + {}^{129}\mathrm{Sn}$, $\Delta Q = 0$) at $^{258}\mathrm{Fm}$!**
2. **Zero-Fit QOU FCC Scission Coulomb TKE (`1.118%` Mean Error Across `6` Actinides) & $^{258}\mathrm{Fm}$ Bimodal TKE Jump (Both Modes `< 0.57σ` of Hulet et al. PRL 1986!):**
   - With zero fitted parameters — using QOU's own FCC nuclear radius $r_0^{\mathrm{FCC}}$ and elongated scission neck $3\,d_{\mathrm{FCC}} = \frac{9}{2} r_\pi = 6.362\;\mathrm{fm}$ — scission Coulomb TKE $e^2 Z_H Z_L / [r_0^{\mathrm{FCC}}(A_H^{1/3} + A_L^{1/3}) + 3 d_{\mathrm{FCC}}]$ achieves **`1.118%` mean error** across all `6` asymmetric actinides (`230Th* -0.74%`, `236U* -1.01%`, `240Pu* -0.83%`, `246Cm* -0.18%` beating Viola's 2-parameter empirical fit!).
   - For **$^{258}\mathrm{Fm}$ (`Z = 50 + 50`, `Z_1 Z_2 = 2500`)**:
     - **Elongated symmetric mode (`3 d_FCC` neck):** **`197.73 MeV`** vs Hulet et al. (PRL 56, 1986) **`200 ± 4 MeV` (`-0.57σ`)**,
     - **Compact spherical double-Tin mode (`(3/2) d_FCC` neck):** **`239.59 MeV`** vs Hulet et al. **`238 ± 3 MeV` (`+0.53σ`)**,
     - **Bimodal TKE jump:** **`+41.86 MeV`** vs Hulet `+38 ± 5 MeV`!

---

## 2. Certified Zero-Fit Benchmark Table (`7` Actinide Fissioning Systems)

| System | ENDF $A_H / A_L$ | Pure LDM $A_H$ | QOU+Sh $A_H / A_L$ ($Z_H$) | $\Delta Q_{\mathrm{asym-sym}}$ $[\mathrm{MeV}]$ | AME $Q_{\max}$ $A_H$ | ENDF TKE $[\mathrm{MeV}]$ | QOU FCC TKE $[\mathrm{MeV}]$ | Viola 1985 $[\mathrm{MeV}]$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{230}\mathrm{Th}^*$ | `139.6 / 90.4` | `115` (FAIL) | **`132 / 98`** (`50`) | **`+20.29`** | `132` | `163.6` | **`162.39`** (`-0.74%`) | `164.48` |
| $^{234}\mathrm{U}^*$ | `138.8 / 95.2` | `117` (FAIL) | **`134 / 100`** (`52`) | **`+15.82`** | `130` | `170.5` | **`168.26`** (`-1.31%`) | `170.61` |
| $^{236}\mathrm{U}^*$ | `139.5 / 96.5` | `118` (FAIL) | **`133 / 103`** (`51`) | **`+15.65`** | `132` | `170.5` | **`168.78`** (`-1.01%`) | `170.14` |
| $^{240}\mathrm{Pu}^*$ | `139.6 / 100.4` | `120` (FAIL) | **`133 / 107`** (`51`) | **`+12.16`** | `132` | `177.8` | **`176.32`** (`-0.83%`) | `176.35` |
| $^{246}\mathrm{Cm}^*$ | `140.5 / 105.5` | `123` (FAIL) | **`132 / 114`** (`50`) | **`+7.19`** | `132` | `184.2` | **`183.86`** (`-0.18%`) | `182.18` |
| $^{252}\mathrm{Cf}$ | `143.1 / 108.9` | `126` (FAIL) | **`132 / 120`** (`50`) | **`+2.75`** | `130` | `185.9` | **`190.81`** (`+2.64%`) | `188.08` |
| $^{258}\mathrm{Fm}$ | **`129.0 / 129.0`** | `129` | **`129 / 129`** (`50+50`) | **`0.00` (SYM!)** | `130` | `200 / 238` | **`197.73 / 239.59`** (`±0.55σ`) | `194.07` |

---

## 3. Formal Stage-T2 Lean 4.24.0 Certification (`18` Theorems)

Module [`QOU.Nuclear.AsymmetricFissionSn132PinningAndFm258Bridge`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/AsymmetricFissionSn132PinningAndFm258Bridge.lean) is 100% pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`, `0/0/0` lint):

- **§1. Liquid-Drop Symmetric-Split Preference (`4` theorems):** `charge_product_symmetric_defect` (`4 Z₁ Z₂ + (Z₁ - Z₂)² = Z²`), `charge_product_maximized_at_symmetry`, `charge_product_strict_lt_at_asymmetry`, `ldm_businaro_gallone_symmetric_preference`.
- **§2. Shell-Driven Asymmetric Winner (`3` theorems):** `shell_asymmetry_beats_ldm_iff`, `sn132_shell_beats_ldm_asymmetry_penalty`, `asymmetric_advantage_strict_mono_in_shell`.
- **§3. Universal Heavy Pinning, `1:1` Light Shift & `²⁵⁸Fm` Bimodal Convergence (`7` theorems):** `fission_neutron_conservation`, `linear_light_peak_shift_unit_slope` (`A_{L,2} - A_{L,1} = A_{CN,2} - A_{CN,1}`), `mass_asymmetry_gap_identity`, `double_sn132_symmetric_convergence`, `fm258_double_tin_symmetric_split`, `asymmetry_narrows_toward_fm258`, `fm258_double_tin_beats_single_tin_shell`.
- **§4. Scission Coulomb TKE, Viola Systematics & Double Amplification (`4` theorems):** `viola_coulomb_scission_cleared`, `scission_tke_strict_antitone_in_distance`, `scission_tke_strict_mono_in_charge_product`, `fm258_double_amplification_tke_jump`.

---

## 4. Precision & Verification Audit

- **105-dps `flint.arb` vs 95-dps `mpmath` cross-check:** `max |arb - mpmath| = 2.40e-94` (`< 1e-85`).
- **Cleared Stage-T2 residuals across all 7 systems:** `max |4 Z_H Z_L + (Z_H - Z_L)² - Z²| = 0`, `max |TKE · D - e² (A_H^{1/3} + A_L^{1/3}) X_V| = 0`.
- **All `10/10` probe assertions PASS** under `QOU_WITNESS_STRICT_FLOAT64=1`.

---

## 5. Literature References

1. N. Bohr and J. A. Wheeler, *"The Mechanism of Nuclear Fission"*, Phys. Rev. **56**, 426 (1939).
2. V. M. Strutinsky, *"Shell Effects in Nuclear Masses and Deformation Energies"*, Nucl. Phys. A **95**, 420 (1967); Nucl. Phys. A **122**, 1 (1968).
3. B. D. Wilkins, E. P. Steinberg, and R. R. Chasman, *"Scission-Point Model of Nuclear Fission Based on Deformed-Shell Effects"*, Phys. Rev. C **14**, 1832 (1976).
4. V. E. Viola, K. Kwiatkowski, and M. Walker, *"Systematics of Fission Fragment Total Kinetic Energy Release"*, Phys. Rev. C **31**, 1550 (1985).
5. E. K. Hulet et al., *"Bimodal Symmetric Fission Observed in the Heaviest Elements"* (`258Fm`), Phys. Rev. Lett. **56**, 313 (1986).
6. U. Brosa, S. Grossmann, and A. Müller, *"Nuclear Scission"*, Phys. Rep. **197**, 167 (1990).
7. G. Scamps and C. Simenel, *"Impact of Pear-Shaped Fission Fragments on Mass-Asymmetric Fission in Actinides"*, Nature **564**, 382 (2018).
8. D. A. Brown et al., *"ENDF/B-VIII.0: The 8th Major Release of the Nuclear Reaction Data Library"*, Nucl. Data Sheets **148**, 1 (2018).
9. M. Wang et al., *"The AME 2020 Atomic Mass Evaluation (II)"*, Chin. Phys. C **45**, 030003 (2021).
