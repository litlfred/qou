import QOU.MassTheory.MTower.ContactSpectralFunctional
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.ContactSpectralFunctionalRealAlgebra

/-!
# Construction B: `Real.log` & `tsum` Slot Spectral Bounds (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/ContactSpectralFunctional.lean`.

The per-level readings `2 ln(1+3z) < 3 ln(1+2z)`, `3 ln(1+4z) < 6 ln(1+2z)` and the
four-body positivity are stated on cuts in `QOU.Core.ContactSpectralLogCuts`
(`*_cutArg`, every real coupling as a located cut; strangler S2, 2026-12-05). This file
keeps the finite sums (named consumer `FaceTermsReal`) and the `tsum` over levels.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ContactSpectralFunctional

theorem sum_triangle_sub_pairwise {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 2 * Real.log (1 + 3 * z i) < 3 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  have tri : ∀ z : ℝ, 0 < z → 2 * Real.log (1 + 3 * z) < 3 * Real.log (1 + 2 * z) := by
    intro z hz
    have e1 := Real.log_pow (1 + 3 * z) 2
    have e2 := Real.log_pow (1 + 2 * z) 3
    push_cast at e1 e2
    rw [← e1, ← e2]
    exact Real.log_lt_log (by positivity) (triangle_poly_sub_pairwise hz)
  rw [Finset.mul_sum]
  exact Finset.sum_lt_sum_of_nonempty hS (fun i hi => tri _ (hz i hi))

theorem sum_tetra_sub_pairwise {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 3 * Real.log (1 + 4 * z i) < 6 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  have tet : ∀ z : ℝ, 0 < z → 3 * Real.log (1 + 4 * z) < 6 * Real.log (1 + 2 * z) := by
    intro z hz
    have e2 := Real.log_pow (1 + 2 * z) 2
    push_cast at e2
    have h : Real.log (1 + 4 * z) < 2 * Real.log (1 + 2 * z) := by
      rw [← e2]
      exact Real.log_lt_log (by positivity) (tetra_poly_sub_pairwise hz)
    linarith
  rw [Finset.mul_sum]
  exact Finset.sum_lt_sum_of_nonempty hS (fun i hi => tet _ (hz i hi))

theorem summable_log_level {q s c k : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (hk : 0 ≤ k) :
    Summable (fun m => Real.log (1 + k * slotZ q s c m)) := by
  have summable_slotEps {q : ℝ} (hq : 1 < q) : Summable (slotEps q) := by
    have hq0 : 0 < q⁻¹ := inv_pos.mpr (by linarith)
    have hq1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have hg : Summable (fun m : ℕ => q⁻¹ * (q⁻¹ ^ 2) ^ m) :=
      (summable_geometric_of_lt_one (by positivity) (by nlinarith)).mul_left _
    convert hg using 1
    funext m
    unfold slotEps
    rw [Ring.inverse_eq_inv', pow_succ, pow_mul]; ring
  refine Summable.of_nonneg_of_le (fun m => ?_) (fun m => ?_)
    ((summable_slotEps hq).mul_left (k * c))
  · have := slotZ_pos_real hq hs hc m
    exact Real.log_nonneg (by nlinarith)
  · have hz := slotZ_pos_real hq hs hc m
    have hle := slotZ_le_real hq hs hc.le m
    have h1 := Real.log_le_sub_one_of_pos (show 0 < 1 + k * slotZ q s c m by positivity)
    nlinarith

/-- **B3, infinite sum.** `Σ'_m 2 ln(1 + 3z_m) < 3 Σ'_m ln(1 + 2z_m)`: `B(K₃) < 3 B(K₂)`. -/
theorem tsum_triangle_sub_pairwise {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) :
    ∑' m, 2 * Real.log (1 + 3 * slotZ q s c m) <
      3 * ∑' m, Real.log (1 + 2 * slotZ q s c m) := by
  have tri : ∀ z : ℝ, 0 < z → 2 * Real.log (1 + 3 * z) < 3 * Real.log (1 + 2 * z) := by
    intro z hz
    have e1 := Real.log_pow (1 + 3 * z) 2
    have e2 := Real.log_pow (1 + 2 * z) 3
    push_cast at e1 e2
    rw [← e1, ← e2]
    exact Real.log_lt_log (by positivity) (triangle_poly_sub_pairwise hz)
  rw [← tsum_mul_left]
  exact Summable.tsum_lt_tsum (i := 0)
    (fun m => (tri _ (slotZ_pos_real hq hs hc m)).le)
    (tri _ (slotZ_pos_real hq hs hc 0))
    ((summable_log_level hq hs hc (by norm_num)).mul_left 2)
    ((summable_log_level hq hs hc (by norm_num)).mul_left 3)

/-- **B3, infinite sum.** `Σ'_m 3 ln(1 + 4z_m) < 6 Σ'_m ln(1 + 2z_m)`: `B(K₄) < 6 B(K₂)`. -/
theorem tsum_tetra_sub_pairwise {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) :
    ∑' m, 3 * Real.log (1 + 4 * slotZ q s c m) <
      6 * ∑' m, Real.log (1 + 2 * slotZ q s c m) := by
  have tet : ∀ z : ℝ, 0 < z → 3 * Real.log (1 + 4 * z) < 6 * Real.log (1 + 2 * z) := by
    intro z hz
    have e2 := Real.log_pow (1 + 2 * z) 2
    push_cast at e2
    have h : Real.log (1 + 4 * z) < 2 * Real.log (1 + 2 * z) := by
      rw [← e2]
      exact Real.log_lt_log (by positivity) (tetra_poly_sub_pairwise hz)
    linarith
  rw [← tsum_mul_left]
  exact Summable.tsum_lt_tsum (i := 0)
    (fun m => (tet _ (slotZ_pos_real hq hs hc m)).le)
    (tet _ (slotZ_pos_real hq hs hc 0))
    ((summable_log_level hq hs hc (by norm_num)).mul_left 3)
    ((summable_log_level hq hs hc (by norm_num)).mul_left 6)

end QOU.MassTheory.MTower.ContactSpectralFunctional
