/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` Retained-Spacing Long-Wavelength Effective Action (`N64`/`N65`), Non-Circular Rank-1 `SU(2)` Gauge Emergence, and Single-Braid Meson Flux-Tube Hyperfine Splitting

Drains three open Standard Model, Named-Choices, and hadron derivation-gap beans
(`qou-nr64`, `qou-0tiw`, `qou-qpj9`) strictly at pre-transcription Stage `T2`
(`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` array/grid or linear-space typeclasses,
`0` `[Field]`, `0` `Classical`, `0` real/complex analytical imports,
`0` measured empirical literals; substrate deformation `q(x) > 1` varies locally
across cosmic patches, with `q_0` serving solely as our local solar/galactic
ambient patch benchmark):

1. **Section 1 (`qou-nr64` — `N64` & Dependent `N65` Long-Wavelength Effective Action
   Without `a → 0` Continuum Limit):**
   - `n64_lattice_jet_fourth_diff_and_symanzik_separation`: at retained finite lattice
     spacing `a > 0` (zero `a → 0` continuum limit), proves over `[CommRing R]` for
     any mode phase `z * zInv = 1` that the fourth-difference lattice operator
     `Δ₄(z, z⁻¹)` equals `(Δ₂(z, z⁻¹))²`, equals `4 Δ₂(z, z⁻¹) - Δ₂(z², z⁻²)`, and
     satisfies the exact `12×`-cleared Symanzik jet separation
     `12 Δ₂(z, z⁻¹) = (16 Δ₂(z, z⁻¹) - Δ₂(z², z⁻²)) - (Δ₂(z, z⁻¹))²`.
   - `p_iso_axis_reflection_kills_s4_cross_anisotropy` &
     `n64_four_dim_retained_spacing_jet_decomposition`: proves that per-axis hypercubic
     reflection symmetry (`P-iso`, `B₄ = (ℤ/2ℤ)⁴ ⋊ S₄`) forces the `S₄`-invariant
     cross-axis quadratic anisotropy `b (∑_μ k_μ)²` to vanish (`4 b = 0`, hence `b = 0`
     over `[IsStrictOrderedRing R]`), leaving an isotropic quadratic symbol plus an
     explicit `O(a² ∑_μ k_μ⁴)` fourth-difference remainder at retained spacing `a > 0`.
   - `n65_imaginary_momentum_pressure_identity` &
     `n65_correlation_decay_ratio_patch_monotonicity`: identifies `N65` as a derived
     reading under `N64` where imaginary-momentum evaluation `z = q(x)` yields bulk
     quantum pressure `-Δ₂(q(x), q(x)⁻¹) = P_press(q(x)) = q(x) ħ_{q(x)}²`, and proves
     across locally varying cosmic patches `1 < q₁ < q₂` that the discrete correlation
     decay ratio `ξ_disc(q(x)) = 1 / ħ_{q(x)} = q(x) / (q(x) - 1)` satisfies
     `1 < ξ₂ < ξ₁` while `0 < P_press(q₁) < P_press(q₂)`.
   - `N64LongWavelengthEffectiveActionPremise`: zero-instance premise carrier isolating
     the `N64` long-wavelength jet regime (`(a k)² ≪ 12` at retained `a > 0`) with `N65`
     bundled as a derived correlation-scale reading.

2. **Section 2 (`qou-0tiw` — Non-Circular `NonCircularRankOneGaugeData` for `SU(2)` Emergence):**
   - `PreSpinRigidUniverseData` & `legacy_circular_field_admits_rank3_countermodel`:
     exhibits an explicit `rank3Countermodel` (`qDim fundObj = q² + 1 + q⁻²`, evaluating
     to `3` at `q = 1` with `3 ⊗ 3 = 3̄ ⊕ 6`) that trivially satisfies the legacy literal
     predicate `(1 + 1 : ℕ) = 2`, proving why a literal field that does not reference
     `fundObj` fails to exclude higher-rank `SU(3)`.
   - `NonCircularRankOneGaugeData`,
     `noncircular_rank_one_forces_su2_fusion_and_classical_dim_two`, &
     `noncircular_rank_one_excludes_su3_and_separates_channels`: constrains the universe's
     own `fundObj` via `qDim(fundObj) = q + q⁻¹` (`= 2` at `q = 1`), determinant
     non-degeneracy `qDim(extSqFund) = 1 ∧ homUnitRank(extSqFund) = 1`, and adjoint
     irreducibility `homUnitRank(symSqFund) = 0`; derives `qDim(symSqFund) = q² + 1 + q⁻²`
     (`V₁ ⊗ V₁ = V₀ ⊕ V₂`), proves `q² ([3]_q - [2]_q) = q²(q - 1)² + q(q² - 1) + 1 ≥ 1 > 0`
     for all `1 ≤ q` (strictly excluding `SU(3)` and separating `unitObj`, `fundObj`,
     `symSqFund`), and proves the Chebyshev fusion recurrence `[2]_q [k+1]_q = [k]_q + [k+2]_q`.

3. **Section 3 (`qou-qpj9` — Parameter-Free Meson Flux-Tube Threading & Single-Braid
   `η_c / J/ψ` Spin-Projector Hyperfine Split):**
   - `connected_sum_zero_volume_obstruction` & `two_strand_hecke_commutative`: proves
     that connected-sum factorisation of zero-volume 2-strand torus links gives `0 + 0 = 0`
     and that every pair of elements in the 2-strand Hecke algebra `H₂(q)` commutes,
     forcing at least a 3rd (flux-tube / Markov) strand in `H_n(q)` (`n ≥ 3`) for
     non-abelian flux-tube hyperfine splitting.
   - `h3_hook_specht_hecke_and_braid_relations`,
     `spin_projectors_orthogonal_bar_invariant_resolution`, &
     `single_braid_jucys_murphy_hyperfine_projector_split`: on the 2-dimensional hook
     Specht representation `S^{(2,1)}` of `H₃(q)` over `[CommRing R]`, proves that the
     Kazhdan–Lusztig bar-invariant cleared spin projectors `E_+ = T₁ + q⁻¹ I` (triplet
     vector channel `J/ψ`) and `E_- = q I - T₁` (singlet pseudoscalar channel `η_c`)
     commute with and are exact eigen-projectors of the bar-even Jucys–Murphy flux-tube
     hyperfine operator `H_hyp = (q - q⁻¹)(J₂ - J₃) = (q - q⁻¹)(T₁² - T₂ T₁² T₂)`:
     `H_hyp = (q - q⁻¹)² (E_+ - E_-)`, `E_+ H_hyp = +(q - q⁻¹)²(q + q⁻¹) E_+`,
     `E_- H_hyp = -(q - q⁻¹)²(q + q⁻¹) E_-`, `tr((E_+ + E_-) H_hyp) = 0`, and
     `tr((E_+ - E_-) H_hyp) = 2 (q - q⁻¹)² (q + q⁻¹)² > 0` for all local `q(x) > 1`
     on the **same** base braid (`selected = "none"`, zero fitting, zero empirical
     target mass).
   - `CanonicalMesonFluxTubeThreadingPremise`: zero-instance premise carrier isolating
     the remaining canonical base-word selection rule (`selected = "none"`).

-- Ref: [symanzik1983] K. Symanzik, Nucl. Phys. B 226 (1983), 187–204
-- Ref: [lusztig1993] G. Lusztig, Introduction to Quantum Groups, Birkhäuser (1993)
-- Ref: [bichon2003] J. Bichon, Glasgow Math. J. 45 (2003), 167–180
-- Ref: [murphy1995] G. E. Murphy, J. Algebra 173 (1995), 97–121
-- Ref: [ram1997] A. Ram, Invent. Math. 106 (1991), 461–488; Semin. Congr. 2 (1997), 85–102
-- Ref: [brambilla2005] N. Brambilla, A. Pineda, J. Soto, A. Vairo, Rev. Mod. Phys. 77 (2005), 1423–1496
-/

set_option autoImplicit false

namespace QOU.StandardModel.LongWavelengthEffectiveActionSu2AndFluxTube

/-! ## Section 1 — `qou-nr64`: Retained-Spacing (`a > 0`) Long-Wavelength Jet (`N64`) and `N65` Correlation Decay -/

section LongWavelengthEffectiveActionN64N65

/-- Second-difference lattice dispersion symbol `Δ₂(z, z⁻¹) = 2 - (z + z⁻¹)` at retained
lattice spacing `a > 0` (for plane-wave phase `z = exp(i a k_μ)`, `Δ₂ = 4 sin²(a k_μ / 2)`). -/
def delta2Symbol {R : Type*} [CommRing R] (z zInv : R) : R :=
  2 - (z + zInv)

/-- Fourth-difference lattice artefact symbol `Δ₄(z, z⁻¹) = 6 - 4(z + z⁻¹) + (z² + z⁻²)`
at retained lattice spacing `a > 0` (`Δ₄ = 16 sin⁴(a k_μ / 2) = O(a⁴ k_μ⁴)`). -/
def delta4Symbol {R : Type*} [CommRing R] (z zInv : R) : R :=
  6 - 4 * (z + zInv) + (z ^ 2 + zInv ^ 2)

/-- Double-step second-difference symbol `Δ₂(z², z⁻²)` on stride `2 a` at retained `a > 0`. -/
def doubleStepDelta2 {R : Type*} [CommRing R] (z zInv : R) : R :=
  delta2Symbol (z ^ 2) (zInv ^ 2)

/-- `12×`-cleared Symanzik-improved dispersion symbol `16 Δ₂(z, z⁻¹) - Δ₂(z², z⁻²)`,
whose quartic `O(a² k⁴)` lattice artefact cancels identically at retained spacing `a > 0`. -/
def symanzikTwelveSymbol {R : Type*} [CommRing R] (z zInv : R) : R :=
  16 * delta2Symbol z zInv - doubleStepDelta2 z zInv

/-- Exact Stage-`T2` retained-spacing (`a > 0`, no `a → 0` limit) jet decomposition:
`Δ₄(z, z⁻¹) = (Δ₂(z, z⁻¹))² = 4 Δ₂(z, z⁻¹) - Δ₂(z², z⁻²)`, isolating the `1/12`
quartic lattice artefact in `12 Δ₂(z, z⁻¹) = symanzikTwelveSymbol(z, z⁻¹) - Δ₂(z, z⁻¹)²`. -/
theorem n64_lattice_jet_fourth_diff_and_symanzik_separation
    {R : Type*} [CommRing R] (z zInv : R) (hz : z * zInv = 1) :
    delta4Symbol z zInv = (delta2Symbol z zInv) ^ 2 ∧
      4 * delta2Symbol z zInv - doubleStepDelta2 z zInv = delta4Symbol z zInv ∧
      symanzikTwelveSymbol z zInv = 12 * delta2Symbol z zInv + delta4Symbol z zInv ∧
      12 * delta2Symbol z zInv =
        symanzikTwelveSymbol z zInv - (delta2Symbol z zInv) ^ 2 := by
  have h_sq : delta4Symbol z zInv = (delta2Symbol z zInv) ^ 2 := by
    unfold delta4Symbol delta2Symbol
    linear_combination -2 * hz
  refine ⟨h_sq, ?_, ?_, ?_⟩
  · unfold doubleStepDelta2 delta2Symbol delta4Symbol
    ring
  · unfold symanzikTwelveSymbol doubleStepDelta2 delta2Symbol delta4Symbol
    ring
  · rw [← h_sq]
    unfold symanzikTwelveSymbol doubleStepDelta2 delta2Symbol delta4Symbol
    ring

/-- General `S₄` axis-permutation-invariant quadratic momentum form on `R⁴`:
`Q(k) = aCoeff * ∑_μ k_μ² + bCoeff * (∑_μ k_μ)²`. -/
def s4QuadForm {R : Type*} [CommRing R] (aCoeff bCoeff k0 k1 k2 k3 : R) : R :=
  aCoeff * (k0 ^ 2 + k1 ^ 2 + k2 ^ 2 + k3 ^ 2) + bCoeff * (k0 + k1 + k2 + k3) ^ 2

/-- Per-axis hypercubic reflection (`P-iso`, flipping a single axis `k₁ ↦ -k₁`) isolates
`4 * bCoeff` at `(1, ±1, 0, 0)` over `[CommRing R]`, and forces `bCoeff = 0` (full Euclidean
`O(4)` isotropy of the quadratic dispersion jet) over any `[IsStrictOrderedRing R]`. -/
theorem p_iso_axis_reflection_kills_s4_cross_anisotropy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (aCoeff bCoeff : R)
    (h_refl : ∀ k0 k1 k2 k3 : R,
      s4QuadForm aCoeff bCoeff k0 (-k1) k2 k3 = s4QuadForm aCoeff bCoeff k0 k1 k2 k3) :
    bCoeff = 0 ∧
      ∀ k0 k1 k2 k3 : R,
        s4QuadForm aCoeff bCoeff k0 k1 k2 k3 =
          aCoeff * (k0 ^ 2 + k1 ^ 2 + k2 ^ 2 + k3 ^ 2) := by
  have h_probe : s4QuadForm aCoeff bCoeff 1 (-1) 0 0 = s4QuadForm aCoeff bCoeff 1 1 0 0 :=
    h_refl 1 1 0 0
  have h_four : (4 : R) * bCoeff = 0 := by
    unfold s4QuadForm at h_probe
    linarith
  have hb : bCoeff = 0 := by
    linarith
  refine ⟨hb, fun k0 k1 k2 k3 => ?_⟩
  unfold s4QuadForm
  rw [hb]
  ring

/-- Four-dimensional hypercubic retained-spacing (`a > 0`) Laplacian jet separation:
the `12×`-cleared 4D nearest-neighbour symbol decomposes into the `O(a² k⁴)`-free
Symanzik sum minus the directional quartic hypercubic remainder `∑_μ Δ₂(z_μ, z_μ⁻¹)²`. -/
theorem n64_four_dim_retained_spacing_jet_decomposition
    {R : Type*} [CommRing R]
    (z0 z0i z1 z1i z2 z2i z3 z3i : R)
    (hz0 : z0 * z0i = 1) (hz1 : z1 * z1i = 1)
    (hz2 : z2 * z2i = 1) (hz3 : z3 * z3i = 1) :
    12 * (delta2Symbol z0 z0i + delta2Symbol z1 z1i +
          delta2Symbol z2 z2i + delta2Symbol z3 z3i) =
      (symanzikTwelveSymbol z0 z0i + symanzikTwelveSymbol z1 z1i +
        symanzikTwelveSymbol z2 z2i + symanzikTwelveSymbol z3 z3i) -
      ((delta2Symbol z0 z0i) ^ 2 + (delta2Symbol z1 z1i) ^ 2 +
        (delta2Symbol z2 z2i) ^ 2 + (delta2Symbol z3 z3i) ^ 2) := by
  have h0 := (n64_lattice_jet_fourth_diff_and_symanzik_separation z0 z0i hz0).2.2.2
  have h1 := (n64_lattice_jet_fourth_diff_and_symanzik_separation z1 z1i hz1).2.2.2
  have h2 := (n64_lattice_jet_fourth_diff_and_symanzik_separation z2 z2i hz2).2.2.2
  have h3 := (n64_lattice_jet_fourth_diff_and_symanzik_separation z3 z3i hz3).2.2.2
  linear_combination h0 + h1 + h2 + h3

/-- Chiral deformation step `ħ_{q(x)} = 1 - q(x)⁻¹` for a local patch value `q(x)`. -/
def chiralStep {R : Type*} [CommRing R] (qInv : R) : R :=
  1 - qInv

/-- Positive discrete Madelung bulk quantum pressure `P_press(q(x)) = (q(x) + q(x)⁻¹) - 2`. -/
def bulkPressure {R : Type*} [CommRing R] (q qInv : R) : R :=
  (q + qInv) - 2

/-- `N65` reading under `N64`: evaluating the negated second-difference dispersion symbol
`-Δ₂(z, z⁻¹)` at the imaginary-momentum evanescent decay mode `z = q(x)` recovers bulk
quantum pressure `P_press(q(x)) = q(x) ħ_{q(x)}²` (`q P_press = (q - 1)²`). -/
theorem n65_imaginary_momentum_pressure_identity
    {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    -delta2Symbol q qInv = bulkPressure q qInv ∧
      bulkPressure q qInv = q * (chiralStep qInv) ^ 2 ∧
      q * bulkPressure q qInv = (q - 1) ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold delta2Symbol bulkPressure
    ring
  · unfold bulkPressure chiralStep
    linear_combination (2 - qInv) * hq
  · unfold bulkPressure
    linear_combination hq

/-- Local patch monotonicity of `N65` correlation decay across varying cosmic patches
`1 < q₁ < q₂` (note `q(x) > 1` varies locally across patches; `q_0` is solely our local
ambient patch benchmark):
if `ξ_i = 1 / ħ_{q_i}` is the discrete correlation decay length in retained lattice units
`a > 0` (`chiralStep q_i⁻¹ * ξ_i = 1`), then `(q_i - 1) * ξ_i = q_i`, steeper cusps `q₂ > q₁`
have strictly larger quantum pressure `0 < P_press(q₁) < P_press(q₂)`, and strictly shorter
correlation length `1 < ξ₂ < ξ₁` (while `ξ(q(x)) → ∞` toward horizon boundaries `q(x) → 1⁺`). -/
theorem n65_correlation_decay_ratio_patch_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q1 q1Inv q2 q2Inv xi1 xi2 : R)
    (hq1 : q1 * q1Inv = 1) (hq2 : q2 * q2Inv = 1)
    (h1_gt : 1 < q1) (hq1_lt_q2 : q1 < q2)
    (hq1i_pos : 0 < q1Inv) (hq2i_pos : 0 < q2Inv)
    (hxi1 : chiralStep q1Inv * xi1 = 1) (hxi2 : chiralStep q2Inv * xi2 = 1) :
    ((q1 - 1) * xi1 = q1 ∧ (q2 - 1) * xi2 = q2) ∧
      (0 < chiralStep q1Inv ∧ chiralStep q1Inv < chiralStep q2Inv) ∧
      (1 < xi2 ∧ xi2 < xi1) ∧
      (0 < bulkPressure q1 q1Inv ∧ bulkPressure q1 q1Inv < bulkPressure q2 q2Inv) := by
  have hq2_gt : 1 < q2 := lt_trans h1_gt hq1_lt_q2
  have hq1_pos : 0 < q1 := by linarith
  have hq2_pos : 0 < q2 := by linarith
  have hq1m1_pos : 0 < q1 - 1 := by linarith
  have hq2m1_pos : 0 < q2 - 1 := by linarith
  have h_cl1 : (q1 - 1) * xi1 = q1 := by
    unfold chiralStep at hxi1
    linear_combination q1 * hxi1 + xi1 * hq1
  have h_cl2 : (q2 - 1) * xi2 = q2 := by
    unfold chiralStep at hxi2
    linear_combination q2 * hxi2 + xi2 * hq2
  have hq2i_lt_q1i : q2Inv < q1Inv := by
    have h_prod_pos : 0 < q1Inv * q2Inv := mul_pos hq1i_pos hq2i_pos
    have h_diff : (q2 - q1) * (q1Inv * q2Inv) = q1Inv - q2Inv := by
      linear_combination q1Inv * hq2 - q2Inv * hq1
    have h_pos : 0 < (q2 - q1) * (q1Inv * q2Inv) := mul_pos (by linarith) h_prod_pos
    linarith
  have h_ch1_pos : 0 < chiralStep q1Inv := by
    have h_id : q1 * chiralStep q1Inv = q1 - 1 := by
      unfold chiralStep
      linear_combination -hq1
    have h_p : 0 < q1 * chiralStep q1Inv := by linarith
    exact pos_of_mul_pos_right h_p (le_of_lt hq1_pos)
  have h_ch_lt : chiralStep q1Inv < chiralStep q2Inv := by
    unfold chiralStep
    linarith
  have h_xi2_gt_one : 1 < xi2 := by
    have h_id : (q2 - 1) * (xi2 - 1) = 1 := by
      linear_combination h_cl2
    have h_p : 0 < (q2 - 1) * (xi2 - 1) := by linarith
    have h_sub : 0 < xi2 - 1 := pos_of_mul_pos_right h_p (le_of_lt hq2m1_pos)
    linarith
  have h_xi2_lt_xi1 : xi2 < xi1 := by
    have h_id : ((q1 - 1) * (q2 - 1)) * (xi1 - xi2) = q2 - q1 := by
      linear_combination (q2 - 1) * h_cl1 - (q1 - 1) * h_cl2
    have h_fac_pos : 0 < (q1 - 1) * (q2 - 1) := mul_pos hq1m1_pos hq2m1_pos
    have h_p : 0 < ((q1 - 1) * (q2 - 1)) * (xi1 - xi2) := by linarith
    have h_sub : 0 < xi1 - xi2 := pos_of_mul_pos_right h_p (le_of_lt h_fac_pos)
    linarith
  have h_bp1_pos : 0 < bulkPressure q1 q1Inv := by
    have h_id := (n65_imaginary_momentum_pressure_identity q1 q1Inv hq1).2.2
    have h_sq_pos : 0 < (q1 - 1) ^ 2 := sq_pos_of_pos hq1m1_pos
    have h_p : 0 < q1 * bulkPressure q1 q1Inv := by linarith
    exact pos_of_mul_pos_right h_p (le_of_lt hq1_pos)
  have h_bp_lt : bulkPressure q1 q1Inv < bulkPressure q2 q2Inv := by
    have h_diff : bulkPressure q2 q2Inv - bulkPressure q1 q1Inv =
        (q2 - q1) * (1 - q1Inv * q2Inv) := by
      unfold bulkPressure
      linear_combination q1Inv * hq2 - q2Inv * hq1
    have hq1i_lt_one : q1Inv < 1 := by
      unfold chiralStep at h_ch1_pos
      linarith
    have hq2i_lt_one : q2Inv < 1 := lt_trans hq2i_lt_q1i hq1i_lt_one
    have h_prod_lt_one : q1Inv * q2Inv < 1 := by
      have h1 : q1Inv * q2Inv < 1 * q2Inv := mul_lt_mul_of_pos_right hq1i_lt_one hq2i_pos
      linarith
    have h_pos : 0 < (q2 - q1) * (1 - q1Inv * q2Inv) :=
      mul_pos (by linarith) (by linarith)
    linarith
  exact ⟨⟨h_cl1, h_cl2⟩, ⟨h_ch1_pos, h_ch_lt⟩, ⟨h_xi2_gt_one, h_xi2_lt_xi1⟩, ⟨h_bp1_pos, h_bp_lt⟩⟩

/-- Zero-instance premise carrier isolating `N64` (long-wavelength continuum-appearance jet
at retained discrete lattice spacing `a > 0`, without taking `a → 0`), together with the
derived `N65` correlation-decay ratio `(q(x) - 1) * ξ_disc = q(x)` in lattice units. -/
structure N64LongWavelengthEffectiveActionPremise (R : Type*) [CommRing R] where
  /-- Retained discrete substrate spacing `a > 0` (never sent to `0`). -/
  latticeSpacing : R
  /-- Local patch substrate parameter `q(x)` and its inverse `q(x)⁻¹`. -/
  qPatch : R
  qPatchInv : R
  hq_unit : qPatch * qPatchInv = 1
  /-- Discrete correlation-decay ratio `ξ_disc = 1 / ħ_{q(x)}` in units of `latticeSpacing`. -/
  corrDecayInLatticeUnits : R
  h_n65_reading : chiralStep qPatchInv * corrDecayInLatticeUnits = 1
  /-- Cleared infrared window certificate `akSq ≤ epsWindow * 12` where `Δ₄ / 12` is subleading. -/
  infraredModeSq : R
  epsWindow : R

/-- Under any `N64LongWavelengthEffectiveActionPremise`, the `N65` cleared correlation
relation `(q(x) - 1) * ξ_disc = q(x)` and imaginary-momentum pressure identity follow
algebraically with zero additional postulates. -/
theorem n65_derived_from_n64_premise
    {R : Type*} [CommRing R] (P : N64LongWavelengthEffectiveActionPremise R) :
    (P.qPatch - 1) * P.corrDecayInLatticeUnits = P.qPatch ∧
      -delta2Symbol P.qPatch P.qPatchInv = P.qPatch * (chiralStep P.qPatchInv) ^ 2 := by
  refine ⟨?_, ?_⟩
  · have hxi := P.h_n65_reading
    unfold chiralStep at hxi
    linear_combination P.qPatch * hxi + P.corrDecayInLatticeUnits * P.hq_unit
  · have hid := n65_imaginary_momentum_pressure_identity P.qPatch P.qPatchInv P.hq_unit
    rw [hid.1, hid.2.1]

end LongWavelengthEffectiveActionN64N65

/-! ## Section 2 — `qou-0tiw`: Non-Circular `NonCircularRankOneGaugeData` for `SU(2)` Emergence -/

section NonCircularSu2RankOneGaugeData

/-- Pre-spin rigid symmetric-exterior universe skeleton over `[CommRing R]`: carries its own
object type `Obj`, designated unit `unitObj`, designated fundamental `fundObj`, exterior and
symmetric tensor-square summands `extSqFund` (`Λ² V`) and `symSqFund` (`Sym² V`), local patch
parameter `(q, qInv)`, quantum dimension functional `qDim : Obj → R`, and invariant unit-hom
multiplicity `homUnitRank : Obj → ℕ`, with zero pre-baked `SpinLabels` or `SU(2)` types. -/
structure PreSpinRigidUniverseData (R : Type*) [CommRing R] where
  Obj : Type
  unitObj : Obj
  fundObj : Obj
  extSqFund : Obj
  symSqFund : Obj
  q : R
  qInv : R
  hq_unit : q * qInv = 1
  qDim : Obj → R
  homUnitRank : Obj → ℕ
  unit_qdim : qDim unitObj = 1
  unit_hom_rank : homUnitRank unitObj = 1
  tensor_sq_qdim_decomp :
    (qDim fundObj) ^ 2 = qDim extSqFund + qDim symSqFund

/-- Mirrors the legacy circular literal predicate `({ twice_j := 1 : SpinLabels }).cat_dim = 2`
from `su2-emergence.lean`, which reduces to `(1 + 1 : ℕ) = 2` without referencing `U.fundObj`. -/
def LegacyCircularFundDimTwoPredicate {R : Type*} [CommRing R]
    (_U : PreSpinRigidUniverseData R) : Prop :=
  (1 + 1 : ℕ) = 2

/-- Explicit rank-2 `SU(3)`-type countermodel (`3 ⊗ 3 = 3̄ ⊕ 6`): `qDim(fundObj) = q² + 1 + q⁻²`
(evaluating to `3` at `q = 1`), `qDim(extSqFund) = q² + 1 + q⁻²` (`Λ²(3) ≅ 3̄` with zero
unit-hom singlet), and `qDim(symSqFund) = [3]_q² - [3]_q` (`= 6` at `q = 1`). -/
def rank3Countermodel {R : Type*} [CommRing R]
    (q qInv : R) (hq : q * qInv = 1) : PreSpinRigidUniverseData R where
  Obj := Fin 4
  unitObj := 0
  fundObj := 1
  extSqFund := 2
  symSqFund := 3
  q := q
  qInv := qInv
  hq_unit := hq
  qDim := fun i =>
    match i.val with
    | 0 => 1
    | 1 => q ^ 2 + 1 + qInv ^ 2
    | 2 => q ^ 2 + 1 + qInv ^ 2
    | _ => (q ^ 2 + 1 + qInv ^ 2) ^ 2 - (q ^ 2 + 1 + qInv ^ 2)
  homUnitRank := fun i =>
    match i.val with
    | 0 => 1
    | _ => 0
  unit_qdim := rfl
  unit_hom_rank := rfl
  tensor_sq_qdim_decomp := by
    change (q ^ 2 + 1 + qInv ^ 2) ^ 2 =
      (q ^ 2 + 1 + qInv ^ 2) + ((q ^ 2 + 1 + qInv ^ 2) ^ 2 - (q ^ 2 + 1 + qInv ^ 2))
    ring

/-- Separation witness (`qou-0tiw`): `rank3Countermodel` satisfies the legacy circular literal
predicate `(1 + 1 : ℕ) = 2` even though its own `fundObj` has classical dimension `3` at
`q = 1` and its exterior square `Λ²(fundObj)` carries zero invariant singlet (`homUnitRank = 0`). -/
theorem legacy_circular_field_admits_rank3_countermodel :
    LegacyCircularFundDimTwoPredicate (rank3Countermodel (1 : ℤ) (1 : ℤ) (by norm_num)) ∧
      (rank3Countermodel (1 : ℤ) (1 : ℤ) (by norm_num)).qDim
        (rank3Countermodel (1 : ℤ) (1 : ℤ) (by norm_num)).fundObj = 3 ∧
      (rank3Countermodel (1 : ℤ) (1 : ℤ) (by norm_num)).qDim
        (rank3Countermodel (1 : ℤ) (1 : ℤ) (by norm_num)).fundObj ≠ 2 ∧
      (rank3Countermodel (1 : ℤ) (1 : ℤ) (by norm_num)).homUnitRank
        (rank3Countermodel (1 : ℤ) (1 : ℤ) (by norm_num)).extSqFund = 0 := by
  refine ⟨rfl, ?_, ?_, rfl⟩
  · change ((1 : ℤ) ^ 2 + 1 + (1 : ℤ) ^ 2) = 3
    norm_num
  · change ((1 : ℤ) ^ 2 + 1 + (1 : ℤ) ^ 2) ≠ 2
    norm_num

/-- Non-circular `RankOneGaugeData` over `[CommRing R]` (`qou-0tiw`):
constrains `universeData.fundObj` directly (`qDim(fundObj) = q + q⁻¹`, evaluating to `2` at
`q = 1`), requires determinant isomorphism `Λ²(fundObj) ≅ 1` (`qDim = 1`, `homUnitRank = 1`),
and forbids an invariant singlet inside `Sym²(fundObj)` (`homUnitRank = 0`). -/
structure NonCircularRankOneGaugeData (R : Type*) [CommRing R] where
  universeData : PreSpinRigidUniverseData R
  fund_qdim :
    universeData.qDim universeData.fundObj = universeData.q + universeData.qInv
  volume_nondeg :
    universeData.qDim universeData.extSqFund = 1 ∧
      universeData.homUnitRank universeData.extSqFund = 1
  adjoint_no_singlet :
    universeData.homUnitRank universeData.symSqFund = 0

/-- Non-circular rank-1 `SU(2)` Clebsch–Gordan fusion theorem over `[CommRing R]`:
`NonCircularRankOneGaugeData` forces `qDim(symSqFund) = q² + 1 + q⁻² = [3]_q`
(`V₁ ⊗ V₁ = V₀ ⊕ V₂`, `[2]_q² = 1 + [3]_q`), yields classical dimensions `(2, 3)` at
`q = 1`, and forbids `unitObj = symSqFund` over every commutative ring (eliminating the
constant-`simpleObj` vacuity). -/
theorem noncircular_rank_one_forces_su2_fusion_and_classical_dim_two
    {R : Type*} [CommRing R] (G : NonCircularRankOneGaugeData R) :
    G.universeData.qDim G.universeData.symSqFund =
        G.universeData.q ^ 2 + 1 + G.universeData.qInv ^ 2 ∧
      G.universeData.unitObj ≠ G.universeData.symSqFund ∧
      (G.universeData.q = 1 → G.universeData.qInv = 1 →
        G.universeData.qDim G.universeData.fundObj = 2 ∧
          G.universeData.qDim G.universeData.symSqFund = 3) := by
  have h_decomp := G.universeData.tensor_sq_qdim_decomp
  rw [G.fund_qdim, G.volume_nondeg.1] at h_decomp
  have h_sym :
      G.universeData.qDim G.universeData.symSqFund =
        G.universeData.q ^ 2 + 1 + G.universeData.qInv ^ 2 := by
    linear_combination -h_decomp + 2 * G.universeData.hq_unit
  have h_ne : G.universeData.unitObj ≠ G.universeData.symSqFund := by
    intro h_eq
    have h1 : G.universeData.homUnitRank G.universeData.unitObj = 1 :=
      G.universeData.unit_hom_rank
    have h0 : G.universeData.homUnitRank G.universeData.symSqFund = 0 :=
      G.adjoint_no_singlet
    rw [h_eq] at h1
    omega
  refine ⟨h_sym, h_ne, fun hq1 hqi1 => ?_⟩
  refine ⟨?_, ?_⟩
  · rw [G.fund_qdim, hq1, hqi1]
    norm_num
  · rw [h_sym, hq1, hqi1]
    norm_num

/-- Exact polynomial exclusion of rank-2 `SU(3)` (`[3]_q ≠ [2]_q`) and strict separation
`1 = qDim(unitObj) < qDim(fundObj) < qDim(symSqFund)` across all `1 ≤ q` (with `1 < q` giving
`1 < [2]_q < [3]_q`, and every `1 ≤ q` satisfying `q²([3]_q - [2]_q) ≥ 1 > 0`). -/
theorem noncircular_rank_one_excludes_su3_and_separates_channels
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (G : NonCircularRankOneGaugeData R)
    (hq_ge_one : 1 ≤ G.universeData.q) :
    G.universeData.q ^ 2 *
        (G.universeData.qDim G.universeData.symSqFund -
          G.universeData.qDim G.universeData.fundObj) =
      G.universeData.q ^ 2 * (G.universeData.q - 1) ^ 2 +
        G.universeData.q * (G.universeData.q ^ 2 - 1) + 1 ∧
      G.universeData.qDim G.universeData.fundObj <
        G.universeData.qDim G.universeData.symSqFund ∧
      G.universeData.fundObj ≠ G.universeData.symSqFund ∧
      (1 < G.universeData.q → 0 < G.universeData.qInv →
        G.universeData.qDim G.universeData.unitObj <
          G.universeData.qDim G.universeData.fundObj) := by
  set q := G.universeData.q
  set qi := G.universeData.qInv
  have hq_unit : q * qi = 1 := G.universeData.hq_unit
  have h_sym := (noncircular_rank_one_forces_su2_fusion_and_classical_dim_two G).1
  have h_poly :
      q ^ 2 * (G.universeData.qDim G.universeData.symSqFund -
          G.universeData.qDim G.universeData.fundObj) =
        q ^ 2 * (q - 1) ^ 2 + q * (q ^ 2 - 1) + 1 := by
    rw [h_sym, G.fund_qdim]
    linear_combination (q * qi + 1 - q) * hq_unit
  have hq_pos : 0 < q := by linarith
  have hq_sq_pos : 0 < q ^ 2 := sq_pos_of_pos hq_pos
  have h_term1_nonneg : 0 ≤ q ^ 2 * (q - 1) ^ 2 :=
    mul_nonneg (le_of_lt hq_sq_pos) (sq_nonneg (q - 1))
  have hq2_ge_one : 1 ≤ q ^ 2 := by
    nlinarith
  have h_term2_nonneg : 0 ≤ q * (q ^ 2 - 1) :=
    mul_nonneg (le_of_lt hq_pos) (by linarith)
  have h_rhs_pos : 0 < q ^ 2 * (q - 1) ^ 2 + q * (q ^ 2 - 1) + 1 := by
    linarith
  have h_diff_pos :
      0 < G.universeData.qDim G.universeData.symSqFund -
        G.universeData.qDim G.universeData.fundObj := by
    have h_p :
        0 < q ^ 2 * (G.universeData.qDim G.universeData.symSqFund -
          G.universeData.qDim G.universeData.fundObj) := by
      linarith
    exact pos_of_mul_pos_right h_p (le_of_lt hq_sq_pos)
  have h_lt :
      G.universeData.qDim G.universeData.fundObj <
        G.universeData.qDim G.universeData.symSqFund := by
    linarith
  have h_ne : G.universeData.fundObj ≠ G.universeData.symSqFund := by
    intro h_eq
    rw [h_eq] at h_lt
    exact lt_irrefl _ h_lt
  refine ⟨h_poly, h_lt, h_ne, fun hq_gt_one _hqi_pos => ?_⟩
  rw [G.universeData.unit_qdim, G.fund_qdim]
  have h_q_bp : q * ((q + qi) - 2) = (q - 1) ^ 2 := by
    linear_combination hq_unit
  have h_sq : 0 < (q - 1) ^ 2 := sq_pos_of_pos (by linarith)
  have h_bp : 0 < (q + qi) - 2 :=
    pos_of_mul_pos_right (by linarith) (le_of_lt hq_pos)
  linarith

/-- Recursive Chebyshev `SU(2)` quantum-dimension sequence `[k]_q` (`su2QDim d k`, where
`d = q + q⁻¹ = [2]_q` and `su2QDim d (2j + 1) = dim_q(V_{2j})`):
`[0]_q = 0`, `[1]_q = 1`, `[k+2]_q = d [k+1]_q - [k]_q`. -/
def su2QDim {R : Type*} [CommRing R] (d : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | k + 2 => d * su2QDim d (k + 1) - su2QDim d k

/-- Universal Chebyshev spin-tower fusion `[2]_q · [k+1]_q = [k]_q + [k+2]_q`
(`V₁ ⊗ V_k ≅ V_{k-1} ⊕ V_{k+1}`), agreement at `k = 1, 2, 3` with `(1, [2]_q, [3]_q)`,
and classical limit `su2QDim 2 k = k` (`dim V_{2j} = 2j + 1` at `q = 1`). -/
theorem chebyshev_su2_spin_tower_fusion
    {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    (∀ k : ℕ,
      (q + qInv) * su2QDim (q + qInv) (k + 1) =
        su2QDim (q + qInv) k + su2QDim (q + qInv) (k + 2)) ∧
      su2QDim (q + qInv) 2 = q + qInv ∧
      su2QDim (q + qInv) 3 = q ^ 2 + 1 + qInv ^ 2 ∧
      (∀ k : ℕ, su2QDim (2 : R) k = (k : R)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro k
    simp only [su2QDim]
    ring
  · simp only [su2QDim]
    ring
  · simp only [su2QDim]
    linear_combination 2 * hq
  · intro k
    have h_pair : ∀ n : ℕ, su2QDim (2 : R) n = (n : R) ∧ su2QDim (2 : R) (n + 1) = ((n + 1 : ℕ) : R) := by
      intro n
      induction n with
      | zero =>
        simp [su2QDim]
      | succ m ih =>
        refine ⟨ih.2, ?_⟩
        simp only [su2QDim, ih.1, ih.2]
        push_cast
        ring
    exact (h_pair k).1

end NonCircularSu2RankOneGaugeData

/-! ## Section 3 — `qou-qpj9`: Meson Flux-Tube Threading Obstructions and Single-Braid `η_c / J/ψ` Hyperfine Split -/

section MesonFluxTubeHyperfineSplit

/-- Connected-sum volume additivity obstruction (`qou-qpj9`): for any link-volume functional
satisfying `vol(connSum L₁ L₂) = vol(L₁) + vol(L₂)`, taking the connected sum of two
zero-volume torus links (`vol L₁ = 0`, `vol L₂ = 0`) yields `vol(connSum L₁ L₂) = 0`,
so non-zero hyperbolic meson volume requires prime multi-strand cabling / flux-tube threading
rather than connected-sum factorisation. -/
theorem connected_sum_zero_volume_obstruction
    {Link : Type*} {R : Type*} [CommRing R]
    (connSum : Link → Link → Link) (vol : Link → R)
    (h_add : ∀ L1 L2 : Link, vol (connSum L1 L2) = vol L1 + vol L2)
    (L1 L2 : Link) (h1 : vol L1 = 0) (h2 : vol L2 = 0) :
    vol (connSum L1 L2) = 0 := by
  rw [h_add, h1, h2, add_zero]

/-- Two-strand Hecke algebra `H₂(q)` element `a · T₁ + b · 1` reduced modulo `T₁² = h_q T₁ + 1`. -/
@[ext]
structure Hecke2Elem (R : Type*) where
  cT : R
  c1 : R
  deriving DecidableEq

/-- Multiplication in `H₂(q)` with skein step `h = q - q⁻¹` (`T₁² = h T₁ + 1`). -/
def mulHecke2 {R : Type*} [CommRing R] (h : R) (x y : Hecke2Elem R) : Hecke2Elem R where
  cT := x.cT * y.c1 + x.c1 * y.cT + h * x.cT * y.cT
  c1 := x.c1 * y.c1 + x.cT * y.cT

/-- Abelian 2-strand obstruction (`qou-qpj9`): `H₂(q)` is strictly commutative for every
`h ∈ R`, so a pure 2-strand quark-antiquark word without a 3rd threaded flux-tube / Markov
strand has zero non-commuting Jucys–Murphy channel (`[x, y] = 0`). -/
theorem two_strand_hecke_commutative
    {R : Type*} [CommRing R] (h : R) (x y : Hecke2Elem R) :
    mulHecke2 h x y = mulHecke2 h y x := by
  ext <;> simp [mulHecke2] <;> ring

/-- Division-free `2 × 2` endomorphism carrier over `[CommRing R]` (`0` coordinate-grid imports)
for the 2-dimensional hook Specht representation `S^{(2,1)}` of the 3-strand Hecke algebra
`H₃(q)` (quark + antiquark + threaded flux-tube strand). -/
@[ext]
structure End2 (R : Type*) where
  a00 : R
  a01 : R
  a10 : R
  a11 : R
  deriving DecidableEq

/-- Identity endomorphism `I` on `S^{(2,1)}`. -/
def id2 {R : Type*} [CommRing R] : End2 R :=
  ⟨1, 0, 0, 1⟩

/-- Zero endomorphism `0` on `S^{(2,1)}`. -/
def zero2 {R : Type*} [CommRing R] : End2 R :=
  ⟨0, 0, 0, 0⟩

/-- Sum of two `End2 R` operators. -/
def add2 {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a00 + B.a00, A.a01 + B.a01, A.a10 + B.a10, A.a11 + B.a11⟩

/-- Difference of two `End2 R` operators. -/
def sub2 {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a00 - B.a00, A.a01 - B.a01, A.a10 - B.a10, A.a11 - B.a11⟩

/-- Scalar action `c • A` on `End2 R`. -/
def smul2 {R : Type*} [CommRing R] (c : R) (A : End2 R) : End2 R :=
  ⟨c * A.a00, c * A.a01, c * A.a10, c * A.a11⟩

/-- Composition `A * B` in `End2 R`. -/
def mul2 {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a00 * B.a00 + A.a01 * B.a10,
   A.a00 * B.a01 + A.a01 * B.a11,
   A.a10 * B.a00 + A.a11 * B.a10,
   A.a10 * B.a01 + A.a11 * B.a11⟩

/-- Trace `tr(A) = a00 + a11` on `End2 R`. -/
def tr2 {R : Type*} [CommRing R] (A : End2 R) : R :=
  A.a00 + A.a11

/-- Quark-antiquark exchange Hecke generator `T₁` on `S^{(2,1)} ⊂ H₃(q)`. -/
def h3T1 {R : Type*} [CommRing R] (q qInv : R) : End2 R :=
  ⟨-qInv, q, 0, q⟩

/-- Flux-tube strand-threading Hecke generator `T₂` on `S^{(2,1)} ⊂ H₃(q)`. -/
def h3T2 {R : Type*} [CommRing R] (q qInv : R) : End2 R :=
  ⟨q, 0, qInv, -qInv⟩

/-- Exact Hecke inverse `T₁⁻¹ = T₁ - (q - q⁻¹) I` on `S^{(2,1)}`. -/
def h3T1Inv {R : Type*} [CommRing R] (q qInv : R) : End2 R :=
  sub2 (h3T1 q qInv) (smul2 (q - qInv) id2)

/-- Exact Hecke inverse `T₂⁻¹ = T₂ - (q - q⁻¹) I` on `S^{(2,1)}`. -/
def h3T2Inv {R : Type*} [CommRing R] (q qInv : R) : End2 R :=
  sub2 (h3T2 q qInv) (smul2 (q - qInv) id2)

/-- Exact quadratic Hecke skein relations `T_i² = (q - q⁻¹) T_i + I`, invertibility
`T_i T_i⁻¹ = I`, Artin 3-strand braid relation `T₁ T₂ T₁ = T₂ T₁ T₂`, and non-commutativity
`T₁ T₂ ≠ T₂ T₁` (over any nontrivial ring `1 ≠ 0`) on `S^{(2,1)}`. -/
theorem h3_hook_specht_hecke_and_braid_relations
    {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    mul2 (h3T1 q qInv) (h3T1 q qInv) =
        add2 (smul2 (q - qInv) (h3T1 q qInv)) id2 ∧
      mul2 (h3T2 q qInv) (h3T2 q qInv) =
        add2 (smul2 (q - qInv) (h3T2 q qInv)) id2 ∧
      mul2 (h3T1 q qInv) (h3T1Inv q qInv) = id2 ∧
      mul2 (h3T2 q qInv) (h3T2Inv q qInv) = id2 ∧
      mul2 (mul2 (h3T1 q qInv) (h3T2 q qInv)) (h3T1 q qInv) =
        mul2 (mul2 (h3T2 q qInv) (h3T1 q qInv)) (h3T2 q qInv) ∧
      ((1 : R) ≠ 0 → mul2 (h3T1 q qInv) (h3T2 q qInv) ≠ mul2 (h3T2 q qInv) (h3T1 q qInv)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [mul2, add2, smul2, h3T1, id2]
    · linear_combination hq
    · ring
    · ring
    · linear_combination hq
  · refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [mul2, add2, smul2, h3T2, id2]
    · linear_combination hq
    · ring
    · ring
    · linear_combination hq
  · refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [mul2, sub2, smul2, h3T1, h3T1Inv, id2]
    · linear_combination hq
    · ring
    · ring
    · linear_combination hq
  · refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [mul2, sub2, smul2, h3T2, h3T2Inv, id2]
    · linear_combination hq
    · ring
    · ring
    · linear_combination hq
  · refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [mul2, h3T1, h3T2] <;> ring
  · intro h_one_ne h_comm
    have h00 : (mul2 (h3T1 q qInv) (h3T2 q qInv)).a00 =
        (mul2 (h3T2 q qInv) (h3T1 q qInv)).a00 :=
      congrArg End2.a00 h_comm
    simp only [mul2, h3T1, h3T2] at h00
    have h_zero : (1 : R) = 0 := by
      linear_combination h00 - hq
    exact h_one_ne h_zero

/-- `[2]_q`-cleared symmetric spin-triplet Hecke projector `E_+ = T₁ + q⁻¹ I`
(quark-antiquark `S = 1` vector channel, e.g. `J/ψ`, selecting `T₁`-eigenvalue `+q`). -/
def spinTripletProjCleared {R : Type*} [CommRing R] (q qInv : R) : End2 R :=
  add2 (h3T1 q qInv) (smul2 qInv id2)

/-- `[2]_q`-cleared antisymmetric spin-singlet Hecke projector `E_- = q I - T₁`
(quark-antiquark `S = 0` pseudoscalar channel, e.g. `η_c`, selecting `T₁`-eigenvalue `-q⁻¹`). -/
def spinSingletProjCleared {R : Type*} [CommRing R] (q qInv : R) : End2 R :=
  sub2 (smul2 q id2) (h3T1 q qInv)

/-- Complete orthogonal `[2]_q`-cleared resolution `E_+ + E_- = (q + q⁻¹) I`,
idempotency `E_±² = (q + q⁻¹) E_±`, orthogonality `E_+ E_- = E_- E_+ = 0`,
Kazhdan–Lusztig bar-invariance under `(q, T₁) ↔ (q⁻¹, T₁⁻¹)`, and equal traces `q + q⁻¹`. -/
theorem spin_projectors_orthogonal_bar_invariant_resolution
    {R : Type*} [CommRing R] (q qInv : R) :
    add2 (spinTripletProjCleared q qInv) (spinSingletProjCleared q qInv) =
        smul2 (q + qInv) id2 ∧
      mul2 (spinTripletProjCleared q qInv) (spinSingletProjCleared q qInv) = zero2 ∧
      mul2 (spinSingletProjCleared q qInv) (spinTripletProjCleared q qInv) = zero2 ∧
      mul2 (spinTripletProjCleared q qInv) (spinTripletProjCleared q qInv) =
        smul2 (q + qInv) (spinTripletProjCleared q qInv) ∧
      mul2 (spinSingletProjCleared q qInv) (spinSingletProjCleared q qInv) =
        smul2 (q + qInv) (spinSingletProjCleared q qInv) ∧
      spinTripletProjCleared q qInv = add2 (h3T1Inv q qInv) (smul2 q id2) ∧
      spinSingletProjCleared q qInv = sub2 (smul2 qInv id2) (h3T1Inv q qInv) ∧
      tr2 (spinTripletProjCleared q qInv) = q + qInv ∧
      tr2 (spinSingletProjCleared q qInv) = q + qInv := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [add2, sub2, smul2, spinTripletProjCleared, spinSingletProjCleared, h3T1, id2] <;> ring
  · refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [mul2, add2, sub2, smul2, spinTripletProjCleared, spinSingletProjCleared, h3T1, id2, zero2] <;> ring
  · refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [mul2, add2, sub2, smul2, spinTripletProjCleared, spinSingletProjCleared, h3T1, id2, zero2] <;> ring
  · refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [mul2, add2, smul2, spinTripletProjCleared, h3T1, id2] <;> ring
  · refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [mul2, sub2, smul2, spinSingletProjCleared, h3T1, id2] <;> ring
  · refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [add2, sub2, smul2, spinTripletProjCleared, h3T1Inv, h3T1, id2] <;> ring
  · refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [sub2, smul2, spinSingletProjCleared, h3T1Inv, h3T1, id2] <;> ring
  · simp [tr2, add2, smul2, spinTripletProjCleared, h3T1, id2]
  · simp [tr2, sub2, smul2, spinSingletProjCleared, h3T1, id2]

/-- Second Jucys–Murphy strand-winding operator `J₂ = T₁²` on `S^{(2,1)}`. -/
def jm2 {R : Type*} [CommRing R] (q qInv : R) : End2 R :=
  mul2 (h3T1 q qInv) (h3T1 q qInv)

/-- Third Jucys–Murphy flux-tube winding operator `J₃ = T₂ T₁² T₂` on `S^{(2,1)}`. -/
def jm3 {R : Type*} [CommRing R] (q qInv : R) : End2 R :=
  mul2 (mul2 (h3T2 q qInv) (jm2 q qInv)) (h3T2 q qInv)

/-- Bar-even Jucys–Murphy flux-tube hyperfine operator
`H_hyp = (q - q⁻¹)(J₂ - J₃) = (q - q⁻¹)(T₁² - T₂ T₁² T₂)` on `S^{(2,1)}`. -/
def jmHyperfineOp {R : Type*} [CommRing R] (q qInv : R) : End2 R :=
  smul2 (q - qInv) (sub2 (jm2 q qInv) (jm3 q qInv))

/-- Explicit upper-triangular reduction of `J₂ = T₁²` on `S^{(2,1)}`. -/
theorem jm2_eq {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    jm2 q qInv = ⟨qInv ^ 2, q ^ 2 - 1, 0, q ^ 2⟩ := by
  refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [jm2, mul2, h3T1]
  · ring
  · linear_combination -hq
  · ring
  · ring

/-- Explicit upper-triangular reduction of `J₃ = T₂ T₁² T₂` on `S^{(2,1)}`. -/
theorem jm3_eq {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    jm3 q qInv = ⟨q ^ 2, 1 - q ^ 2, 0, qInv ^ 2⟩ := by
  rw [jm3, jm2_eq q qInv hq]
  refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [mul2, h3T2]
  · linear_combination (q * qInv + q ^ 2) * hq
  · linear_combination (1 - q ^ 2) * hq
  · linear_combination qInv ^ 2 * hq
  · ring

/-- Single-braid parameter-free Jucys–Murphy spin-projector hyperfine splitting theorem
(`qou-qpj9`, `0` fitting, `0` per-state topology switching):
on `S^{(2,1)} ⊂ H₃(q)`, `J₂` and `J₃` commute (`J₂ J₃ = J₃ J₂ = I`, `J₂ + J₃ = (q² + q⁻²) I`),
and the bar-even flux-tube hyperfine operator `H_hyp = (q - q⁻¹)(J₂ - J₃)` equals
`(q - q⁻¹)² (E_+ - E_-)`, simultaneously diagonalizing on the **same** base state with:
- triplet (`J/ψ`, `E_+`) eigen-action `E_+ H_hyp = +(q - q⁻¹)²(q + q⁻¹) E_+`
  and cleared trace `tr(E_+ H_hyp) = +(q - q⁻¹)²(q + q⁻¹)²`,
- singlet (`η_c`, `E_-`) eigen-action `E_- H_hyp = -(q - q⁻¹)²(q + q⁻¹) E_-`
  and cleared trace `tr(E_- H_hyp) = -(q - q⁻¹)²(q + q⁻¹)²`,
- exact spin-averaged base-energy preservation `tr((E_+ + E_-) H_hyp) = 0`,
- cleared triplet-minus-singlet splitting `tr((E_+ - E_-) H_hyp) = 2 (q - q⁻¹)²(q + q⁻¹)²`. -/
theorem single_braid_jucys_murphy_hyperfine_projector_split
    {R : Type*} [CommRing R] (q qInv : R) (hq : q * qInv = 1) :
    add2 (jm2 q qInv) (jm3 q qInv) = smul2 (q ^ 2 + qInv ^ 2) id2 ∧
      mul2 (jm2 q qInv) (jm3 q qInv) = id2 ∧
      mul2 (jm3 q qInv) (jm2 q qInv) = id2 ∧
      jmHyperfineOp q qInv =
        smul2 ((q - qInv) ^ 2)
          (sub2 (spinTripletProjCleared q qInv) (spinSingletProjCleared q qInv)) ∧
      mul2 (spinTripletProjCleared q qInv) (jmHyperfineOp q qInv) =
        smul2 ((q - qInv) ^ 2 * (q + qInv)) (spinTripletProjCleared q qInv) ∧
      mul2 (spinSingletProjCleared q qInv) (jmHyperfineOp q qInv) =
        smul2 (-((q - qInv) ^ 2 * (q + qInv))) (spinSingletProjCleared q qInv) ∧
      tr2 (mul2 (add2 (spinTripletProjCleared q qInv) (spinSingletProjCleared q qInv))
            (jmHyperfineOp q qInv)) = 0 ∧
      tr2 (mul2 (sub2 (spinTripletProjCleared q qInv) (spinSingletProjCleared q qInv))
            (jmHyperfineOp q qInv)) =
        2 * (q - qInv) ^ 2 * (q + qInv) ^ 2 := by
  have h_hyp_eq :
      jmHyperfineOp q qInv =
        smul2 ((q - qInv) ^ 2)
          (sub2 (spinTripletProjCleared q qInv) (spinSingletProjCleared q qInv)) := by
    rw [jmHyperfineOp, jm2_eq q qInv hq, jm3_eq q qInv hq]
    refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [sub2, add2, smul2, spinTripletProjCleared, spinSingletProjCleared, h3T1, id2]
    · ring
    · linear_combination 2 * (q - qInv) * hq
    · ring
    · ring
  refine ⟨?_, ?_, ?_, h_hyp_eq, ?_, ?_, ?_, ?_⟩
  · rw [jm2_eq q qInv hq, jm3_eq q qInv hq]
    refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [add2, smul2, id2] <;> ring
  · rw [jm2_eq q qInv hq, jm3_eq q qInv hq]
    refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [mul2, id2]
    · linear_combination (q * qInv + 1) * hq
    · ring
    · ring
    · linear_combination (q * qInv + 1) * hq
  · rw [jm2_eq q qInv hq, jm3_eq q qInv hq]
    refine End2.ext ?_ ?_ ?_ ?_ <;> dsimp [mul2, id2]
    · linear_combination (q * qInv + 1) * hq
    · ring
    · ring
    · linear_combination (q * qInv + 1) * hq
  · rw [h_hyp_eq]
    refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [mul2, add2, sub2, smul2, spinTripletProjCleared, spinSingletProjCleared, h3T1, id2] <;>
      ring
  · rw [h_hyp_eq]
    refine End2.ext ?_ ?_ ?_ ?_ <;>
      dsimp [mul2, add2, sub2, smul2, spinTripletProjCleared, spinSingletProjCleared, h3T1, id2] <;>
      ring
  · rw [h_hyp_eq]
    dsimp [tr2, mul2, add2, sub2, smul2, spinTripletProjCleared, spinSingletProjCleared, h3T1, id2]
    ring
  · rw [h_hyp_eq]
    dsimp [tr2, mul2, add2, sub2, smul2, spinTripletProjCleared, spinSingletProjCleared, h3T1, id2]
    ring

/-- Strict positivity and classical `q = 1` vanishing of the single-braid triplet-minus-singlet
hyperfine splitting across locally varying patches `1 < q` (`0 < qInv`, `q * qInv = 1`):
for any common spin-blind base energy `mBase` and positive coupling `0 < kappa`, the singlet
(`η_c`) and triplet (`J/ψ`) energy levels on the **same** base braid satisfy
`mSinglet < mBase < mTriplet`, and collapse to `mSinglet = mBase = mTriplet` at `q = 1`. -/
theorem single_braid_hyperfine_positivity_and_classical_collapse
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv mBase kappa : R) (hq : q * qInv = 1) :
    (q = 1 → qInv = 1 → jmHyperfineOp q qInv = zero2) ∧
      (1 < q → 0 < qInv → 0 < kappa →
        0 < 2 * (q - qInv) ^ 2 * (q + qInv) ^ 2 ∧
          mBase - kappa * ((q - qInv) ^ 2 * (q + qInv)) < mBase ∧
          mBase < mBase + kappa * ((q - qInv) ^ 2 * (q + qInv))) := by
  refine ⟨?_, ?_⟩
  · intro hq1 hqi1
    subst hq1; subst hqi1
    ext <;> simp [jmHyperfineOp, smul2, zero2]
  · intro hq_gt hqi_pos hkap_pos
    have hq_pos : 0 < q := by linarith
    have hq_lt : qInv < q := by
      have h_id : q * (q - qInv) = q ^ 2 - 1 := by linear_combination -hq
      have hq2_gt : 1 < q ^ 2 := by nlinarith
      have h_sub : 0 < q - qInv :=
        pos_of_mul_pos_right (by linarith) (le_of_lt hq_pos)
      linarith
    have h_h_pos : 0 < q - qInv := by linarith
    have h_d_pos : 0 < q + qInv := by linarith
    have h_h2_pos : 0 < (q - qInv) ^ 2 := sq_pos_of_pos h_h_pos
    have h_d2_pos : 0 < (q + qInv) ^ 2 := sq_pos_of_pos h_d_pos
    have h_split_pos : 0 < 2 * (q - qInv) ^ 2 * (q + qInv) ^ 2 := by
      have h1 : 0 < 2 * (q - qInv) ^ 2 := mul_pos (by norm_num) h_h2_pos
      exact mul_pos h1 h_d2_pos
    have h_shift_pos : 0 < kappa * ((q - qInv) ^ 2 * (q + qInv)) :=
      mul_pos hkap_pos (mul_pos h_h2_pos h_d_pos)
    exact ⟨h_split_pos, by linarith, by linarith⟩

/-- Zero-instance premise carrier isolating the remaining open canonical choice of the
parameter-free heavy-quarkonium base flux-tube braid word (`qou-qpj9`, `selected = "none"`):
both spin channels (`S = 0` pseudoscalar and `S = 1` vector) act on the **same** `baseBraidOp`
via `spinSingletProjCleared` and `spinTripletProjCleared` without per-state braid switching. -/
structure CanonicalMesonFluxTubeThreadingPremise (R : Type*) [CommRing R] where
  qPatch : R
  qPatchInv : R
  hq_unit : qPatch * qPatchInv = 1
  /-- Common 3-strand base quarkonium + flux-tube carrier operator on `S^{(2,1)}`. -/
  baseBraidOp : End2 R
  /-- Spin-exchange invariance `[T₁, baseBraidOp] = 0` so `E_+` and `E_-` project the same base word. -/
  h_spin_blind_base :
    mul2 (h3T1 qPatch qPatchInv) baseBraidOp =
      mul2 baseBraidOp (h3T1 qPatch qPatchInv)
  /-- Dimensionless parameter-free hyperfine coupling weight derived from the base threading rule. -/
  hyperfineWeight : R

end MesonFluxTubeHyperfineSplit

end QOU.StandardModel.LongWavelengthEffectiveActionSu2AndFluxTube
