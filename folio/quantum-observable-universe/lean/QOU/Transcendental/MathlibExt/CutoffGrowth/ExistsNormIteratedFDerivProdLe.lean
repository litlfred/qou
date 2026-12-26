import QOU.Transcendental.MathlibExt.CutoffGrowth.ExistsNormIteratedFDerivSumLe

/-!
# The growth of a cutoff function, step 5 of 7: `exists_norm_iteratedFDeriv_prod_le`

The overview is in `QOU.Transcendental.MathlibExt.CutoffGrowth`.

Archimedean step: T3 `SmoothForms.exists_norm_iteratedFDeriv_prod_le`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

section Composition

variable {X E V W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V] [NormedAddCommGroup W] [NormedSpace ℝ W] {o : E} {H : X → ℝ}

/-- The growth of a finite product of real functions. -/
theorem exists_norm_iteratedFDeriv_prod_le (hH : ∀ x, 1 ≤ H x) {ι : Type*} (T : Finset ι)
    {χ : ι → X → E → ℝ} (hχ : ∀ i ∈ T, ∀ x, ContDiffAt ℝ ∞ (χ i x) o)
    (hχ' : ∀ i ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (χ i x) o‖ ≤ C * H x ^ j) (j : ℕ) :
    ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (fun y => ∏ i ∈ T, χ i x y) o‖ ≤ C * H x ^ j := by
  induction T using Finset.cons_induction generalizing j with
  | empty =>
    simp only [Finset.prod_empty]
    refine ⟨1, zero_le_one, fun x => ?_⟩
    rcases j with - | j
    · simp
    · rw [iteratedFDeriv_const_of_ne j.succ_ne_zero, Pi.zero_apply, norm_zero, one_mul]
      exact pow_nonneg (zero_le_one.trans (hH x)) _
  | cons i T hi ih =>
    simp only [Finset.prod_cons]
    rw [Finset.forall_mem_cons] at hχ hχ'
    exact exists_norm_iteratedFDeriv_smul_le hH hχ.1
      (fun x => contDiffAt_prod fun k hk => hχ.2 k hk x) hχ'.1 (ih hχ.2 hχ'.2) j

end Composition

end MathlibExt.SmoothForms
