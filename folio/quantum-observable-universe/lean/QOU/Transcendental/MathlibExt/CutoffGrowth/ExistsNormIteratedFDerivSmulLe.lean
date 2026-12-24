import QOU.Transcendental.MathlibExt.CutoffGrowth.ExistsNormIteratedFDerivCompLeOfIsCompact

/-!
# The growth of a cutoff function, step 3 of 7: `exists_norm_iteratedFDeriv_smul_le`

The overview is in `QOU.Transcendental.MathlibExt.CutoffGrowth`.

Archimedean step: T3 `SmoothForms.exists_norm_iteratedFDeriv_smul_le`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

section Composition

variable {X E V W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V] [NormedAddCommGroup W] [NormedSpace ℝ W] {o : E} {H : X → ℝ}

/-- The growth of a product with a real function. -/
theorem exists_norm_iteratedFDeriv_smul_le (hH : ∀ x, 1 ≤ H x) {χ : X → E → ℝ} {u : X → E → V}
    (hχ : ∀ x, ContDiffAt ℝ ∞ (χ x) o) (hu : ∀ x, ContDiffAt ℝ ∞ (u x) o)
    (hχ' : ∀ j, ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (χ x) o‖ ≤ C * H x ^ j)
    (hu' : ∀ j, ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (u x) o‖ ≤ C * H x ^ j) (j : ℕ) :
    ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (fun y => χ x y • u x y) o‖ ≤ C * H x ^ j := by
  choose C hC₀ hC using hχ'
  choose C' hC'₀ hC' using hu'
  have hB : 0 ≤ ∑ i ∈ Finset.range (j + 1), C i := Finset.sum_nonneg fun i _ => hC₀ i
  have hB' : 0 ≤ ∑ i ∈ Finset.range (j + 1), C' i := Finset.sum_nonneg fun i _ => hC'₀ i
  refine ⟨2 ^ j * (∑ i ∈ Finset.range (j + 1), C i) * ∑ i ∈ Finset.range (j + 1), C' i,
    by positivity, fun x => ?_⟩
  have hx := zero_le_one.trans (hH x)
  have h := norm_iteratedFDeriv_smul_le_pow (hχ x) (hu x) (e := 0) (j := j) hB hx
    (fun i hi => (hC i x).trans (mul_le_mul_of_nonneg_right (Finset.single_le_sum
      (fun i _ => hC₀ i) (Finset.mem_range.2 (Nat.lt_succ_of_le hi))) (pow_nonneg hx _)))
    (B := ∑ i ∈ Finset.range (j + 1), C' i)
    (fun i hi => by
      rw [zero_add]
      exact (hC' i x).trans (mul_le_mul_of_nonneg_right (Finset.single_le_sum
        (fun i _ => hC'₀ i) (Finset.mem_range.2 (Nat.lt_succ_of_le hi))) (pow_nonneg hx _)))
  rwa [zero_add] at h

end Composition

end MathlibExt.SmoothForms
