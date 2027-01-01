# Audit: Deep Obstruction Attack on `F8` (UV `S₅` Strand-Weight Equality), `F33` (Muon `Vol(4₁)` vs. `T(2,4)` Hyperbolic-to-Torus Bridge), & `F45` (Unit Stokes Multiplier `S_inst = 1` Resurgence Readout)

- **Date:** 2026-12-30
- **Lean 4 Companion (Stage `T2`):** [`F8F33F45StrandEqualityVolumeAndStokesBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F8F33F45StrandEqualityVolumeAndStokesBridge.lean) (`QOU.StandardModel.F8F33F45StrandEqualityVolumeAndStokesBridge`)
- **Dual-Engine Certified Probe:** [`f8_f33_f45_strand_volume_stokes_probe.py`](../../computations/standard_model/f8_f33_f45_strand_volume_stokes_probe.py)
- **Witness Artifact:** [`f8-f33-f45-strand-volume-stokes.witness.json`](../../computations/standard_model/f8-f33-f45-strand-volume-stokes.witness.json)
- **Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `measurement_based_pass_fail_gates = 0`, `quadrature_calls = 0`, dual `135`-dps `python-flint` (`flint.arb`, `460`-bit balls) + `125`-dps `mpmath` + exact SymPy (`85`-dps witness output, zero raw JSON floats).

---

## 1. Executive Summary & Honest Quarantine Ledger (`fake_retirements = 0`)

This audit performs a unified Stage-`T2` algebraic and `135/125/85`-dps numerical dissection of the three remaining algebraic-to-topological seams in `intro-named-choices.md`: **`F8`** (UV colour/weak strand-weight equality `w_W = w_V`), **`F33`** (the rule assigning hyperbolic volume `Vol(4₁)` to the muon connector rather than `Vol(T(2,4)) = 0`, together with the octahedral tau ceiling), and **`F45`** (unit Stokes multiplier `S_inst = 1` multiplicative screening readout for `m_μ / m_e`).

Every algebraic reduction, ordering obstruction, and numerical sensitivity bound is proved unconditionally over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` and certified across **68 dual-engine quantities** to relative parity `max_rel_diff = 2.77 × 10⁻¹¹³` (`max_arb_rad = 4.44 × 10⁻¹²⁶`, `0` SymPy defects). Equally importantly, the three genuinely continuum/topological inputs that cannot be closed from pure ring algebra alone are isolated inside a single uninstantiated Tier-2 premise class (`F8F33F45ObstructionQuarantinePremise`) with `fake_retirements = 0`:

| F-Row | Proved in Stage-`T2` Lean + `135`-dps Dual Witness | Honestly Quarantined Continuum / Topological Seam |
| :--- | :--- | :--- |
| **`F8`** | Single cross-block `S₅` swap on `A₄*` (`Fin 5`) forces `w_W = w_V` and exact `sin²θ_W(M_U) = 3/8`; naive quantum-dimension split (`[3]_q/3` vs `[2]_q/2`) factors identically as `6 q²(w_W - w_V) = (q - 1)²(2 q² + q + 2) > 0` for all `q > 1`, strictly forcing `sin²θ_W < 3/8` (`-0.00084847` at `q₀`); exact UV breaking bound `|ε| ≤ 1.070%` for `|Δ sin²θ_W| ≤ 10⁻³`. | Dynamical UV mechanism that enforces full `S₅` transitivity across colour and weak strands at `M_U` (`F8 ↔ F40`). |
| **`F33`** | Exact figure-eight `4₁` Thurston ideal-tetrahedron gluing algebra `z² - z + 1 = 0` (`z(1-z) = 1`, `z³ = -1`, `z⁶ = 1`, `(2z - 1)² = -3`, amphicheiral mirror invariance `z ↦ 1 - z`, strict non-existence of real roots); strict separation `Vol(T(2,4)) = 0` (`r_torus = 0`) vs. `Vol(4₁) = 2 v₃ > 0` (`r_μ,bare = 206.76832637`); exact Guéritaud–Futer octahedral tau ceiling `r_τ,geom / r_μ,bare < v₈ / v₃ = 3.6099 < 4` (`4.66×` below `m_τ / m_μ = 16.8170`). | Physical/topological rule assigning the once-punctured-torus bundle connector `μ e⁻¹ ≃ 4₁` volume to the muon mass ratio (and why the tau instead follows the Koide `Q = 2/3` / Bring branch). |
| **`F45`** | Exact Borel–Écalle Stokes composition, inverse, and `O((eΔ)²)` exponential group laws; amphicheiral real-action involutive dichotomy (`S² = 1 ⇒ S = ±1`) + downward screening uniquely selecting `S_inst = +1`; exact linear sensitivity `d(m_μ/m_e)/dS = -r_bare E_ℏ = -4.3585 × 10⁻⁵` (`-210.79 ppb` per unit `ΔS`); CODATA 2022 empirical inversion locks `S_inst = 1.0020 ± 0.1055` (`+0.019σ` at `η`) and `0.9998 ± 0.1053` (`-0.002σ` at metaplectic `w = e^{τ/48}`). | Continuum non-perturbative resurgence proof deriving `S_inst = +1` and selecting multiplicative Koszul-determinant screening `(1 - E_ℏ)` over continuous logarithmic-derivative readout `-∂_τ ln(1 + E₀)`. |

---

## 2. Pillar 1 (`F8`): UV `S₅` Strand-Weight Equality & Symmetry-Breaking Bound

### 2.1 Stage-`T2` Algebraic Theorems
On the five fundamental weights of the Bring / `A₄*` simplex (`Fin 5`, split into three colour strands `{0, 1, 2}` of weight `w_W` and two weak strands `{3, 4}` of weight `w_V`), the cleared UV Weinberg-angle relation is
$$(2 w_W + 6 w_V)\sin^2\theta_W = 3 w_V.$$

1. **`s5_cross_block_swap_forces_strand_equality` & `s5_uv_fixed_point_weinberg_three_eighths`:** Given `S₃ × S₂` block constancy, any single cross-block `S₅` transposition equating one colour strand with one weak strand forces `w_W = w_V`, which in turn forces `8 sin²θ_W = 3` (`sin²θ_W = 3/8` exact) whenever `w_V > 0`.
2. **`uv_weinberg_defect_identity` & `uv_weinberg_lt_three_eighths_iff`:** For arbitrary positive `(w_W, w_V)`,
   $$(2 w_W + 6 w_V)(8\sin^2\theta_W - 3) = 6(w_V - w_W),$$
   so `sin²θ_W < 3/8` holds if and only if `w_V < w_W`.
3. **`qdim_strand_weight_asymmetry_factorization` & `qdim_strand_split_strictly_lowers_weinberg`:** Breaking `S₅ → S₃ × S₂` by assigning naive quantum-dimension weights `w_W = [3]_q / 3 = (q² + 1 + q⁻²)/3` and `w_V = [2]_q / 2 = (q + q⁻¹)/2` satisfies the exact cleared polynomial factorization
   $$6 q^2 (w_W - w_V) = (q - 1)^2 (2 q^2 + q + 2), \qquad q^2 (2 w_W + 6 w_V)(3 - 8\sin^2\theta_W) = (q - 1)^2 (2 q^2 + q + 2).$$
   Over every ordered commutative ring with `q > 1`, both factors on the right are strictly positive, proving unconditionally that naive quantum-dimension weights **always** satisfy `w_W > w_V` and strictly push `sin²θ_W(M_U) < 3/8`.

### 2.2 Dual-Engine `135/125`-dps Certification at Proton-Anchored `q₀`
At `q₀ = 1.1099785827513808...`:
- `w_W^{qdim} = [3]_{q₀}/3 = 1.014585060602...`, `w_V^{qdim} = [2]_{q₀}/2 = 1.005464757778...`,
- `w_W^{qdim} - w_V^{qdim} = 0.009120302824...` (relative asymmetry `ε_qdim = +0.90707%`),
- `sin²θ_W^{S5} = 0.375` exact vs. `sin²θ_W^{qdim} = 0.374151529026...` (`Δsin²θ_W = -0.000848470974`, `-0.22626%`),
- Linear UV slope `∂(sin²θ_W)/∂ε|_{ε=0} = -3/32 = -0.09375`; bounding `|Δsin²θ_W(M_U)| ≤ 10⁻³` requires `|w_W / w_V - 1| ≤ 1.0695%`.

---

## 3. Pillar 2 (`F33`): Hyperbolic-to-Torus Bridge, `4₁` Gluing Algebra, & Octahedral Tau Ceiling

### 3.1 Stage-`T2` Algebraic & Ordering Theorems
The muon braid word closes to the two-component torus link `T(2,4)`, which is Seifert-fibered and has exact zero simplicial/Gromov volume (`Vol(T(2,4)) = 0`). By contrast, the minimal alternating 3-strand braid `σ₁ σ₂⁻¹ σ₁ σ₂⁻¹` (realized as the once-punctured-torus bundle connector `μ e⁻¹`) is the figure-eight knot `4₁`, whose complement `S³ \ 4₁` is glued from two regular ideal hyperbolic tetrahedra of shape `z = e^{iπ/3}` obeying `z² - z + 1 = 0`, attaining the Cao–Meyerhoff minimal hyperbolic volume `Vol(4₁) = 2 v₃ = 6 Λ(π/3)` among all orientable 1-cusped hyperbolic 3-manifolds (`v₃ = 1.0149416064...`).

1. **`fig8_gluing_reciprocal_identity`, `fig8_gluing_cubic_and_sixth_root`, `fig8_gluing_discriminant_neg_three`, `fig8_gluing_amphicheiral_involution`, `fig8_gluing_no_real_root`:** Over every `[CommRing R]`, `z² - z + 1 = 0` forces `z(1 - z) = 1`, `z³ = -1`, `z⁶ = 1`, `(2z - 1)² = -3`, and mirror invariance under `z ↦ 1 - z`. Over every ordered ring, `4(z² - z + 1) = (2z - 1)² + 3 > 0`, proving that the hyperbolic `SL(2, ℂ)` structure of `4₁` is strictly non-real.
2. **`torus_vs_fig8_volume_gap`:** For `ℏ_q > 0` and `v₃ > 0`, the cleared Koszul determinant rule `ℏ_q² r = Vol` forces `r_torus = 0` for `T(2,4)` vs. strictly positive `r_μ,bare > 0` for `4₁`.
3. **`gueritaud_futer_octahedral_tau_ceiling`:** By Guéritaud–Futer (2006), any once-punctured-torus bundle connector `K_τ` satisfies `Vol(K_τ) < 2 v₈`, where `v₈ = 4 G` (`G` = Catalan's constant) is the volume of the regular ideal octahedron. Because `v₈ < 4 v₃`, the Lean theorem proves unconditionally that applying the single-unit `Vol(K) / ℏ_q²` rule to a second lepton connector yields `r_τ,geom < 4 r_μ,bare` strictly.

### 3.2 Dual-Engine `135/125`-dps Certification
- `Vol(4₁) = 2.029883212819307...` (`v₃ = 1.014941606409654...`), `v₈ = 4 G = 3.663862376708876...`, `2 v₈ = 7.327724753417752...`,
- Exact Guéritaud–Futer ceiling ratio: `v₈ / v₃ = 3.609924309... < 4` (`r_τ,geom < 746.418`), which falls short of PDG 2024 `m_τ / m_μ = 16.8170(11)` by a factor of **`4.6585×`** — quantifying sharply why `F33`'s single-unit `Vol / ℏ_q²` rule cannot extrapolate directly to the tau.
- Bare muon Koszul ratio: `r_μ,bare = Vol(4₁) / ℏ_q² = 206.76832637067389...` (`+211.206 ppb`, `+9.494σ` above CODATA 2022 `206.7682827(46)`).

---

## 4. Pillar 3 (`F45`): Borel–Écalle Stokes Automorphism & Unit `S_inst = 1` Sensitivity

### 4.1 Stage-`T2` Algebraic & Selection Theorems
1. **Borel–Écalle Group Law (`stokes_group_composition_order1`, `stokes_group_inverse_order1`, `stokes_exp2_composition`):** Over `[CommRing R]`, the truncated Stokes automorphisms `1 + S e Δ` and `2 + 2 S e Δ + (S e Δ)²` satisfy exact Stokes-multiplier additivity through `O((e Δ)²)` and exact inverse cancellation `(1 + S e Δ)(1 - S e Δ) = 1 - S² e² Δ²`.
2. **Amphicheiral Real-Action Selection (`amphicheiral_involutive_stokes_dichotomy`, `screening_direction_iff_pos_stokes`, `amphicheiral_unitarity_and_screening_selects_unit_stokes`):** Real amphicheirality (`4₁ = \overline{4₁}`) plus involutive unit-norm monodromy (`S² = 1`) forces `S ∈ {+1, -1}` in any ordered ring, and downward screening (`r_scr(S) < r_bare` for `E_ℏ > 0`) uniquely selects **`S_inst = +1`**.
3. **Sensitivity & Denominator Bridge (`stokes_linear_sensitivity_identity`, `stokes_exact_denom_vs_linear_gap`, `stokes_precision_window_iff`):**
   - `r_scr(S₂) - r_scr(S₁) = -(r_bare E_ℏ)(S₂ - S₁)`,
   - Exact denominator `r_bare / (1 + S E_ℏ)` differs from linear `r_bare(1 - S E_ℏ)` by `r_bare(S E_ℏ)² / (1 + S E_ℏ) = +0.0444 ppb` at `S = 1` (`0.0020σ` of CODATA 2022!),
   - Any fractional tolerance `δ` around `r_scr(1)` corresponds identically to `|(S - 1) E_ℏ| ≤ δ`.

### 4.2 Dual-Engine `135/125`-dps Certification & CODATA 2022 Diagnostic Sweep
At `q₀`, `E_ℏ = (2 / 3^{1/4}) e^{-\pi^2 / (6 \ln q_0)} \sqrt{\hbar_q / \ln q_0} = 2.1079298392 \times 10^{-7}` (`210.793 ppb`, matching the pure `q`-side Dedekind determinant `\sqrt{2\hbar_q/(\pi\sqrt{3})}\,\eta(q_0^{-1})` to `0` through `125` digits), with metaplectic half-weight `E_meta = e^{\tau/48} E_ℏ = 2.1125169672 \times 10^{-7}` (`211.252 ppb`).

| Readout / Stokes Multiplier `S_inst` | `m_μ / m_e` (derived) | Residual vs. CODATA 2022 (`ppb`) | Pull vs. CODATA 2022 (`σ`) |
| :--- | :--- | :---: | :---: |
| `S_inst = -1` (anti-screening) | `206.7683699560...` | `+422.00` | `+18.97σ` |
| `S_inst = 0` (bare `Vol(4₁)/ℏ_q²`) | `206.7683263707...` | `+211.21` | `+9.49σ` |
| `S_inst = +1/2` | `206.7683045780...` | `+105.81` | `+4.76σ` |
| **`S_inst = +1` (leading Dedekind `η`)** | **`206.7682827854...`** | **`+0.413`** | **`+0.0186σ`** |
| **`S_inst = +1` (exact `1/(1 + E_ℏ)`)** | **`206.7682827946...`** | **`+0.413`** | **`+0.0186σ`** |
| **`S_inst = +1` (metaplectic `e^{τ/48}`)** | **`206.7682826905...`** | **`-0.0459`** | **`-0.0021σ`** |
| `S_inst = +3/2` | `206.7682609927...` | `-104.98` | `-4.72σ` |
| `S_inst = +2` (double Stokes) | `206.7682392001...` | `-210.38` | `-9.46σ` |
| Rejected continuous `-∂_τ ln(1 + E₀)` | `206.7682901256...` | `+35.91` | `+1.61σ` |

- **Empirical inversion (post-derivation diagnostic only):**
  - Leading `η`: `S_inst^{CODATA} = 1.00196 ± 0.10554` (`+0.019σ` from `1`),
  - Metaplectic half-weight `e^{τ/48}`: `S_inst^{CODATA} = 0.99978 ± 0.10531` (`-0.002σ` from `1`).
- **Precision windows:** A `0.005%` (`50 ppm`) window allows `|S - 1| ≤ 237.20`, a `1 ppb` window pins `|S - 1| ≤ 0.00474` (`±0.47%`), and CODATA 2022 (`22.25 ppb` `1σ`) directly tests `S_inst = 1` to `±10.5%`, excluding `S = 0` (`9.49σ`), `S = +2` (`-9.46σ`), and `S = -1` (`18.97σ`).

---

## 5. Verification Gates
- **Lean 4 `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`
- **`lean-best-practices-lint.py --fail-on minor`**: `critical=0, major=0, minor=0`
- **SymPy algebraic certification**: `0` defects across all 3 pillars
- **Dual-engine `135/125`-dps certification**: `68` quantities, `max_rel_diff = 2.77 × 10⁻¹¹³`, `max_arb_rad = 4.44 × 10⁻¹²⁶`, `0` raw JSON floats
- **`nonexact-compute-audit.py`**: `{}` (`0` findings)
- **`ruff check`**: `All checks passed!`
- **`literature-first-check.py --base origin/main`**: `EXIT 0`

---

## Literature

1. **H. Georgi and S. L. Glashow**, "Unity of All Elementary-Particle Forces," *Phys. Rev. Lett.* **32**, 438–441 (1974). (Canonical `SU(5)` / `S₅`-symmetric `sin²θ_W(M_U) = 3/8` unification benchmark.)
2. **W. P. Thurston**, *The Geometry and Topology of Three-Manifolds* (Princeton University Lecture Notes, 1979). (Hyperbolic decomposition of `S³ \ 4₁` into two regular ideal tetrahedra with `z² - z + 1 = 0` and vanishing simplicial volume for Seifert-fibered torus links.)
3. **C. Cao and G. R. Meyerhoff**, "The orientable cusped hyperbolic 3-manifolds of minimum volume," *Invent. Math.* **146**, 451–478 (2001). (Proof that `S³ \ 4₁` and its sister attain the unique minimum volume `2 v₃ = 2.0298832128...` among orientable cusped hyperbolic 3-manifolds.)
4. **F. Guéritaud and D. Futer**, "On canonical triangulations of once-punctured torus bundles and two-bridge link complements," *Geom. Topol.* **10**, 1239–1284 (2006), [arXiv:math/0406242]. (Volume ceiling `< 2 v₈` for once-punctured-torus bundle connectors, establishing the octahedral tau obstruction in `F33`.)
5. **R. M. Kashaev**, "The hyperbolic volume of knots from the quantum dilogarithm," *Lett. Math. Phys.* **39**, 269–275 (1997). (Volume conjecture linking quantum invariants to `Vol(4₁)`.)
6. **H. Murakami and J. Murakami**, "The colored Jones polynomials and the simplicial volume of a knot," *Acta Math.* **186**, 85–104 (2001). (Simplicial-volume formulation separating hyperbolic knots from torus links with zero Gromov norm.)
7. **J. Écalle**, *Les Fonctions Résurgentes*, Vols. I–III (Publications Mathématiques d'Orsay, 1981–1985). (Alien derivatives and Borel–Écalle Stokes automorphism group law.)
8. **I. Aniceto, G. Başar, and R. Schiappa**, "A Primer on Resurgent Transseries and Their Asymptotics," *Phys. Rep.* **809**, 1–135 (2019), [arXiv:1802.10441]. (Stokes automorphism algebra, real-action resurgence, and non-perturbative transseries.)
9. **S. Garoufalidis, J. Gu, and M. Mariño**, "The Resurgent Structure of Quantum Knot Invariants," *Commun. Math. Phys.* **386**, 469–493 (2021), [arXiv:2007.10190]. (Resurgence and Stokes constants of the figure-eight knot `4₁`.)
10. **S. Garoufalidis and D. Zagier**, "Knots and their related `q`-series," *SIGMA* **19**, 082 (2023), [arXiv:2304.09377]. (Modular `q`-series and Dedekind `η` asymptotics of the `4₁` knot invariant.)
11. **E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022)**, "CODATA Recommended Values of the Fundamental Physical Constants: 2022," *Rev. Mod. Phys.* **97**, 025002 (2025). (`m_μ / m_e = 206.7682827(46)`.)
12. **S. Navas et al. (Particle Data Group)**, "Review of Particle Physics," *Phys. Rev. D* **110**, 030001 (2024). (`m_τ / m_μ = 16.8170(11)`, `sin²θ_W(M_Z)` MS-bar benchmark.)
