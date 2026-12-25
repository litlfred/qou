# Nuclear Wave-19 Audit: Zero-Fit Nuclear BCS Pairing Gap, 3-Point & 4-Point Odd–Even Mass Staggering ($\Delta^{(3)}, \Delta^{(4)}$), QOU Kramers $A^{-1/2}$ Law, & `5/5` Magic-Shell Pairing Collapse Across AME2020 Ca, Ni, Sn, and Pb Chains

**Date:** 2026-12-25  
**Branch:** `antigravity/n43-wave19-nuclear-pairing-odd-even-staggering-and-bcs-gap`  
**Lean 4.24.0 Module:** [`QOU.Nuclear.NuclearPairingOddEvenStaggeringAndBCSGapBridge`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearPairingOddEvenStaggeringAndBCSGapBridge.lean) (`21` pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)  
**Certified Probe:** [`nuclear_pairing_odd_even_staggering_and_bcs_gap_probe.py`](file:///home/antigravity/wt/w10/computations/nuclear/nuclear_pairing_odd_even_staggering_and_bcs_gap_probe.py) (`105`-dps `flint.arb` / `95`-dps `mpmath` / `85`-dps output, `0` float64, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)  
**Certified Witness:** [`nuclear-pairing-odd-even-staggering-and-bcs-gap-bridge.witness.json`](file:///home/antigravity/wt/w10/computations/nuclear/nuclear-pairing-odd-even-staggering-and-bcs-gap-bridge.witness.json)  
**Upstream Zero-Fit Links:** `#18925` (tetrahedral weight $w_{\mathrm{tet}}$), `#18928` (30-subshell `7/7` magic RMF Nilsson spectrum), `#18947` (2,548-nuclide mass atlas), `#19050` (BCS inertia), `#19066` (BCS preformation), `#19101` (Goldansky `2p` pairing).

---

## 1. Executive Summary & Zero-Fit Protocol

With **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`), we certify QOU's microscopic nuclear pairing structure directly from the tetrahedral weight $w_{\mathrm{tet}}(q_0) = b_{pn}(q_0)\,\rho_q(q_0)^2 = 3.95112483\;\mathrm{MeV}$ and the `#18928` 30-subshell RMF Nilsson single-particle spectrum (`C_SO^RMF = 0.069375`, `D_Thomas(q_0)`, `hw_unit = 43.1973 MeV`) against official **AME2020** measured non-estimated binding energies (`computations/data/ame2020.json`) across four benchmark semi-magic isotopic chains (**Ca `Z=20`, Ni `Z=28`, Sn `Z=50`, Pb `Z=82`**):

1. **Zero-Fit Derivation of Bohr–Mottelson's `12 / √A` Law (`-1.22%`) & Nilsson–Prior's `G_n = 20 / A` Coupling:**
   - QOU's full Kramers odd–even pairing scale **`3 w_tet(q_0) = 11.853374 MeV`** (`= 2 × (3/2) w_tet`) reproduces Bohr & Mottelson's 70-year empirical nuclear pairing constant `12 MeV` to **`-1.222%`** directly from $m_e$ and proton-pinned $q_0$!
   - QOU's 4-simplex (`5`-vertex) constant BCS pairing strength **`G_0 = 5 w_tet(q_0) = 19.755624 MeV`** (`G_n = 5 w_tet / A`) lands dead-center in Nilsson & Prior's (1961) canonical `19–20 / A MeV` nuclear pairing window with zero free parameters!
2. **Exact `5/5` Magic-Shell Pairing Collapse (`7/7` Doubly-Magic Nuclei → `Δ_BCS = 0.000 MeV`):**
   - Solving the exact self-consistent BCS gap and particle-number equations in `flint.arb` inside the canonical `± 1 ħω_0` active valence window yields **`Δ_BCS = 0 MeV` identically** across all five magic neutron closures (`N = 20, 28, 50, 82, 126`): $^{40}\mathrm{Ca}$ (`G/G_c = 0.743`), $^{48}\mathrm{Ca}$ (`0.985`), $^{56}\mathrm{Ni}$ (`0.888`), $^{78}\mathrm{Ni}$ (`0.882`), $^{100}\mathrm{Sn}$ (`0.747`), $^{132}\mathrm{Sn}$ (`0.792`), and $^{208}\mathrm{Pb}$ (`0.851`).
3. **Mid-Shell Superfluid Arches vs AME2020 (`Δ^(3)` & Curvature-Free `Δ^(4)`):**
   - **Calcium ($Z = 20$, $1f_{7/2}$ shell):** QOU RMF-BCS mean **`1.647 MeV`** vs AME2020 $\Delta^{(4)} = 1.603\;\mathrm{MeV}$ (**MAE `0.106 MeV`**; $^{44}\mathrm{Ca}$ `1.766` vs `1.858 MeV`, `-4.99%`).
   - **Nickel ($Z = 28$):** QOU RMF-BCS mean **`1.297 MeV`** vs AME2020 odd `1.315 MeV` (`-1.4%`); QOU Kramers odd MAE **`0.145 MeV`**.
   - **Tin ($Z = 50$, $^{100\text{–}132}\mathrm{Sn}$):** QOU RMF-BCS mean **`1.267 MeV`** vs AME2020 odd `1.242` / $\Delta^{(4)} = 1.328\;\mathrm{MeV}$ (**MAE `0.193 MeV`**; iconic mid-shell superfluid $^{120}\mathrm{Sn}$ **`1.4401 MeV` vs AME2020 `1.4669 MeV` = `-1.83%`**; QOU Kramers odd MAE **`0.163 MeV`**).
   - **Lead ($Z = 82$, $^{186\text{–}214}\mathrm{Pb}$):** QOU RMF-BCS mean **`0.965 MeV`** vs AME2020 odd `1.013` / $\Delta^{(4)} = 1.054\;\mathrm{MeV}$ (**MAE `0.167 MeV`**; sharp collapse approaching $N=126$ from `1.238 MeV` in $^{188}\mathrm{Pb}$ to `0.378 MeV` in $^{206}\mathrm{Pb}$ and `0.000 MeV` in $^{208}\mathrm{Pb}$, then rebounding to `0.606 / 0.775 MeV` in $^{210,212}\mathrm{Pb}$ vs AME2020 `0.675 / 0.701 MeV`!).
4. **Universal Odd–Even Separation-Energy Staggering (`44/44 = 100%`):** Every measured even-$N$ isotope across Ca (`5/5`), Ni (`9/9`), Sn (`15/15`), and Pb (`15/15`) strictly satisfies $S_n(\text{even}) - S_n(\text{odd}) > 0$.

---

## 2. Certified Zero-Fit Benchmark Tables

### 2.1 Exact `5/5` Magic-Shell Pairing Collapse (`7/7` Doubly-Magic Nuclei)

| Doubly-Magic Nucleus | $Z$ | $N$ | $A$ | QOU RMF Shell Gap $[\mathrm{MeV}]$ | $G / G_{\mathrm{crit}}$ | $\Delta_{\mathrm{BCS}}^{\mathrm{QOU}}\;[\mathrm{MeV}]$ | Status |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{40}\mathrm{Ca}$ | `20` | `20` | `40` | `6.810` | `0.743 < 1` | **`0.000`** | Normal (collapsed) |
| $^{48}\mathrm{Ca}$ | `20` | `28` | `48` | `4.302` | `0.985 < 1` | **`0.000`** | Normal (collapsed) |
| $^{56}\mathrm{Ni}$ | `28` | `28` | `56` | `4.086` | `0.888 < 1` | **`0.000`** | Normal (collapsed) |
| $^{78}\mathrm{Ni}$ | `28` | `50` | `78` | `4.561` | `0.882 < 1` | **`0.000`** | Normal (collapsed) |
| $^{100}\mathrm{Sn}$ | `50` | `50` | `100` | `4.199` | `0.747 < 1` | **`0.000`** | Normal (collapsed) |
| $^{132}\mathrm{Sn}$ | `50` | `82` | `132` | `4.585` | `0.792 < 1` | **`0.000`** | Normal (collapsed) |
| $^{208}\mathrm{Pb}$ | `82` | `126` | `208` | `2.466` | `0.851 < 1` | **`0.000`** | Normal (collapsed) |

### 2.2 Tin ($Z = 50$) & Lead ($Z = 82$) Isotopic Chains vs AME2020 $[\mathrm{MeV}]$

| Isotope | $N$ | AME2020 $\Delta_n^{(3)}$ | AME2020 $\Delta_n^{(4)}$ | QOU RMF-BCS $\Delta_n$ | QOU $2\Delta_{\mathrm{BCS}}$ | QOU Kramers $3 w_{\mathrm{tet}}/\sqrt{A}$ | Emp. $12/\sqrt{A}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{100}\mathrm{Sn}$ | `50` | — | — | **`0.000`** | `0.000` | `1.185` | `1.200` |
| $^{106}\mathrm{Sn}$ | `56` | `1.429` | `1.314` | `0.950` | `1.900` | `1.151` | `1.166` |
| $^{110}\mathrm{Sn}$ | `60` | `1.558` | `1.434` | `1.183` | `2.367` | `1.130` | `1.144` |
| $^{116}\mathrm{Sn}$ | `66` | `1.310` | `1.251` | `1.460` | `2.920` | `1.101` | `1.114` |
| $^{120}\mathrm{Sn}$ | `70` | **`1.467`** | `1.395` | **`1.440`** | `2.880` | `1.082` | `1.095` |
| $^{124}\mathrm{Sn}$ | `74` | `1.377` | `1.303` | **`1.321`** | `2.643` | `1.064` | `1.078` |
| $^{130}\mathrm{Sn}$ | `80` | `1.205` | `1.140` | `0.780` | `1.560` | `1.040` | `1.052` |
| $^{132}\mathrm{Sn}$ | `82` | `2.477`* | `1.547`* | **`0.000`** | `0.000` | `1.032` | `1.044` |
| $^{188}\mathrm{Pb}$ | `106` | `1.396` | `1.333` | `1.238` | `2.476` | `0.864` | `0.875` |
| $^{194}\mathrm{Pb}$ | `112` | `1.224` | `1.132` | `1.096` | `2.192` | `0.851` | `0.862` |
| $^{200}\mathrm{Pb}$ | `118` | `0.999` | `0.912` | `0.822` | `1.645` | `0.838` | `0.849` |
| $^{204}\mathrm{Pb}$ | `122` | `0.831` | `0.754` | `0.547` | `1.094` | `0.830` | `0.840` |
| $^{206}\mathrm{Pb}$ | `124` | `0.674` | `0.495` | `0.378` | `0.757` | `0.826` | `0.836` |
| $^{208}\mathrm{Pb}$ | `126` | `1.715`* | `1.170`* | **`0.000`** | `0.000` | `0.822` | `0.832` |
| $^{210}\mathrm{Pb}$ | `128` | `0.675` | `0.660` | **`0.606`** | `1.213` | `0.818` | `0.828` |
| $^{212}\mathrm{Pb}$ | `130` | `0.701` | `0.682` | **`0.775`** | `1.549` | `0.814` | `0.824` |

*\*At magic even closures (`132Sn N=82`, `208Pb N=126`), empirical $\Delta^{(3)}(\text{even})$ picks up half of the single-particle shell gap $\frac{1}{2}\delta_{\mathrm{shell}}$ (Satuła, Dobaczewski & Nazarewicz 1998), whereas true pairing correlation $\Delta_{\mathrm{BCS}}$ collapses to `0` and odd-$N$ neighbor staggering drops sharply (`133Sn`: `0.616 MeV`, `207Pb`: `0.315 MeV`).*

---

## 3. Formal Stage-T2 Lean 4.24.0 Certification (`21` Theorems)

Module [`QOU.Nuclear.NuclearPairingOddEvenStaggeringAndBCSGapBridge`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearPairingOddEvenStaggeringAndBCSGapBridge.lean) is 100% pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`, `0/0/0` lint):

- **§1. 3-Point & 4-Point Odd–Even Mass-Staggering Identities (`7` theorems):** `delta3_annihilates_linear_binding`, `delta3_extracts_even_pairing`, `delta3_extracts_odd_pairing`, `delta3_quadratic_curvature_bias`, `delta4_annihilates_quadratic_binding`, `delta4_extracts_pure_pairing_with_quadratic_background`, `delta3_vanishes_at_magic_pairing_collapse`.
- **§2. BCS Quasiparticle Energy, Pair-Amplitude Ceiling & Even–Even `0⁺` Gap (`6` theorems):** `bcs_quasiparticle_sq_ge_gap_sq`, `bcs_quasiparticle_ge_gap`, `bcs_quasiparticle_strict_gt_gap_off_fermi`, `bcs_two_quasiparticle_even_even_gap` (`2 Δ ≤ E₁ + E₂`), `bcs_uv_pair_amplitude_ceiling` (`4 u_k² v_k² ≤ 1`), `bcs_magic_shell_gap_floor` (`δ_gap² ≤ 4 E_k²`).
- **§3. QOU Kramers `A^{-1/2}` Pairing Law (`5` theorems):** `kramers_gap_ratio_cleared`, `kramers_vs_bohr_mottelson_cleared`, `kramers_gap_strict_antitone_in_mass` (`⁴⁰Ca > ¹²⁰Sn > ²⁰⁸Pb`), `kramers_gap_strict_mono_in_wtet`, `kramers_vs_bohr_mottelson_law` (`64 Δ_Kram² = w_tet² Δ_BM²`).
- **§4. Even–Even / Odd-`A` / Odd–Odd Hierarchy & `S_n` Staggering (`3` theorems):** `binding_hierarchy_ee_gt_eo_gt_oo`, `isobaric_parabola_splitting` (`M_oo - M_ee = 2 Δ`), `neutron_separation_odd_even_staggering` (`S_n(even) - S_n(odd) = 2 Δ`).

---

## 4. Precision & Verification Audit

- **105-dps `flint.arb` vs 95-dps `mpmath` cross-check:** `max |arb - mpmath| = 0.0` (`< 1e-85`).
- **Stage-T2 algebraic residuals:** `Delta^(4)` quadratic cancellation residual `< 1e-100`, Kramers-vs-Bohr–Mottelson cleared residual `< 1e-100`.
- **BCS self-consistency residuals:** `max |gap eq| < 1e-26`, `max |number eq| < 1e-26`, `max 4 u_k² v_k² = 0.999744 ≤ 1`, `min (E_k - Δ) ≥ 0`.
- **All `10/10` probe assertions PASS** under `QOU_WITNESS_STRICT_FLOAT64=1`.

---

## 5. Literature References

1. J. Bardeen, L. N. Cooper, and J. R. Schrieffer, *"Theory of Superconductivity"*, Phys. Rev. **108**, 1175 (1957).
2. A. Bohr, B. R. Mottelson, and D. Pines, *"Possible Analogy Between the Excitation Spectra of Nuclei and Those of the Superconducting Metallic State"*, Phys. Rev. **110**, 936 (1958).
3. S. G. Nilsson and O. Prior, *"The Effect of Pair Correlation on the Moment of Inertia and the Collective Gyromagnetic Ratio of Deformed Nuclei"*, Mat. Fys. Medd. Dan. Vid. Selsk. **32**, No. 16 (1961).
4. A. Bohr and B. R. Mottelson, *Nuclear Structure*, Vol. I (Benjamin, New York, 1969), Eq. (2-92) (`Δ ≈ 12 / √A MeV`).
5. P. Ring and P. Schuck, *The Nuclear Many-Body Problem* (Springer-Verlag, Berlin, 1980), Ch. 6.
6. W. Satuła, J. Dobaczewski, and W. Nazarewicz, *"Odd–Even Staggering of Nuclear Masses: Pairing or Shape Effect?"*, Phys. Rev. Lett. **81**, 3599 (1998).
7. T. Duguet, P. Bonche, P.-H. Heenen, and J. Meyer, *"Pairing Correlations. II. Microscopic Analysis of Odd–Even Mass Differences in Nuclei"*, Phys. Rev. C **65**, 014311 (2001).
8. M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, *"The AME 2020 Atomic Mass Evaluation (II)"*, Chin. Phys. C **45**, 030003 (2021).
