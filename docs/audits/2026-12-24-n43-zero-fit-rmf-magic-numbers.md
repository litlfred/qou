# Audit: Zero-Fit `N43` Relativistic Mean-Field (`W_SO = 796.48 MeV`, `M*/M_N = 0.5341`) & `7/7` Nuclear Magic Numbers (`0` False Positives)

- **Date:** 2026-12-24
- **Tracking:** Issue `#18883` (`qou-hd24`, `N43`), cross-referenced by PR `#18911` (`AlphaSpectrumPreformation`)
- **Stage-T2 Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/RelativisticMeanFieldMagicNumbers.lean` (registered in `QOU.lean`, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Classical`, `0 sorry`, `0` custom axioms)
- **85-dps Certified Probe:** `computations/nuclear/rmf_magic_numbers_n43_probe.py` (`python-flint` `flint.arb` 105-dps ball arithmetic + independent `mpmath` 105-dps cross-check)
- **Stamped Witness:** `computations/nuclear/rmf-magic-numbers-n43.witness.json` (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64)

---

## 1. Executive Summary

Evaluating the relativistic Dirac–Walecka mean-field (QHD-I) self-consistency equations at QOU's own zero-free-parameter nuclear saturation point — using **zero fitted parameters** beyond `(Cal_e, Cal_q, Cal_pi)` — derives the strong nuclear spin–orbit coupling from first principles:

1. **Zero-fit QOU saturation point `(ρ_0^FCC, B_sat^QOU)`:**
   - **Density (`N47` FCC lattice, `d_FCC = (3/2) ħc / m_π`):**
     $$\rho_0^{\mathrm{FCC}} = \frac{\sqrt{2}}{d_{\mathrm{FCC}}^3} = 0.14827287\;\mathrm{fm}^{-3}, \qquad r_{0,\mathrm{FCC}} = 1.17206015\;\mathrm{fm}, \qquad k_F = 1.2996235\;\mathrm{fm}^{-1}.$$
   - **Bulk saturation binding energy (`L1_0` infinite symmetric FCC lattice from `state_keyed_tl46_fcc_2548_binding`, PR `#18906`):**
     Every site in infinite alternating-plane (`L1_0`) symmetric FCC nuclear matter has degree `12`, port cap `c = 3/12 = 1/4`, and edge weight `s_e = z_m / q_0^2`, giving:
     $$B_{\mathrm{sat}}^{\mathrm{QOU}} = s_e(4 b_{pn} + 2 b_{\mathrm{like}}) + 2 w_{\mathrm{face}} + \frac{1}{2} w_{\mathrm{tet}} + \frac{3}{2} w_{\mathrm{hinge}} + \frac{1}{4} w_{\mathrm{oct}} = 16.6248813\;\mathrm{MeV}.$$
2. **Exact Dirac–Walecka QHD-I solution (`M* = M_N - g_S σ`, certified via `flint.arb` ball arithmetic):**
   - Effective nucleon mass ratio: **`M*/M_N = 0.534101`** (`M* = 501.473 MeV` at QOU `M_N = 938.910 MeV`).
   - Scalar attraction & vector repulsion: `U_S = -437.437 MeV`, `U_V = +359.042 MeV` (central cancellation `U_cent = U_V + U_S = -78.395 MeV`, constructive spin–orbit addition **`W_SO = U_V - U_S = 796.480 MeV`**, or `796.489 MeV` at CODATA `M_N`).
   - Exact scale-invariant dimensionless spin–orbit ratio (`M_N`, `ħc`, and `r_0` cancel identically!):
     $$C_{\mathrm{SO}}^{\mathrm{RMF}} = \frac{W_{\mathrm{SO}}}{16 M_N M^*}\,\frac{(\hbar c / r_{0,\mathrm{FCC}})^2}{\hbar\omega_{\mathrm{unit}}} = \frac{1}{20}\left(\frac{2}{3}\right)^{1/3}\frac{W_{\mathrm{SO}}}{M^*} = 0.06937464\dots$$
     (and `0.069423` under PR `#18911`'s `m_p`-normalized `ħω_unit`), agreeing within **`+3.38%`** with QOU's independent zero-fit Kenyon–Reeb ribbon coupling `C_K(q_0) = ρ_q (q_0 - 1) / 2 = 0.06710738`!
3. **`7/7` nuclear magic numbers with `0` false positives (`cum ≤ 184`):**
   - Paired with QOU's zero-fit centrifugal term `D_Thomas(q_0) = (q_0 - 1) / (4 q_0^2) = 0.02231613`, `(1, C_SO^RMF, D_Thomas(q_0))` lies strictly inside all `6` facets of the Lean-proved zero-false-positive hexagonal chamber `InZeroFPSevenMagicGapChamber`, reproducing **ALL `7/7` nuclear magic numbers `[2, 8, 20, 28, 50, 82, 126]`** with **`0` false positives** across all `30` spherical subshells up to cumulative occupancy `184` (`min_magic_gap = 0.338275 ħω` at `126` vs `max_nonmagic_gap = 0.293643 ħω` at `40`, margin `+0.044632 ħω` = `+15.2%`).
4. **Complete falsification of soft RMF & non-relativistic Thomas spin–orbit:**
   - **Non-relativistic Thomas (`M* = M_N`, same `W_SO = 796.48 MeV`):** `W_SO / M_N = 0.8483 ≤ 1.38`, `C_SO = 0.037053` → loses `28` to harmonic-oscillator `40` (`6/7` hits, `1` FP). Relativistic effective-mass enhancement `M_N / M* ≈ 1.872×` is **mathematically mandatory**.
   - **Soft RMF models (`Exp`, `Guichon QMC` at touching radius `R_B = d_FCC/2`, `ZM1`):** all yield `M*/M_N ∈ [0.80, 0.85]`, `W_SO ≤ 316 MeV`, `W_SO / M* ≤ 0.42 ≤ 1.38`, `C_SO ≤ 0.019` → **only `3/7` magic hits (`4` FP: `[2, 8, 20, 40, 70, 138, 184]`)**, provably excluded by Lean `soft_rmf_wso_mstar_obstruction` and `soft_rmf_loses_28_50_82_126_to_ho_closures`.

---

## 2. Literature & Prior Art

1. **Goeppert Mayer, M. (1949), *On Closed Shells in Nuclei. II*, Phys. Rev. 75, 1969–1970:** Established that strong inverted nuclear spin–orbit coupling (`j = ℓ + 1/2` lowered below `j = ℓ - 1/2`) drops the four intruder orbitals `1f_{7/2}, 1g_{9/2}, 1h_{11/2}, 1i_{13/2}` to convert the 3D harmonic-oscillator closures `2, 8, 20, 40, 70, 112` into the observed magic ladder `2, 8, 20, 28, 50, 82, 126`.
2. **Haxel, O., Jensen, J. H. D. & Suess, H. E. (1949), *On the "Magic Numbers" in Nuclear Structure*, Phys. Rev. 75, 1766:** Independent formulation of the strong spin–orbit shell model producing all seven canonical nuclear magic closures.
3. **Walecka, J. D. (1974), *A Theory of Highly Condensed Matter*, Ann. Phys. (N.Y.) 83, 491–529:** Introduced the relativistic scalar-vector (`σ–ω`) quantum hadrodynamics mean-field model (QHD-I), showing that nuclear saturation arises from the cancellation of large attractive scalar (`U_S ~ -400 MeV`) and repulsive vector (`U_V ~ +350 MeV`) self-energies.
4. **Serot, B. D. & Walecka, J. D. (1986), *The Relativistic Nuclear Many-Body Problem*, Adv. Nucl. Phys. 16, 1–327:** Established the Dirac upper-component spin–orbit enhancement in QHD-I: `U_S` and `U_V` cancel in the central potential `U_V + U_S` but add constructively in `W_SO = U_V - U_S ~ 750–800 MeV`, while the reduced Dirac effective mass `M* = M_N + U_S ≈ 0.54 M_N` amplifies the spin–orbit potential by `(M_N / M*)` (and `(M_N / M*)²` in the local derivative operator).
5. **Ring, P. (1996), *Relativistic Mean Field Theory in Finite Nuclei*, Prog. Part. Nucl. Phys. 37, 193–263:** Comprehensive review demonstrating that realistic magic shell gaps across the nuclear chart (`28, 50, 82, 126`) require `M*/M_N ≈ 0.53–0.60` (`W_SO ≈ 700–800 MeV`), whereas models with large `M*/M_N ≥ 0.75` fail to reproduce nuclear spin–orbit splittings.
6. **Zimányi, J. & Moszkowski, S. A. (1990), *Nuclear equation of state with derivative scalar coupling*, Phys. Rev. C 42, 1416–1421; Guichon, P. A. M. (1988), Phys. Lett. B 200, 235–240; Guichon et al. (1996), Nucl. Phys. A 601, 349–379:** Soft scalar-coupling models (`ZM1`, `Exp`, `Guichon QMC`) whose reduced scalar response yields `M*/M_N ≈ 0.80–0.85` and consequently too-weak spin–orbit splittings (`W_SO ≤ 316 MeV`).
7. **Ginocchio, J. N. (1997), *Pseudospin as a Relativistic Symmetry*, Phys. Rev. Lett. 78, 436–439:** Relativistic Dirac upper-component reduction tying spin–orbit strength directly to `V(r) - S(r)` and pseudospin symmetry to `V(r) + S(r) ≈ 0`.

---

## 3. Exact Mathematical & Physical Derivation

### 3.1 Scale-Invariant Cleared-Denominator RMF Spin–Orbit Law

In the Dirac–Walecka upper-component reduction for a spherical Woods–Saxon / FCC saturation well of depth `W_SO = U_V - U_S` and reduced effective mass `M* = M_N + U_S`, the dimensionless Nilsson spin–orbit coupling relative to QOU's `N47` FCC oscillator unit
$$\hbar\omega_{\mathrm{unit}} = \frac{5}{4}\,\frac{(\hbar c)^2}{M_N r_{0,\mathrm{FCC}}^2}\left(\frac{3}{2}\right)^{1/3}$$
is given by:
$$C_{\mathrm{SO}}^{\mathrm{RMF}} = \frac{W_{\mathrm{SO}}}{16 M_N M^*}\,\frac{(\hbar c / r_{0,\mathrm{FCC}})^2}{\hbar\omega_{\mathrm{unit}}}.$$
Substituting `ħω_unit` cancels **`M_N`, `ħc`, and `r_{0,FCC}` identically** (`rmf_spinOrbit_exact_scale_cancellation`):
$$20\,M^*\,\left(\frac{3}{2}\right)^{1/3} C_{\mathrm{SO}}^{\mathrm{RMF}} = W_{\mathrm{SO}} \quad\Longleftrightarrow\quad 12000\,(M^*)^3\,(C_{\mathrm{SO}}^{\mathrm{RMF}})^3 = W_{\mathrm{SO}}^3$$
(`rmf_spinOrbit_cubic_polynomial_law`). This pure polynomial identity over any `[CommRing R]` bridges relativistic mean-field thermodynamics directly into the polyhedral magic-number chamber `InZeroFPSevenMagicGapChamber` with zero irrational roots and zero `[Field]` hypotheses:
- **Sufficiency (`rmf_cubic_window_implies_seven_of_seven_magic`):** On QOU's `D_Thomas(q_0)` slice `223/10000 < D/ω < 224/10000`, **any** RMF model with `1.42 < W_SO / M* < 1.68` automatically satisfies `0.062 < C_SO^RMF / ω < 0.0735`, enters `InZeroFPSevenMagicGapChamber`, and yields all **`7/7` magic numbers `[2, 8, 20, 28, 50, 82, 126]` with `0` false positives** up to `cum ≤ 184`.
- **Obstruction (`soft_rmf_wso_mstar_obstruction`):** Conversely, **any** RMF model (or non-relativistic model) with `W_SO / M* ≤ 1.38` satisfies `C_SO / ω < 41/676`, lying strictly outside `InZeroFPSevenMagicGapChamber` for **every** `D`.

### 3.2 Zero-Fit `L1_0` FCC Saturation Point & Walecka QHD-I Self-Consistency

At QOU's zero-fit saturation point (`ρ_0^FCC = 0.14827287 fm⁻³`, `k_F = 1.2996235 fm⁻¹`, `B_sat^QOU = 16.6248813 MeV`), for any scalar coupling law `M*(x) = M_N f(x)` (`x = g_S σ / M_N`, `y = M*/M_N`), Hugenholtz–Van Hove saturation (`E/A = μ = M_N - B_sat`) fixes the vector self-energy `U_V(y) = M_N - B_sat - √((ħc k_F)^2 + (y M_N)^2)` and zero pressure (`P = 0`) reduces to a single monotone equation in `y = M*/M_N`:
$$\frac{1}{2} U_V(y)\,\rho_B - \frac{1}{2} M_N\,\bigl[x(-f'(x))\bigr]\,\rho_S(y) + P_{\mathrm{kin}}(k_F, y M_N) = 0,$$
where `x(-f'(x))` equals:
- `1 - y` for **Walecka QHD-I (linear)**,
- `-y \ln y` for **Exponential RMF**,
- `y(1 - y)` for **Zimányi–Moszkowski `ZM1`**,
- `\frac{1 - s}{\alpha}\,s` with `s = \sqrt{1 - 2\alpha(1 - y)}` for **Guichon QMC** (`\alpha = 0.18 R_B M_N / (\hbar c)` at touching radius `R_B = d_{\mathrm{FCC}}/2`).

---

## 4. Certified 85-dps Results (`python-flint` `flint.arb` + `mpmath` Cross-Check)

### 4.1 Model Comparison at Identical Zero-Fit QOU Saturation `(ρ_0^FCC, B_sat^QOU)`

| Model Arm | `M*/M_N` | `U_S` (MeV) | `U_V` (MeV) | `W_SO` (MeV) | `W_SO / M*` | `C_SO` | Chamber? | Magic Hits | FP (`≤ 184`) | Top-7 Closures (`≤ 184`) |
|---|---:|---:|---:|---:|---:|---:|:---:|:---:|:---:|---|
| **Walecka QHD-I (QOU `M_N`, zero-fit)** | **`0.534101`** | `-437.44` | `+359.04` | **`796.48`** | **`1.5883`** | **`0.069375`** | **YES** | **`7/7`** | **`0`** | **`[2, 8, 20, 28, 50, 82, 126]`** |
| Walecka QHD-I (CODATA `M_N`, comparison) | `0.534100` | `-437.44` | `+359.05` | `796.49` | `1.5883` | `0.069375` | YES | `7/7` | `0` | `[2, 8, 20, 28, 50, 82, 126]` |
| Kenyon–Reeb `C_K(q_0)` (cross-check) | — | — | — | — | — | `0.067107` | YES | `7/7` | `0` | `[2, 8, 20, 28, 50, 82, 126]` |
| Non-rel. Thomas (`M* = M_N`, same `W_SO`) | `1.000000` | — | — | `796.48` | `0.8483` | `0.037053` | NO | `6/7` | `1` | `[2, 8, 20, 40, 50, 82, 126]` |
| Soft `Exp` RMF (`M* = M_N e^{-x}`) | `0.800652` | `-187.17` | `+128.00` | `315.17` | `0.4193` | `0.018312` | NO | `3/7` | `4` | `[2, 8, 20, 40, 70, 138, 184]` |
| Soft Guichon QMC (`R_B = d_FCC/2`) | `0.804064` | `-183.97` | `+124.97` | `308.94` | `0.4092` | `0.017874` | NO | `3/7` | `4` | `[2, 8, 20, 40, 70, 138, 184]` |
| Soft `ZM1` (`M* = M_N / (1 + x)`) | `0.848801` | `-141.96` | `+85.09` | `227.05` | `0.2849` | `0.012444` | NO | `3/7` | `4` | `[2, 8, 20, 40, 70, 138, 184]` |

- `flint.arb` ball radius on `M*/M_N`: `< 10^{-98}`; Hugenholtz–Van Hove energy residual: `< 10^{-90}` MeV; cubic law `12000 (M*)^3 C^3 - W_SO^3` residual: `< 10^{-88}` MeV³; independent `mpmath` 105-dps cross-check agrees on `C_SO^RMF` to `< 10^{-84}`.

### 4.2 Exact `7` Magic Shell Gaps Under Zero-Fit Walecka QHD-I (`C_SO^RMF = 0.069375`, `D_Thomas = 0.022316`)

| Magic Closure | Lower Subshell | Upper Subshell | Exact Formula (`E/ħω`) | Certified Gap (`E/ħω`) | Rank Among All 29 Gaps (`≤ 184`) |
|---:|---|---|---|---:|---:|
| **`2`** | `1s_{1/2}` | `1p_{3/2}` | `1 - C` | `0.93062547` | `#1` |
| **`8`** | `1p_{1/2}` | `1d_{5/2}` | `1 - 4C - D` | `0.70018576` | `#2` |
| **`82`** | `1h_{11/2}` | `2f_{7/2}` | `2C + 18D` | `0.54043943` | `#3` |
| **`20`** | `1d_{3/2}` | `1f_{7/2}` | `1 - 6C - 2D` | `0.53912058` | `#4` |
| **`50`** | `1g_{9/2}` | `2d_{5/2}` | `2C + 14D` | `0.45117490` | `#5` |
| **`28`** | `1f_{7/2}` | `2p_{3/2}` | `2C + 10D` | `0.36191037` | `#6` |
| **`126`** | `3p_{1/2}` | `2g_{9/2}` | `1 - 6C - 11D` | **`0.33827539`** | **`#7` (min magic)** |
| *(highest non-magic: `40`)* | `2p_{1/2}` | `1g_{9/2}` | `1 - 6C - 13D` | `0.29364312` | `#8` (`-0.044632` below `126`) |

---

## 5. Stage-T2 Lean 4.24.0 Formalization Summary

`folio/quantum-observable-universe/lean/QOU/Nuclear/RelativisticMeanFieldMagicNumbers.lean` proves `23` pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems (building on `QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow` and `QOU.Nuclear.NilssonMuChamberWindow`):

- **§1 (Dirac–Walecka Algebra):** `dirac_scalar_vector_polarization`, `walecka_hvh_wso_and_central`, `rmf_spinOrbit_scale_cancellation_factor`, `rmf_spinOrbit_cubic_polynomial_law`, `dirac_constructive_wso_dominates_central`, `rmf_spinOrbit_exact_scale_cancellation`, `rmf_spinOrbit_amplifies_over_nonrel`, `rmf_compound_amplification_over_soft`, `soft_rmf_scalar_response_attenuation`.
- **§2 (Degeneracy & Intruder Shifts):** `subshellDegeneracy_two_j_plus_one`, `oscillator_shell_degeneracy_closed_form`, `intruder_shift_magic_closure_formula`.
- **§3 (`7/7` Magic Window & Cubic `W_SO / M*` Bridge):** `seven_of_seven_magic_window_from_D_slice`, `zero_fp_magic_closures_and_gaps_from_rmf_box`, `rmf_cubic_window_implies_seven_of_seven_magic`, `rmf_and_kenyon_rational_witnesses_in_chamber`.
- **§4 (Closed-Form Gaps & Intruder Plunges):** `all_seven_magic_gaps_closed_forms`, `intruder_gap_progression_and_i13_crossings`, `intruder_plunge_order_on_chamber`.
- **§5 (Universal Soft-RMF Obstructions):** `chamber_universal_cleared_bounds`, `weak_spinOrbit_not_in_chamber`, `soft_rmf_wso_mstar_obstruction`, `soft_rmf_loses_28_50_82_126_to_ho_closures`.

---

## 6. Honest Scope & Remaining Open Boundaries

1. **What is now proved with zero free parameters:** Given QOU's own zero-fit saturation point `(ρ_0^FCC, B_sat^QOU)` and `D_Thomas(q_0)`, linear Dirac–Walecka RMF self-consistency uniquely determines `M*/M_N = 0.534101`, `W_SO = 796.48 MeV`, and `C_SO^RMF = 0.069375`, landing strictly inside the Lean-certified `7/7` zero-FP magic chamber (`+3.38%` from `C_K(q_0)`), while falsifying soft RMF (`Exp`, `Guichon QMC`, `ZM1`) and non-relativistic Thomas (`M* = M_N`).
2. **What remains open in `N43` (`selected = "none"`):** Deriving the effective continuum `σ–ω` Lorentz-channel split directly from QOU's microscopic `q`-braid / `D_3` simplicial Hamiltonian (rather than mapping QOU's bulk saturation point into the standard QHD-I mean-field functional), and deriving the light-nucleus `A = 5` (`⁵He`) surface-suppression transition self-consistently in finite-nucleus Dirac–Hartree calculations, remain open research boundaries.
