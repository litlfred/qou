# Multi-Isotope Bag-Free Hyperfine Closure (`H`, `μp` CREMA `2S`, `D` `327 MHz`) and 3D FCC `12`-Neighbor `O(k⁴)` Quartic Tensor Isotropy Audit (`F28` & `F37`)

**Date:** 2026-12-30  
**Lean 4 Target (`v4.35.0`, Stage-`T2`):** [`QOU.Nuclear.MultiIsotopeHFSAndFccQuarticIsotropyBridge`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/MultiIsotopeHFSAndFccQuarticIsotropyBridge.lean)  
**Dual-Engine Witness (`130/120`-dps → `85`-dps, `0` quadratures):** [`multi-isotope-hfs-and-fcc-quartic-isotropy.witness.json`](../../computations/nuclear/multi-isotope-hfs-and-fcc-quartic-isotropy.witness.json)  
**Producer Script:** [`multi_isotope_hfs_and_fcc_quartic_isotropy_probe.py`](../../computations/nuclear/multi_isotope_hfs_and_fcc_quartic_isotropy_probe.py)  
**Protocol:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`

---

## 1. Executive Summary

This audit directly closes the two fine remainders isolated in `#22067` (`F28` and `F37`) with zero fitted parameters, zero `R_Bor` (`F20`) inputs, zero numerical quadratures, and `5.86 × 10⁻¹¹⁸` FLINT (`130`-dps) vs. `mpmath` (`120`-dps) parity:

1. **`F28` Multi-Isotope Bag-Free Hyperfine Closure (`H` `1420.4 MHz`, `μp` `CREMA` `2S` `22.8089 meV`, `D` `327.384 MHz`):**
   - **Exact `185.94×` Electronic-to-Muonic Zemach Amplification:** Using QOU's canonical `#21830` $E_\eta$ muon mass ($m_\mu / m_e = 206.7682828$), the exact reduced-mass ratio $m_r(\mu p)/m_r(e p) = \mathbf{185.94205}$ magnifies the `−40.052 ppm` electronic hydrogen Zemach shift into a **`−7,447.37 ppm` (`−0.745%`)** muonic-hydrogen HFS shift directly tested by `CREMA`.
   - **Simultaneous Closure of `CREMA` `μp` `2S` HFS (`22.8089 ± 0.0051 meV`):** Feeding `#21815`'s bag-free chiral-VMD Zemach radii (`0` `R_Bor`) into Antognini et al.'s (2013) point-nucleus QED/VP `2S` formula (`22.9843 − 0.1621 r_Z` meV) reproduces `CREMA` within **`1σ`** across three of four bag-free arms (`weinberg_chiral_vmd_a1_core`: **`22.8124 meV`**, **`+0.69σ`**; `vmd_phi_core`: **`22.8101 meV`**, **`+0.24σ`**; `vmd_nucleon_core`: **`22.8066 meV`**, **`−0.44σ`**; `vmd_chiral_scale_Lambda_chi`: **`22.8144 meV`**, **`+1.07σ`**).
   - **Consistent `+0.36%` Bag-Free $\mu_p$ Seam Across Electronic & Muonic Hydrogen:** Comparing all five bag-free / chiral-dressed QOU $\mu_p$ channels (`N3`, `N4`, `N1`, `#21837` `arm4a`, `#21837` `arm2`) shows that bag-free `N3` ($U_q(\mathfrak{sl}_2)$ `K1` + `Z2ND` at $R_4$, zero `R_Bor`) closes **both** `H` `21-cm` (`+0.358%`) and `CREMA` `μp` `2S` (`+0.374%`) simultaneously—and beats both `#21837`'s chiral-dressed `arm4a` (`+0.668%` / `+0.683%`) and bare 1-body `N1` (`−4.35%`).
   - **Deuterium `92-cm` (`327.384 MHz`), `+138 ppm` Bohr–Weisskopf Anomaly, & Exact Isoscalar Pion-Cloud Invariance:** Certifies the exact experimental H–D hyperfine anomaly $\Delta_{HD}^{\mathrm{exp}} = \mathbf{+170.68\;\mathrm{ppm}}$, isolating the pure deuteron Low / Bohr–Weisskopf nuclear-structure shift $\delta_{\mathrm{nuc}}^D = \mathbf{+137.83\;\mathrm{ppm}}$ (`+138 ppm`). Proves algebraically (and verifies to `< 10⁻¹¹⁵`) that isovector pion-cloud shifts leave $\mu_p + \mu_n = \mathbf{0.890484\,\mu_N}$ strictly invariant between `N1` and `N3`, with the bare S-wave `D` `327 MHz` excess (`+3.84%`) corresponding to a canonical deuteron D-state probability $P_D = \mathbf{5.64\%}$ (`N3`) / **`4.53%`** (`#21837` `arm4a`).
2. **`F37` Exact 3D FCC `12`-Neighbor `O(k⁴)` Quartic Tensor Isotropy (`4×` Suppression vs. Simple Cubic) & Shell-by-Shell Green's Convergence:**
   - **Explicit Stage-`T2` Lean 4 Proof Over All `12` FCC vs. `6` Simple-Cubic Neighbors:** Proves $\sum_{\mathrm{FCC}} v_i^4 = 8$, $\sum_{\mathrm{FCC}} v_i^2 v_j^2 = 4$, and $\sum_{\mathrm{FCC}} (\mathbf{v}\cdot\mathbf{k})^4 = 12 |\mathbf{k}|^4 - 4(k_x^4 + k_y^4 + k_z^4)$ (anisotropic-to-isotropic ratio **`−1/3`**), decomposing into the spherical-average and zero-mean cubic harmonic $K_4$ with an **exact `4×` suppression of cubic anisotropy relative to Simple Cubic at equal bond length $d$**!
   - **Exact `1/144 (d/a)²` Angular Anisotropy Law & Closed-Form `(110)` Bond-Axis Dispersion:** Along `(100):(110):(111)`, FCC $O(d^2 m^2)$ decay shifts scale as `1/48 : 5/192 : 1/36` (`12 : 15 : 16`), giving exact `(111)`-vs-`(100)` spread $\frac{1}{36} - \frac{1}{48} = \frac{1}{144}(d/a)^2$ (`4×` smaller than Simple Cubic's $\frac{1}{36}(d/a)^2$). Exact closed-form evaluation confirms monotonic anisotropy collapse: **`3.872%`** (`N47` $d/a = 3$) → **`1.330%`** ($1\pi$ OPEP $d/a = 3/2$) → **`0.374%`** ($d/a = 3/4$) → **`0.170%`** ($d/a = 1/2$, strictly `< 0.35%`, while Simple Cubic remains `0.679%` = **`3.99×` larger**!).
   - **Exact 24-Step Integer-Walk 3D FCC Shell Green's Function (`N47`, $\mu_{\mathrm{FCC}}^2 = 18$):** Strictly decreasing positive Green's amplitudes across shells $0 \dots 4$ ($r/d = 0, 1, \sqrt{2}, \sqrt{3}, 2$): $G/G_0 = 1 \to 0.03947 \to 0.005762 \to 0.003221 \to 0.001813$.

---

## 2. Stage-`T2` Lean 4 `v4.35.0` Formalization Summary

File: [`MultiIsotopeHFSAndFccQuarticIsotropyBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/MultiIsotopeHFSAndFccQuarticIsotropyBridge.lean) (registered alphabetically in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean)).

| Section | Lean Declaration | Ring / Order Context | Mathematical Content |
| :--- | :--- | :--- | :--- |
| §1 (`F28`) | `muonic_to_electronic_hydrogen_zemach_amplification` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` | Proves exact cleared amplification $m_e(m_\mu + m_p)\delta_{Z,\mu} = m_\mu(m_e + m_p)\delta_{Z,e}$ and strict inequality $\delta_{Z,e} < \delta_{Z,\mu}$ for $m_e < m_\mu$. |
| §1 (`F28`) | `hydrogen_deuterium_hyperfine_spin_ratio_and_anomaly` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` | Proves exact cleared H–D spin-weight Fermi ratio $4\mu_p m_{r,H}^3 \nu_{F,D} = 3\mu_d m_{r,D}^3 \nu_{F,H}$ and Bohr–Weisskopf anomaly sign equivalence $\delta_H < \delta_D \iff \nu_H \nu_{\mathrm{pt},D} < \nu_D \nu_{\mathrm{pt},H}$. |
| §1 (`F28`) | `isoscalar_pion_cloud_invariance_and_d_state_quenching` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` | Proves $\mu_p + \mu_n$ is strictly invariant under any isovector pion-cloud shift $\pm\delta_\pi$, and $4\mu_d = 4 S - (6 S - 3) P_D \implies \mu_d < S$ for $S > 1/2, P_D > 0$. |
| §2 (`F37`) | `fcc_12_neighbor_second_and_fourth_rank_tensor_decomposition` | `[CommRing R]` | Explicit finite sum over all `12` FCC vs. `6` SC nearest neighbors proving $\sum v_x^4 = 8$, $\sum v_x^2 v_y^2 = 4$, $\sum (\mathbf{v}\cdot\mathbf{k})^4 = 12|\mathbf{k}|^4 - 4\sum k_i^4$, and exact `4×` cubic-harmonic suppression relative to Simple Cubic. |
| §2 (`F37`) | `fcc_principal_axes_quartic_dispersion_and_144_anisotropy_law` | `[CommRing R]` | Evaluates `(100):(110):(111)` quartic dispersion and proves exact cleared `4×` FCC-vs-SC angular-spread suppression (`1/144` vs. `1/36`). |
| §2 (`F37`) | `fcc_bond_axis_110_exact_quadratic_dispersion` | `[CommRing R]` | Proves exact closed-form `(110)` bond-axis quadratic identity $4 c^2 + 8 c = 12 + \mu_{\mathrm{FCC}}^2 \iff (2 c + 2)^2 = 16 + \mu_{\mathrm{FCC}}^2$. |
| §3 | `MultiIsotopeHFSAndFccQuarticPremise` & `conditional_multi_isotope_and_fcc_anisotropy_closure` | Zero-global-instance Tier-2 quarantine | Quarantines CREMA `2S` QED/VP, Deuterium `+138 ppm` nuclear dynamics, and continuum FCC shell asymptotics (`0` global instances, `fake_retirements = 0`). |

---

## 3. Dual-Engine `130/120`-dps Results (`Max FLINT vs. mpmath = 5.86 × 10⁻¹¹⁸`, `0` Quadratures)

### 3.1 `F28` Multi-Isotope Bag-Free Hyperfine Closure

#### A. `#21815` Bag-Free Zemach Radii vs. `CREMA` Muonic-Hydrogen `2S` HFS (`22.8089 ± 0.0051 meV`)

| `#21815` Bag-Free Arm (`0` `R_Bor`) | $r_Z^{\mathrm{QOU}}$ (fm) | $\delta_Z(e p)$ (ppm) | $\delta_Z(\mu p) = 185.94\,\delta_Z(e p)$ (ppm) | $E_{2S}^{\mu p}$ (`Antognini QED + bag-free r_Z`, meV) | Pull vs. `CREMA` (`22.8089 ± 0.0051`) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`weinberg_chiral_vmd_a1_core`** | `1.060310` | `−40.052` | **`−7,447.37`** | **`22.81242`** | **`+0.69σ`** |
| **`vmd_chiral_scale_Lambda_chi`** | `1.048415` | `−39.603` | **`−7,363.82`** | **`22.81435`** | `+1.07σ` |
| **`vmd_phi_core`** | `1.074645` | `−40.594` | **`−7,548.05`** | **`22.81010`** | **`+0.24σ`** |
| **`vmd_nucleon_core`** | `1.095978` | `−41.399` | **`−7,697.88`** | **`22.80664`** | **`−0.44σ`** |

#### B. Multi-Channel Bag-Free $\mu_p$ & $\mu_n$ Comparison Across `H` `21-cm`, `μp` `CREMA` `2S`, & `D` `327 MHz`

| QOU Nucleon Moment Channel (`selected = "none"`) | $\mu_p$ ($\mu_N$) | $\mu_n$ ($\mu_N$) | Isoscalar $\mu_p + \mu_n$ | `H` `21-cm` Rel. Err | `μp` `CREMA` `2S` Rel. Err | `D` `327 MHz` Bare S-Wave Err | Implied Deuteron $P_D$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`N3_BagFree_Uqsl2_K1_plus_Z2ND_R4`** (`0` `R_Bor`) | `2.802858` | `−1.912374` | **`0.890484`** | **`+0.358%`** | **`+0.374%`** | `+3.840%` | **`5.64%`** |
| **`N4_BagFree_Uqsl2_K2_plus_Z2ND_R4`** (`0` `R_Bor`) | `2.804639` | `−1.913561` | **`0.891078`** | `+0.422%` | `+0.438%` | `+3.910%` | `5.73%` |
| **`N1_BagFree_Uqsl2_K1_1BodyOnly`** (`0` pion cloud) | `2.671453` | `−1.780969` | **`0.890484`** | `−4.347%` | `−4.332%` | `+3.840%` | **`5.64%`** |
| **`B21837_arm4a_chiral_octet_anchor`** (`#21837`) | `2.811494` | `−1.927988` | **`0.883506`** | `+0.668%` | `+0.683%` | `+3.027%` | **`4.53%`** |
| **`B21837_arm2_static_SU6_bare`** (`#21837` bare) | `3.000000` | `−2.000000` | `1.000000` | `+7.417%` | `+7.434%` | `+16.611%` | `19.01%` |

- **Exact Isoscalar Pion-Cloud Invariance (`N3` vs. `N1`):** $|\mu_S(\mathrm{N3}) - \mu_S(\mathrm{N1})| < 10^{-115}$.
- **Deuteron Bohr–Weisskopf Anomaly:** Experimental $\Delta_{HD}^{\mathrm{exp}} = \mathbf{+170.68\;\mathrm{ppm}}$; combining with bag-free proton structure $\delta_{\mathrm{nuc}}^H = -40.05 + 7.20 = -32.85\;\mathrm{ppm}$ cleanly isolates the deuteron nuclear-structure shift $\delta_{\mathrm{nuc}}^D = \mathbf{+137.83\;\mathrm{ppm}}$ (`+138 ppm`).

### 3.2 `F37` 3D FCC `O(k⁴)` Quartic Isotropy vs. Simple Cubic & Exact Shell Green's Function

| Range Regime ($d / a$) | FCC Exact $\xi$ Anisotropy | Leading $\frac{1}{144}(d/a)^2$ Law | Simple Cubic Exact Anisotropy | Exact SC / FCC Suppression Factor |
| :--- | :---: | :---: | :---: | :---: |
| **`N47` $2\pi$ ($d/a = 3$)** | `3.8723%` | `6.2500%` | `15.0008%` | **`3.874×`** |
| **$1\pi$ OPEP ($d/a = 3/2$)** | **`1.3299%`** | `1.5625%` | `5.2288%` | **`3.932×`** |
| **Mid-range ($d/a = 3/4$)** | **`0.3735%`** | `0.3906%` | `1.4855%` | **`3.977×`** |
| **Long-range ($d/a = 1/2$, $r \ge 2 a$)** | **`0.1701%`** (`< 0.35%`) | `0.1736%` | `0.6786%` | **`3.989×`** ($\to 4\times$) |

Exact 24-step integer-walk 3D FCC Neumann Green's function at `N47` ($\mu_{\mathrm{FCC}}^2 = 18$, zero floating-point walk counting):

| FCC Shell | Representative Site | $r / d$ | $G_{\mathrm{FCC}}^{\mathrm{N47}}(\mathbf{x})$ | $G(\mathbf{x}) / G(\mathbf{0})$ |
| :--- | :---: | :---: | :---: | :---: |
| Shell `0` | `(0, 0, 0)` | `0` | `0.0338680425` | `1.000000` |
| Shell `1` | `(1, 1, 0)` | `1` | `0.0013367730` | `0.039470` |
| Shell `2` | `(2, 0, 0)` | `√2` | `0.0001951511` | `0.005762` |
| Shell `3` | `(2, 1, 1)` | `√3` | `0.0001090895` | `0.003221` |
| Shell `4` | `(2, 2, 0)` | `2` | `0.0000613939` | `0.001813` |

---

## Literature

1. **A. Bohr & V. F. Weisskopf**, *"The Influence of Nuclear Structure on the Hyperfine Structure of Heavy Elements"*, *Phys. Rev.* **77**, 94–98 (1950).
2. **F. Low**, *"On the Effects of Internal Nuclear Motion on the Hyperfine Structure of Deuterium"*, *Phys. Rev.* **77**, 361–370 (1950).
3. **J. M. Blatt & V. F. Weisskopf**, *Theoretical Nuclear Physics*, Wiley, New York (1952) (deuteron D-state magnetic moment relation).
4. **A. C. Zemach**, *"Proton Structure and the Hyperfine Shift in Hydrogen"*, *Phys. Rev.* **104**, 1771–1781 (1956).
5. **D. J. Wineland & N. F. Ramsey**, *"Atomic Deuterium Maser"*, *Phys. Rev. A* **5**, 821–837 (1972).
6. **T. Ericson & W. Weise**, *Pions and Nuclei*, Clarendon Press, Oxford (1988).
7. **J. L. Friar & G. L. Payne**, *"Nuclear Corrections to Hyperfine Structure in Light Hydrogenic Atoms"*, *Phys. Rev. C* **72**, 014002 (2005) [nucl-th/0504015].
8. **A. Antognini et al. (CREMA Collaboration)**, *"Proton Structure from the Measurement of 2S–2P Transition Frequencies of Muonic Hydrogen"*, *Science* **339**, 417–420 (2013); **A. Antognini et al.**, *"Theory of the 2S–2P Lamb Shift and 2S Hyperfine Splitting in Muonic Hydrogen"*, *Ann. Phys.* **331**, 127–145 (2013).
9. **G. N. Watson**, *"Three Triple Integrals"*, *Q. J. Math.* **10**, 266–276 (1939); **G. S. Joyce**, *"Lattice Green Function for the Face-Centred Cubic Lattice"*, *J. Phys. A* **5**, L65–L68 (1972).
10. **P. Möller & J. R. Nix**, *"Atomic Masses and Nuclear Ground-State Deformations Calculated with a New Macroscopic–Microscopic Model"*, *Nucl. Phys. A* **361**, 117–146 (1981).
