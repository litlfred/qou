# Post-Newtonian Precision Gravity (`PPN`), Binary-Pulsar Quadrupole Decay (`PSR B1913+16`, `PSR J0737-3039A/B`), and `GW170817` 4D $A_4^*$ Lattice Dispersion Audit

**Date:** 2026-12-30
**Status:** Stage-`T2` Lean `v4.35.0` formalization + 115/85-dps dual-engine (`python-flint` + `mpmath` + `SymPy`) certified witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`).
**Honest `F26` Verdict:** **`F26` (`G_N / M_Pl`) remains OPEN** — solar-system PPN, binary-pulsar radiative damping, and `GW170817` gravitational-wave propagation confirm the Einstein–Hilbert continuum limit (`γ = β = 1`) and clear the isotropic 4D $A_4^*$ UV lattice by `> 60` orders of magnitude, but constrain *deviations from GR* rather than deriving the dimensionless UV bridge $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ (per `#21859` and `#21872`).

---

## 1. Executive Summary & Architectural Separation

Building directly on QOU's Einstein–Hilbert continuum pullback (`#21825`), exact 4D $A_4^*$ Voronoi `3 S_1 + S_2` fourth-order isotropy (`#21836`, `#21872`), and discrete horizon thermodynamics (`#21885`), this audit formalizes and dual-engine certifies three canonical empirical regimes of relativistic gravity under a strict zero-fit contract (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

| Pillar | Stage-`T2` Algebraic Core (`[CommRing R]` / `[LinearOrder R]`) | Dual-Engine Zero-Fit Result (`115/85`-dps) | Descriptive Empirical Comparison (`comparison_boundary_experimental`) |
| --- | --- | --- | --- |
| **1. Solar-System PPN** | `2 κ_Shap = 1 + γ`, `3 κ_peri = 2 + 2γ - β`, `η_N = 4β - γ - 3`; exact triangle `12(κ_peri - 1) + η_N = 14(κ_Shap - 1)`; GR uniqueness iff `κ_peri = 1 ∧ η_N = 0 ↔ γ = 1 ∧ β = 1` | Mercury $\Delta\phi = 42.9805''/\mathrm{cy}$; solar limb $\theta_\odot = 1.7512''$; $\eta_N = 0$ | MESSENGER `42.9799 ± 0.0009″/cy` (`+0.69σ`); `Cassini` `γ - 1 = (2.1 ± 2.3)×10⁻⁵` (`-0.91σ`); LLR `|η_N| < 4.4×10⁻⁴` |
| **2. Binary Pulsars** | Cleared Peters–Mathews numerator `96 + 292 e² + 37 e⁴`, strict monotonicity, `1 < f(e)` for `0 < e < 1`, equal-mass ceiling `4ν ≤ 1`, decay monotonicity | `PSR B1913+16`: $f(e) = 11.8568$, $\dot P_b^{\mathrm{GR}} = -2.40210\times 10^{-12}$; `PSR J0737-3039A/B`: $f(e) = 1.05154$, $\dot P_b^{\mathrm{GR}} = -1.24781\times 10^{-12}$ | Weisberg & Huang 2016 ratio `0.9983 ± 0.0016` (`1.06σ`); Kramer et al. PRX 2021 ratio `0.999963 ± 0.000063` (`0.59σ`, `0.0063%` precision) |
| **3. `GW170817` & $A_4^*$ Lattice** | Exact `3 S₁ + S₂` isotropy (`C₂ = 12, C₄ = 6, α_lat = 1/24`), `6(24 - x)(c² - v_g²) = c² x (18 - x)` (`v_g < c`), massive-graviton `ω²(c² - v_g²) = c² ω_g²` | At `100 Hz`: Planck `a_Pl` gives `(c - v_g)/c = 7.172 × 10⁻⁸³` (**`67.62 dex`** below bound); `SO(10)` GUT `a_GUT` gives `8.46×10⁻⁷⁸`–`4.51×10⁻⁷⁶` (**`60.82–62.55 dex`** below bound); macroscopic ceiling `a_max = 0.10453 m` | LVK/Fermi `GW170817`: `|c_GW - c|/c < 3 × 10⁻¹⁵`; LVK GWTC-3 `m_g < 1.27 × 10⁻²³ eV` (`λ_g > 9.763 × 10¹⁶ m = 3.164 pc`) |

All mathematical assertions test only pure symbolic identities, dual-engine `FLINT 384-bit` vs `mpmath 115-dps` parity (`max_rel_diff = 2.67 × 10⁻¹¹⁴`), and exact algebraic orderings. External experimental numbers are strictly isolated inside `comparison_boundary_experimental`.

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Module: `folio/quantum-observable-universe/lean/QOU/Gravity/PPNBinaryPulsarAndGW170817A4StarBridge.lean`, registered in `folio/quantum-observable-universe/lean/QOU.lean`.

All theorems are proved field-free over `[CommRing R]` or `[LinearOrder R] [IsStrictOrderedRing R]`, with zero global instances, compiled locally with `lean -DautoImplicit=false -DwarningAsError=true` (`EXIT 0`) and `lean-best-practices-lint --fail-on minor` (`0/0/0`).

### 2.1 PPN Linearization & GR Uniqueness (`Section 1`)
From the three cleared Post-Newtonian observable definitions (`2 κ_Shap = 1 + γ`, `3 κ_peri = 2 + 2γ - β`, `η_N = 4β - γ - 3`):
- **`ppn_beta_free_consistency_triangle`:** `12 (κ_peri - 1) + η_N = 7 (γ - 1)`,
- **`ppn_observable_triangle`:** `12 (κ_peri - 1) + η_N = 14 (κ_Shap - 1)` (pure observable identity linking Mercury, LLR, and `Cassini` with both `γ` and `β` eliminated!),
- **`ppn_gamma_free_beta_inversion`:** `2 η_N + 3 (κ_peri - 1) = 7 (β - 1)`,
- **`ppn_shapiro_perihelion_beta_inversion`:** `β - 1 = 4 (κ_Shap - 1) - 3 (κ_peri - 1)`,
- **`ppn_gr_uniqueness_iff`:** `(κ_peri = 1 ∧ η_N = 0) ↔ (γ = 1 ∧ β = 1)`.

### 2.2 Peters–Mathews Quadrupole Decay (`Section 2`)
For the cleared eccentricity numerator `petersMathewsNum e = 96 + 292 e² + 37 e⁴`:
- **`petersMathewsNum_diff_factor` & `petersMathewsNum_strict_mono`:** Exact factorization `(e₂ - e₁)(e₂ + e₁)(292 + 37(e₂² + e₁²))` proving strict monotonicity on `e ≥ 0`.
- **`petersMathews_enhancement_gt_one`:** For any `0 < e`, `0 < s`, `s² = 1 - e²`, `96 f_e s⁷ = petersMathewsNum e`, strictly `1 < f_e`.
- **`binary_symmetric_mass_ratio_ceiling`:** `(m₁ + m₂)² (1 - 4ν) = (m₁ - m₂)² ⇒ 4ν ≤ 1`.
- **`petersMathews_decay_mono_in_enhancement`:** Strict monotonicity of `(-Ṗ_b)` with respect to `f_e` from `5 c⁵ (-Ṗ_b) = 192 π ν v_orb⁵ f_e`.

### 2.3 Exact 4D $A_4^*$ `O(k⁴)` Isotropic Dispersion & `GW170817` (`Section 3`)
On the 4D $A_4^*$ Voronoi neighbor shell `3 S₁ + S₂` (10 Type-I vectors of squared length `4/5` weighted by `3` plus 20 Type-II vectors of squared length `6/5` weighted by `1`, matching the exact `3:1` Hodge-star ratio from `#21836` and `#21872`), SymPy certifies:
$$\sum_{v \in 3S_1 + S_2} (v\cdot k)^2 = 12 \|k\|^2, \qquad \sum_{v \in 3S_1 + S_2} (v\cdot k)^4 = 6 \|k\|^4$$
with **identically zero fourth-order anisotropy defect** (unlike 4D hypercubic `ℤ⁴`, which suffers a `4:1` axial-vs-diagonal dispersion anisotropy: `α_axis = 1/12` vs `α_diag = 1/48`). Expanding the discrete Laplacian gives:
$$\omega^2 = c^2 k^2 \left(1 - \alpha_{\mathrm{lat}} (a k)^2\right), \qquad \alpha_{\mathrm{lat}}(A_4^*) = \frac{C_4}{12 C_2} = \frac{6}{144} = \frac{1}{24}.$$

In Lean (`Section 3`), we prove:
- **`a4star_dispersion_group_velocity_cleared`:** From `ω² = c² k² (1 - α_lat x)` and `ω v_g = c² k (1 - 2 α_lat x)` (`x = (a k)²`), `c² k² ((1 - α_lat x) v_g² - c² (1 - 2 α_lat x)²) = 0`.
- **`a4star_subluminal_defect_identity`:** `(1 - α_lat x)(c² - v_g²) = c² α_lat x (3 - 4 α_lat x)`.
- **`a4star_exact_24_defect_identity`:** At `24 α_lat = 1`, `6 (24 - x)(c² - v_g²) = c² x (18 - x)` (leading small-`x` shift `(c - v_g)/c = (1/16)(a k)² + (11/1536)(a k)⁴ + ...`).
- **`a4star_strict_subluminality`:** Strict `v_g < c` throughout the physical Brillouin interior `0 < α_lat x < 3/4`.
- **`massive_graviton_subluminal_identity` & `massive_graviton_strict_subluminality`:** For `ω² = c² k² + ω_g²`, exact `ω²(c² - v_g²) = c² ω_g²` and strict `v_g < c` for `ω_g > 0`.

---

## 3. Dual-Engine `115/85`-dps Quantitative Census (`selected = "none"`)

Certified witness: `computations/standard_model/ppn-binary-pulsar-and-gw170817-a4star.witness.json` produced by `computations/standard_model/ppn_binary_pulsar_and_gw170817_a4star_probe.py`.

- **Cross-Engine Parity (13 observables, FLINT 384-bit vs mpmath 115-dps):** $\max |\Delta_{\mathrm{rel}}| = 2.671 \times 10^{-114}$.
- **Solar-System PPN (SI 2019 / IAU 2015 constants, $T_\odot = 4.92549094764 \times 10^{-6}\,\mathrm{s}$):**
  - Mercury GR perihelion precession: $42.980519''/\text{Julian century}$ (vs Park et al. 2017 MESSENGER $42.9799 \pm 0.0009''/\text{cy}$, $+0.69\sigma$).
  - Solar-limb light deflection: $1.751190''$.
  - `Cassini` Shapiro delay (`γ - 1 = (2.1 ± 2.3) × 10⁻⁵`, `-0.91σ`); LLR Nordtvedt (`|η_N| < 4.4 × 10⁻⁴`, GR `η_N = 0`).
- **Binary-Pulsar Quadrupole Decay:**
  - **Hulse–Taylor `PSR B1913+16`** ($P_b = 0.322997448918\,\mathrm{d}$, $e = 0.6171340$, $m_p = 1.438\,M_\odot$, $m_c = 1.390\,M_\odot$): $\nu = 0.249928$, $f(e) = 11.856837$, $\dot P_b^{\mathrm{GR}} = -2.402102 \times 10^{-12}\,\mathrm{s/s}$ (Weisberg & Huang 2016 intrinsic/GR ratio $0.9983 \pm 0.0016$, $1.06\sigma$).
  - **Double Pulsar `PSR J0737-3039A/B`** ($P_b = 0.1022515592973\,\mathrm{d}$, $e = 0.087777023$, $m_A = 1.338185\,M_\odot$, $m_B = 1.248868\,M_\odot$): $\nu = 0.249702$, $f(e) = 1.051543$, $\dot P_b^{\mathrm{GR}} = -1.247810 \times 10^{-12}\,\mathrm{s/s}$ (Kramer et al. PRX 2021 intrinsic/GR ratio $0.999963 \pm 0.000063$, $0.59\sigma$, `0.0063%` precision).
- **`GW170817` (`f = 100 Hz`, $k = 2.095845 \times 10^{-6}\,\mathrm{m}^{-1}$, $|c_{\mathrm{GW}} - c|/c < 3 \times 10^{-15}$) vs 4D $A_4^*$ Lattice Spacings:**

| Lattice Spacing Arm (`selected = "none"`) | Scale $M$ or $\ell$ | Cell Spacing $a$ (m) | Exact $(c - v_g)/c$ at `100 Hz` | Margin Below `GW170817` (`dex`) |
| --- | --- | --- | --- | --- |
| Planck length $a_{\mathrm{Pl}} = \ell_{\mathrm{Pl}}$ | $M_{\mathrm{Pl}} = 1.22089 \times 10^{19}\,\mathrm{GeV}$ | $1.61626 \times 10^{-35}$ | $7.17163 \times 10^{-83}$ | **`67.62 dex`** |
| `#21778` `HiggsPair_010` `SO(10)` GUT | $M_U = 3.55492 \times 10^{16}\,\mathrm{GeV}$ | $5.55082 \times 10^{-33}$ | $8.45888 \times 10^{-78}$ | **`62.55 dex`** |
| `#21778` `Bidoublet_100` `SO(10)` GUT | $M_U = 8.24927 \times 10^{15}\,\mathrm{GeV}$ | $2.39205 \times 10^{-32}$ | $1.57087 \times 10^{-76}$ | **`61.28 dex`** |
| `#21778` `Doublet_110` `SO(10)` GUT | $M_U = 4.86622 \times 10^{15}\,\mathrm{GeV}$ | $4.05504 \times 10^{-32}$ | $4.51428 \times 10^{-76}$ | **`60.82 dex`** |
| Macroscopic `GW170817` saturation $a_{\max}$ | — | $0.104535$ (`10.45 cm`) | $3.00000 \times 10^{-15}$ | `0.00 dex` (`33.81 dex` above $\ell_{\mathrm{Pl}}$) |

- **LVK GWTC-3 Graviton Mass Ceiling ($m_g < 1.27 \times 10^{-23}\,\mathrm{eV}/c^2$):**
  - Graviton Compton wavelength $\lambda_g = h / (m_g c) > 9.76254 \times 10^{16}\,\mathrm{m} = 3.1638\,\mathrm{pc}$,
  - Implied fractional speed shift at `100 Hz`: $(c - v_g)/c < 4.71505 \times 10^{-22}$ (over `6` orders of magnitude tighter than `GW170817`'s direct time-of-flight ceiling, while still `> 54` orders of magnitude above any Planck or GUT $A_4^*$ dispersion shift).

---

## 4. Honest Open-Boundary Accounting

- **`fake_retirements = 0`:** Neither `F26` (`G_N / M_Pl`) nor any UV quantum-gravity selection is retired by this audit. Passing solar-system PPN, binary-pulsar quadrupole damping, and `GW170817` dispersion bounds verifies **consistency with Einstein–Hilbert General Relativity** and **absence of low-energy Lorentz/isotropy violation** on the 4D $A_4^*$ lattice, while the Stage-2 dimensionless hierarchy ratio $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ remains honestly OPEN (see `#21859` and `#21872`).
- **Continuum-bridge caveat:** The Stage-`T2` Lean theorems certify cleared polynomial and strict-order identities over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`. Mapping the discrete Reeb-clock / $A_4^*$ Regge action to the macroscopic PPN metric remains a Tier-2 continuum-limit bridge documented in `#21825` and `#21872`.

---

## Literature

1. **C. M. Will**, *"The Confrontation between General Relativity and Experiment"*, *Living Reviews in Relativity* **17**, 4 (2014), arXiv:1403.7377 — canonical PPN framework ($\gamma$, $\beta$, $\eta_N = 4\beta - \gamma - 3$, perihelion advance, Shapiro delay, binary-pulsar tests).
2. **B. Bertotti, L. Iess, and P. Tortora**, *"A test of general relativity using radio links with the Cassini spacecraft"*, *Nature* **425**, 374–376 (2003) — Shapiro time-delay measurement $\gamma - 1 = (2.1 \pm 2.3) \times 10^{-5}$.
3. **R. S. Park et al.**, *"Precession of Mercury's Perihelion from Ranging to the MESSENGER Spacecraft"*, *The Astronomical Journal* **153**, 121 (2017) — Mercury relativistic perihelion advance $42.9799 \pm 0.0009''/\text{century}$.
4. **F. Hofmann and J. Müller**, *"Relativistic tests with lunar laser ranging"*, *Classical and Quantum Gravity* **35**, 035015 (2018) — Lunar Laser Ranging strong-equivalence-principle bound $|\eta_N| < 4.4 \times 10^{-4}$.
5. **P. C. Peters and J. Mathews**, *"Gravitational Radiation from Point Masses in a Keplerian Orbit"*, *Physical Review* **131**, 435–440 (1963) — exact quadrupole eccentricity enhancement factor $f(e) = (1 + \frac{73}{24}e^2 + \frac{37}{96}e^4)(1 - e^2)^{-7/2}$.
6. **J. M. Weisberg and Y. Huang**, *"Relativistic Measurements from Timing the Binary Pulsar PSR B1913+16"*, *The Astrophysical Journal* **829**, 55 (2016), arXiv:1606.02744 — Hulse–Taylor orbital period decay ratio $0.9983 \pm 0.0016$.
7. **M. Kramer et al.**, *"Strong-Field Gravity Tests with the Double Pulsar"*, *Physical Review X* **11**, 041050 (2021), arXiv:2112.06795 — `PSR J0737-3039A/B` quadrupole orbital decay ratio $0.999963 \pm 0.000063$ (`0.0063%` precision).
8. **LIGO Scientific Collaboration, Virgo Collaboration, Fermi Gamma-ray Burst Monitor, and INTEGRAL**, *"Gravitational Waves and Gamma-Rays from a Binary Neutron Star Merger: GW170817 and GRB 170817A"*, *The Astrophysical Journal Letters* **848**, L13 (2017), arXiv:1710.05834 — speed-of-gravity bound $-3 \times 10^{-15} \le (c_{\mathrm{GW}} - c)/c \le +7 \times 10^{-16}$.
9. **LIGO Scientific Collaboration, Virgo Collaboration, and KAGRA Collaboration**, *"Tests of General Relativity with GWTC-3"*, arXiv:2112.06861 (2021) — graviton-mass upper limit $m_g < 1.27 \times 10^{-23}\,\mathrm{eV}/c^2$ (90% CL).
10. **J. H. Conway and N. J. A. Sloane**, *Sphere Packings, Lattices and Groups*, 3rd ed., Springer (1999) — 4D $A_4^*$ Voronoi polytope (`30` facets in two orbits `10 + 20`) and fourth-order lattice isotropy.
11. **CODATA 2022 / IAU 2015 / SI 2019**, exact SI definitions of $c, h, e$, IAU nominal $GM_\odot = 1.3271244 \times 10^{20}\,\mathrm{m}^3\,\mathrm{s}^{-2}$, $R_\odot = 6.957 \times 10^8\,\mathrm{m}$, and CODATA 2022 $G_N = 6.67430 \times 10^{-11}\,\mathrm{m}^3\,\mathrm{kg}^{-1}\,\mathrm{s}^{-2}$.
12. **QOU Internal Upstream Witnesses & Audits:** `#21778` (`so10-heavy-threshold-and-weinberg-alphas-closure.witness.json`), `#21825` (Einstein–Hilbert continuum pullback & `F26` audit), `#21836` (`A4StarFluidIsotropyAndEnsembleNSViscosityBridge` `3:1` shell), `#21859` (`F26` dimensional transmutation), `#21872` (4D $A_4^*$ Regge–Hilbert vs Wilson action), `#21885` ($A_4^*$ horizon entropy & Hawking bounds).
