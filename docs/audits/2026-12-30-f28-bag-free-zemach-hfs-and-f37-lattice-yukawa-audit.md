# F-Table Closure Audit: `F28` (Bag-Free, $R_{\mathrm{Bor}}$-Free Proton Zemach Radius & 21-cm HFS) and `F37` (Exact 1D/3D Lattice Helmholtz–Yukawa Green's Function, Unique Exponential Decay, & FCC Second-Moment Bridge)

**Date:** 2026-12-30  
**Lean 4 Target (`v4.35.0`, Stage-`T2`):** [`QOU.Nuclear.BagFreeZemachHFSAndLatticeYukawaF28F37Bridge`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/BagFreeZemachHFSAndLatticeYukawaF28F37Bridge.lean)  
**Dual-Engine Witness (`130/120`-dps → `85`-dps, `0` quadratures):** [`bag-free-zemach-hfs-and-lattice-yukawa-f28-f37.witness.json`](../../computations/nuclear/bag-free-zemach-hfs-and-lattice-yukawa-f28-f37.witness.json)  
**Producer Script:** [`bag_free_zemach_hfs_and_lattice_yukawa_f28_f37_probe.py`](../../computations/nuclear/bag_free_zemach_hfs_and_lattice_yukawa_f28_f37_probe.py)  
**Protocol:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`

---

## 1. Executive Summary & Exact F-Table Closure Status

This audit executes a strictly non-circular, zero-fit, zero-quadrature Stage-`T2` Lean 4 + `130/120`-dps dual-engine (`flint.arb` + `mpmath` + exact SymPy) attack on two open F-table rows from `intro-named-choices.md`: **`F28`** (empirical proton Zemach radius & $\mu_p$ in Hydrogen 21-cm HFS) and **`F37`** (exponential fall-off of nuclear crossing-strand bond amplitude with distance).

| F-Table Row | Previous Status in `intro-named-choices.md` | What This PR Closes Unconditionally (Tier-1) | What Remains Honestly Quarantined (Tier-2, `fake_retirements = 0`) |
| :--- | :--- | :--- | :--- |
| **`F28`** | *Conditional on `F20`: inherits open $R_{\mathrm{Bor}}$* (via Cloudy-Bag radii & $\mu_p$) | **Completely severs `F28` from `F20` ($R_{\mathrm{Bor}}$)** by feeding `#21815` bag-free chiral-VMD proton radii $(r_E^p, r_M^p)$ and bag-free $U_q(\mathfrak{sl}_2)$ proton magnetic moments $\mu_p$ (`N3`/`N4`/`N1`) into exact zero-quadrature unequal-dipole Zemach & 21-cm HFS identities. Cuts pure-QOU 21-cm HFS residual nearly in half (**`+0.358%`** vs. old Cloudy-Bag `+0.67%`); hits Distler/Friar $r_Z = 1.045 \pm 0.016\;\mathrm{fm}$ at **`+0.21σ`** (`Lambda_chi`) / **`+0.96σ`** (`a_1`-core) and CREMA $1.082 \pm 0.037\;\mathrm{fm}$ at **`−0.59σ`** (`a_1`-core). | Continuum Sachs-dipole form-factor ansatz and QED radiative/recoil corrections (`BagFreeF28AndLatticeYukawaF37Premise`, `0` global instances). |
| **`F37`** | *Conditional on the named range hypothesis* (prior `T2BondWallResponse` gave FCC layer projection only) | **Proves algebraically over `[CommRing R]` / ordered rings:** (i) exact 1D discrete Helmholtz–Yukawa Green's equation on all of $\mathbb{Z}$ with multiplicative semigroup $G_{m+n} G_0 = G_m G_n$; (ii) inductive uniqueness of the constant-factor decaying solution $H_n = H_0 (q^{-1})^n$; (iii) strict positive mass-gap contraction $0 < q^{-1} < 1$ for $q > 1$; and (iv) exact 3D-to-1D FCC leading-order plane isotropy AND **exact continuum-matching 3D second moment $\langle r^2 \rangle_{\mathrm{FCC}} = 6 / m^2 = 3 \langle z^2 \rangle$ with zero lattice discretization error**. At `N47` ($a_{\mathrm{N47}} = d/3$), yields exact quadratic irrationals $q_{(111)}^{-1} = 4 - \sqrt{15} \approx 0.12702$ and $q_{(100)}^{-1} = (13 - 3\sqrt{17})/4 \approx 0.15767$. | Physical identification of the nuclear crossing-strand amplitude operator with the `N47` FCC nearest-neighbor Helmholtz–Yukawa operator and classical continuum $e^{-r/a}/r$ asymptotic matching (`BagFreeF28AndLatticeYukawaF37Premise`, `0` global instances). |

---

## 2. Stage-`T2` Lean 4 `v4.35.0` Formalization Summary

File: [`BagFreeZemachHFSAndLatticeYukawaF28F37Bridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/BagFreeZemachHFSAndLatticeYukawaF28F37Bridge.lean) (registered alphabetically in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean)).

| Section | Lean Declaration | Ring / Order Context | Mathematical Content |
| :--- | :--- | :--- | :--- |
| §1 (`F28`) | `zemach_unequal_dipole_rms_radius_excess` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` | Proves $16 P_{\mathrm{dip}}(r_E, r_M) = 35(r_E + r_M)^4 + (r_E - r_M)^2(13 r_E^2 + 30 r_E r_M + 13 r_M^2)$ directly in physical RMS radii, establishing zero linear sensitivity to $(r_E - r_M)$ at $r_E = r_M$ and strictly positive quadratic excess for $r_E \ne r_M$. |
| §1 (`F28`) | `hyperfine_21cm_zemach_suppression_and_monotonicity` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` | Proves finite proton size ($r_Z > 0$) strictly lowers $\nu_{21}$ ($\nu_{21} < \nu_{\mathrm{pt}}$), strict monotonic decrease with $r_Z$, and exact cleared $\mu_p$-proportionality $\mu_{p,2} \nu_{21,1} = \mu_{p,1} \nu_{21,2}$. |
| §2 (`F37`) | `helmholtz_yukawa_1d_green_equation_and_semigroup` | `[CommRing R]` | For $G(n) = G_0 (q^{-1})^{|n|}$ with $q + q^{-1} = 2 + \mu^2$, proves $(2 + \mu^2) G(n) - G(n+1) - G(n-1) = (q - q^{-1}) G_0\,\delta_{n,0}$ on all of $\mathbb{Z}$ and $G(m+n) G(0) = G(m) G(n)$ on $\mathbb{N}$. |
| §2 (`F37`) | `helmholtz_yukawa_1d_unique_decaying_solution` | `[CommRing R]` | Inductive Casoratian uniqueness: every sequence satisfying $(q + q^{-1}) H(n+1) = H(n+2) + H(n)$ with $H(1) = q^{-1} H(0)$ equals $H(0)(q^{-1})^n$ identically for all $n \in \mathbb{N}$. |
| §2 (`F37`) | `helmholtz_yukawa_positive_mass_gap_strict_contraction` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` | Proves $q > 1$ forces strictly positive mass gap $\mu^2 = (q - 1)^2 q^{-1} > 0$, strict per-step contraction $0 < q^{-1} < 1$, and strictly decreasing positive amplitude $0 < G_0 q^{-(n+1)} < G_0 q^{-n}$. |
| §2 (`F37`) | `fcc_3d_to_1d_yukawa_plane_isotropy_and_second_moment_bridge` | `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` | From the single 3D FCC nearest-neighbor operator ($\mu_{\mathrm{FCC}}^2 = 2 d^2 m^2$), proves exact leading-order `(111)`/`(100)` plane isotropy ($d_{(100)}^2 \mu_{(111)}^2 = d_{(111)}^2 \mu_{(100)}^2$) AND exact continuum-matching 3D second moment $m^2 S_2 = 6 S_0$ ($= 3 m^2 S_{2,z}$). |
| §3 | `BagFreeF28AndLatticeYukawaF37Premise` & `conditional_f28_f37_physical_closure_ordering` | Zero-global-instance Tier-2 quarantine | Quarantines continuum Sachs-dipole/QED (`F28`, $R_{\mathrm{Bor}}$-free) and physical operator identification (`F37`); certifies $0 < q_{(111)}^{-1} < q_{(100)}^{-1} < 1$. |

---

## 3. Dual-Engine `130/120`-dps Results (`Max FLINT vs. mpmath = 5.86 × 10⁻¹¹⁸`, `0` Quadratures)

### 3.1 `F28`: Bag-Free, $R_{\mathrm{Bor}}$-Free Proton Zemach Radius, Friar Moment, & Hydrogen 21-cm HFS

All four bag-free chiral-VMD proton-radius arms from `#21815` (`nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json`, zero MIT/Cloudy Bag, zero $R_{\mathrm{Bor}}$) evaluated via the exact residue-certified closed form
$$r_Z^{\mathrm{dip}}(r_E, r_M) = \frac{3 r_E^4 + 9 r_E^3 r_M + 11 r_E^2 r_M^2 + 9 r_E r_M^3 + 3 r_M^4}{2\sqrt{3}\,(r_E + r_M)^3},$$
paired with QOU's bag-free $U_q(\mathfrak{sl}_2)$ proton magnetic moments (`N3`: $\mu_p = 2.802858\,\mu_N$, `N4`: $\mu_p = 2.804639\,\mu_N$, `N1` 1-body: $\mu_p = 2.671453\,\mu_N$) and Form C QED constants (`selected = "none"`):

| `#21815` Bag-Free Arm (Zero $R_{\mathrm{Bor}}$) | $r_E^p$ (fm) | $r_M^p$ (fm) | $r_Z^{\mathrm{QOU}}$ (fm) | Quad Excess (ppm) | Pull vs. Distler (`1.045 ± 0.016`) | Pull vs. CREMA (`1.082 ± 0.037`) | $\langle r^3 \rangle_{(2)}$ ($\mathrm{fm}^3$) | $\delta_Z$ (ppm) | Pure Bag-Free $\nu_{21}$ (`N3`, MHz) | Rel. Err vs. H-Maser (`1420.40575`) | Isolated CODATA-$\mu_p$ Check (ppm) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`weinberg_chiral_vmd_a1_core`** | `0.83782` | `0.84127` | **`1.06031`** | `+1.69` | **`+0.96σ`** | **`−0.59σ`** | `2.228` (`−0.26σ`) | **`−40.052`** | **`1425.4967`** | **`+0.3584%`** | **`−0.265 ppm`** |
| **`vmd_chiral_scale_Lambda_chi`** | `0.82389` | `0.83633` | **`1.04842`** | `+22.48` | **`+0.21σ`** | **`−0.91σ`** | `2.119` (`−0.94σ`) | **`−39.602`** | **`1425.4974`** | **`+0.3585%`** | **`+0.184 ppm`** |
| **`vmd_phi_core`** | `0.85452` | `0.84727` | **`1.07465`** | `+7.26` | `+1.85σ` | **`−0.20σ`** | `2.364` (`+0.59σ`) | `−40.593` | `1425.4960` | `+0.3584%` | `−0.807 ppm` |
| **`vmd_nucleon_core`** | `0.87920` | `0.85626` | **`1.09598`** | `+69.87` | `+3.19σ` | **`+0.38σ`** | `2.575` (`+1.91σ`) | `−41.399` | `1425.4948` | `+0.3583%` | `−1.613 ppm` |

*(For comparison across bag-free $\mu_p$ arms on `weinberg_chiral_vmd_a1_core`: `N3` gives `+0.358%`, `N4` gives `+0.422%`, and 1-body-only `N1` without pion cloud gives `−4.347%`. The old `F20`-dependent Cloudy-Bag witness gave `+0.67%`.)*

### 3.2 `F37`: Exact FCC Lattice Helmholtz–Yukawa Contraction Roots, Plane Isotropy, & 3D Second Moment

Evaluated at QOU's canonical `N47` FCC spacing $d = \frac{3}{2}\bar\lambda_\pi = 2.1207254\;\mathrm{fm}$ ($d_{(111)} = \sqrt{2/3}\,d = 1.731565\;\mathrm{fm}$, $d_{(100)} = d/\sqrt{2} = 1.499579\;\mathrm{fm}$):

| Range Regime | $a_{\mathrm{Yuk}}$ (fm) | Exact $\mu_{\mathrm{FCC}}^2$ | Exact $\mu_{(111)}^2$ / $\mu_{(100)}^2$ | Exact $q_{(111)}^{-1}$ (per layer) | Exact $q_{(100)}^{-1}$ (per layer) | $\xi_{(111)}$ / $\xi_{(100)}$ (fm) | Plane Anisotropy | Exact 3D $\langle r^2 \rangle_{\mathrm{FCC}} = 6/m^2$ ($\mathrm{fm}^2$) | Max Green Residual ($n \in [-20, 20]$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`N47` $2\pi$ ($a = d/3$)** | `0.70691` | **`18`** | **`6`** / **`9/2`** | **`0.12701665`** ($4 - \sqrt{15}$) | **`0.15767078`** ($\frac{13 - 3\sqrt{17}}{4}$) | `0.83917` / `0.81179` | `3.872%` | **`2.9983174`** (defect `0`) | `1.84 × 10⁻¹²⁹` |
| **OPEP $1\pi$ ($a = \bar\lambda_\pi$)** | `1.41382` | **`9/2`** | **`3/2`** / **`9/8`** | **`0.31385933`** | **`0.36191420`** | `1.49426` / `1.47546` | **`1.330%`** | **`11.993269`** (defect `0`) | `7.04 × 10⁻¹³⁰` |

Halving $d / a_{\mathrm{Yuk}}$ from `3` (`N47` $2\pi$-exchange) to `3/2` ($1\pi$ OPEP) cuts the discrete FCC plane dispersion anisotropy by `2.91×` (`3.87% → 1.33%`), while the exact 3D lattice second moment $\langle r^2 \rangle_{\mathrm{FCC}} = 12 d^2 / \mu_{\mathrm{FCC}}^2 = 6 / m^2 = 3 \langle z^2 \rangle$ matches the continuum 3D folded-Yukawa kernel $e^{-m r}/(4\pi r)$ identically to `< 10⁻¹²⁰` at **every** ratio $d / a_{\mathrm{Yuk}}$.

---

## Literature

1. **A. C. Zemach**, *"Proton Structure and the Hyperfine Shift in Hydrogen"*, *Phys. Rev.* **104**, 1771–1781 (1956).
2. **J. L. Friar & I. Sick**, *"Zemach Moments for Hydrogen and Deuterium"*, *Phys. Lett. B* **579**, 285–289 (2004) [nucl-th/0310043].
3. **S. G. Karshenboim**, *"Precision Physics of Simple Atoms: QED Tests, Nuclear Structure and Fundamental Constants"*, *Phys. Rep.* **422**, 1–63 (2005) [hep-ph/0509010].
4. **C. E. Carlson, V. Nazaryan, & K. Griffioen**, *"Proton Structure Corrections to Electronic and Muonic Hydrogen Hyperfine Splitting"*, *Phys. Rev. A* **78**, 022517 (2008) [arXiv:0805.2603].
5. **M. O. Distler, J. C. Bernauer, & T. Walcher**, *"The RMS Charge Radius of the Proton and Zemach Moments"*, *Phys. Lett. B* **696**, 343–347 (2011) [arXiv:1011.1861].
6. **A. Antognini et al. (CREMA Collaboration)**, *"Proton Structure from the Measurement of 2S–2P Transition Frequencies of Muonic Hydrogen"*, *Science* **339**, 417–420 (2013).
7. **E. Tiesinga, P. J. Mohr, D. B. Newell, & B. N. Taylor**, *"CODATA Recommended Values of the Fundamental Physical Constants: 2022"*, *Rev. Mod. Phys.* (2025).
8. **H. Yukawa**, *"On the Interaction of Elementary Particles. I"*, *Proc. Phys.-Math. Soc. Japan* **17**, 48–57 (1935).
9. **G. N. Watson**, *"Three Triple Integrals"*, *Q. J. Math.* **10**, 266–276 (1939); **G. S. Joyce**, *"Lattice Green Function for the Face-Centred Cubic Lattice"*, *J. Phys. A* **5**, L65–L68 (1972).
10. **P. Möller & J. R. Nix**, *"Atomic Masses and Nuclear Ground-State Deformations Calculated with a New Macroscopic–Microscopic Model"*, *Nucl. Phys. A* **361**, 117–146 (1981) (folded-Yukawa shell-folding kernel).
