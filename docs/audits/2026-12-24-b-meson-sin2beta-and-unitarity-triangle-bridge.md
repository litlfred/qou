# Audit: Gap #9 Wave-14 — $B$-Meson Time-Dependent CP Violation ($\sin 2\beta$, $\phi_s = -2\beta_s$, $\alpha, \gamma$) & Exact Six-Triangle Equal-Area Jarlskog Theorem

- **Date:** 2026-12-24
- **Branch:** `antigravity/gap9-wave14-b-meson-sin2beta-betas-and-unitarity-triangle`
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BMesonSin2BetaAndUnitarityTriangleBridge.lean` (pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, 13 theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)
- **Producer:** `computations/standard_model/b_meson_sin2beta_and_unitarity_triangle_bridge_probe.py` (115-dps `flint.arb`/`flint.acb`, 85-dps serialization, `0` float64, `0` `import math`, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Witness:** `computations/standard_model/b-meson-sin2beta-and-unitarity-triangle-bridge.witness.json` (14/14 assertions passed)

---

## 1. Executive Summary & Unification Across 4 Merged QOU Sectors

Wave-14 unites four merged zero-fit QOU witnesses (proton anchor, `fitted_parameters = 0`, `selected = "none"`):

1. **Master Atlas (`master-atlas-80dps.witness.json`):** Proton anchor $q_0$.
2. **Wave-18 Bring-Curve CKM Bridge (`bring-curve-cp-and-heavy-quark-bridge.witness.json`):** All six QOU zero-fit CKM arms (`stage2_wave14` through `stage3_wave15`).
3. **`#18971` (`b-mixing-and-rare-decay-fcnc-bridge.witness.json`):** $B_{s,d}$ oscillation frequencies $\Delta m_{B_s}, \Delta m_{B_d}$.
4. **`#19022` (`f9-f10-skew-cayley-ckm-and-bring-a4-pmns-attack.witness.json`):** Skew-Cayley CKM structural audit (`F9`).

### Headline Results

- **Exact $U(3)$ CKM Matrix Reconstruction & Six-Triangle Equal-Area Jarlskog Theorem:**
  - Reconstructed the full $3 \times 3$ complex unitary CKM matrix $V \in U(3)$ for all 6 QOU arms ($\|V^\dagger V - I_3\|_\infty < 10^{-82}$, $|V_{ts}|$ consistency $< 10^{-82}$).
  - Certified all **6 CKM unitarity triangles** (`bd`, `bs`, `ds`, `uc`, `ut`, `ct`) simultaneously across all 6 QOU arms (`36` triangles total):
    - Triangle closure $|z_1 + z_2 + z_3| \le \mathbf{2.04 \times 10^{-86}}$,
    - Equal-area Jarlskog invariance $|\mathrm{Area}(T_k) - \frac{1}{2}|J_{\mathrm{CKM}}|| \le \mathbf{6.29 \times 10^{-90}}$ despite aspect ratios spanning `1.1 : 19.6 : 695` (`bd` vs `bs` vs `ds`)!
    - Angle closure $|\alpha + \beta + \gamma - \pi| \le \mathbf{3.32 \times 10^{-114}}$ and apex Law of Sines $|\frac{\sin\beta}{R_u} - \frac{\sin\gamma}{R_t}|, |\frac{\sin\beta}{R_u} - \sin\alpha| < 10^{-84}$.
- **Precision $B$-Meson Time-Dependent CP Violation vs HFLAV 2024:**
  - **$\phi_s = -2\beta_s$ ($B_s \to J/\psi \phi$, HFLAV/LHCb/ATLAS/CMS `-0.037 ± 0.016 rad`):**
    - `stage3_wave15_ribbon_framed_ad`: **`-0.039183 rad`** (**`-0.136σ`**),
    - `stage3_wave15_asym_iwahori_ad`: **`-0.039102 rad`** (**`-0.131σ`**),
    - `stage3_wave15_ribbon_down_and_cu`: **`-0.039188 rad`** (**`-0.137σ`**).
  - **$\gamma$ ($B \to D K$, HFLAV `65.9° ± 3.5°`):** **`64.239°`** (**`-0.474σ`**).
  - **$\alpha$ ($B \to \pi\pi, \rho\rho, \rho\pi$, HFLAV `85.2° ± 4.8°`):** **`91.692°`** (`+1.35σ`).
  - **$\sin 2\beta$ ($B^0 \to J/\psi K_S$, HFLAV `0.699 ± 0.017`):** **`0.74475`** (`+2.69σ` — transparently reflecting QOU's `+5.6%` higher $\bar\eta = 0.3675$ vs PDG `0.348`).
  - **Exact $B_d / B_s$ CP-Asymmetry Hierarchy:** $|\sin 2\beta / \sin 2\beta_s| = \mathbf{19.01\times}$ (`~1/\lambda^2`), directly connecting the near-equilateral $bd$ triangle (`aspect ~ 1.1`) to the squashed $bs$ triangle (`aspect ~ 19.6`)!

---

## 2. Quantitative Multi-Arm Comparison (`selected = "none"`, `fitted_parameters = 0`)

| CKM Arm | $\sin 2\beta$ (pull vs HFLAV) | $\phi_s = -2\beta_s$ (rad, pull vs HFLAV) | $\gamma$ (deg, pull) | $\alpha$ (deg, pull) | $|\sin 2\beta / \sin 2\beta_s|$ | $\Delta m_{B_s}$ ($\mathrm{ps}^{-1}$, `#18971`) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| `stage2_wave14_jm_h5_unframed` | `0.75652` (`+3.38σ`) | `-0.03622` (`+0.05σ`) | `64.01°` (`-0.54σ`) | `91.41°` (`+1.29σ`) | `20.89×` | `18.088` |
| `stage3_wave15_ribbon_framed_ad` | `0.74475` (`+2.69σ`) | **`-0.03918`** (**`-0.14σ`**) | **`64.24°`** (**`-0.47σ`**) | `91.69°` (`+1.35σ`) | `19.01×` | `17.997` |
| `stage3_wave15_asym_iwahori_ad` | `0.74505` (`+2.71σ`) | **`-0.03910`** (**`-0.13σ`**) | **`64.23°`** (**`-0.48σ`**) | `91.68°` (`+1.35σ`) | `19.06×` | `18.000` |
| `stage3_wave15_ribbon_down_sector` | `0.75807` (`+3.48σ`) | `-0.03971` (`-0.17σ`) | `63.22°` (`-0.77σ`) | `92.13°` (`+1.44σ`) | `19.10×` | `18.571` |
| `stage3_wave15_ribbon_down_and_cu` | `0.74482` (`+2.70σ`) | **`-0.03919`** (**`-0.14σ`**) | **`64.24°`** (**`-0.47σ`**) | `91.69°` (`+1.35σ`) | `19.01×` | `19.974` |
| `stage3_wave15_p7_chiral_non_n40` | `0.74478` (`+2.69σ`) | **`-0.03917`** (**`-0.14σ`**) | **`64.24°`** (**`-0.47σ`**) | `91.69°` (`+1.35σ`) | `19.02×` | `17.997` |
| `pdg2024_unitary_benchmark` | `0.71284` (`+0.81σ`) | `-0.03731` (`-0.02σ`) | `65.80°` (`-0.03σ`) | `91.46°` (`+1.30σ`) | `19.11×` | `17.765` |
| **HFLAV / PDG 2024** | **`0.699 ± 0.017`** | **`-0.037 ± 0.016`** | **`65.9° ± 3.5°`** | **`85.2° ± 4.8°`** | `~19` | `17.765 ± 0.006` |

---

## 3. Formal Lean 4.24.0 Certification (`QOU.StandardModel.BMesonSin2BetaAndUnitarityTriangleBridge`)

All 13 theorems in `folio/quantum-observable-universe/lean/QOU/StandardModel/BMesonSin2BetaAndUnitarityTriangleBridge.lean` compile over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 ℝ/ℂ`, `0 [Field]`, `0 sorry`, `0` custom axioms):

1. `unitarity_triangle_vertex_area_invariance`, `unitarity_triangle_apex_area`, `six_triangle_equal_area_jarlskog`: Exact Jarlskog vertex-area invariance from complex triangle closure $z_1 + z_2 + z_3 = 0$, normalized apex area $\frac{1}{2}\bar\eta$, and 6-triangle equal-area theorem.
2. `apex_sin2beta_pythagorean_identity`, `apex_sin2beta_universal_cleared_bound`, `apex_sin2beta_pos_and_saturation`, `apex_double_angle_sin2beta`: Exact Pythagorean identity $\sin^2(2\beta) + \cos^2(2\beta) = 1$, universal bound $|\sin(2\beta)| \le 1$, strict positivity $0 < \sin(2\beta) \le 1$ on $\bar\rho < 1, \bar\eta > 0$ with exact saturation $\sin(2\beta) = 1 \iff 1 - \bar\rho = \bar\eta$, and double-angle apex identity.
3. `unitarity_triangle_law_of_sines`, `unitarity_triangle_laws_of_cosines`, `unitarity_triangle_sin_beta_plus_gamma`: Exact Law of Sines $\sin\beta / R_u = \sin\gamma / R_t = \sin\alpha$, both Laws of Cosines, and angle-sum identity $\sin(\beta + \gamma) = \bar\eta / (R_u R_t)$.
4. `phis_negative_for_positive_betas`, `bs_bd_sin2beta_hierarchy_bound`, `wave14_concrete_witness`: Negative sign of $\phi_s = -2\beta_s$, Cabibbo $\lambda^{-2}$ $B_d/B_s$ hierarchy bound, and concrete `ℤ` non-vacuity witness.

---

## 4. Literature References

1. C. Jarlskog, *"Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Nonconservation"*, Phys. Rev. Lett. **55**, 1039–1042 (1985).
2. L.-L. Chau & W.-Y. Keung, *"Comments on the Parametrization of the Kobayashi–Maskawa Matrix"*, Phys. Rev. Lett. **53**, 1802–1805 (1984).
3. L. Wolfenstein, *"Parametrization of the Kobayashi–Maskawa Matrix"*, Phys. Rev. Lett. **51**, 1945–1947 (1983).
4. A. B. Carter & A. I. Sanda, *"CP Violation in $B$-Meson Decays"*, Phys. Rev. D **23**, 1567–1579 (1981).
5. I. I. Bigi & A. I. Sanda, *"Notes on the Observability of CP Violations in $B$ Decays"*, Nucl. Phys. B **193**, 85–108 (1981).
6. B. Aubert et al. (BaBar Collaboration), *"Measurement of Time-Dependent CP Asymmetry in $B^0 \to c\bar c K^{(*)0}$ Decays"*, Phys. Rev. D **79**, 072009 (2009).
7. I. Adachi et al. (Belle Collaboration), *"Precise Measurement of the CP Violation Parameter $\sin 2\phi_1$ in $B^0 \to (c\bar c) K^0$ Decays"*, Phys. Rev. Lett. **108**, 171802 (2012).
8. R. Aaij et al. (LHCb Collaboration), *"Improved Measurement of CP Violation Parameters in $B_s^0 \to J/\psi K^+ K^-$ Decays in the Vicinity of the $\phi(1020)$ Resonance"*, Phys. Rev. Lett. **132**, 051802 (2024).
9. Y. Amhis et al. (Heavy Flavor Averaging Group — HFLAV), Phys. Rev. D **107**, 052008 (2023) & 2024 updates.
10. J. Charles et al. (CKMfitter Group), Eur. Phys. J. C **41**, 1–131 (2005) & 2024 updates.
11. S. Navas et al. (Particle Data Group), *"Review of Particle Physics"*, Phys. Rev. D **110**, 030001 (2024).
