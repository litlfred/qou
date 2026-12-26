import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import QOU.Transcendental.MathlibExt.CutoffExistence
import QOU.Transcendental.MathlibExt.FormGrowth.NormIteratedFDerivSmulLePow
import Mathlib.Analysis.Calculus.ContDiff.Bounds

/-!
# The growth of a cutoff function, step 1 of 7: `exists_norm_iteratedFDeriv_comp_le`

The overview is in `QOU.Transcendental.MathlibExt.CutoffGrowth`.

Archimedean step: T3 `SmoothForms.exists_norm_iteratedFDeriv_comp_le`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

section Composition

variable {X E V W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V] [NormedAddCommGroup W] [NormedSpace ℝ W] {o : E} {H : X → ℝ}

/-- The composition with a map with bounded derivatives keeps the growth of the derivatives by one
factor for each order. -/
theorem exists_norm_iteratedFDeriv_comp_le (hH : ∀ x, 1 ≤ H x) {u : X → E → V} {g : V → W}
    (hu : ∀ x, ContDiffAt ℝ ∞ (u x) o) (hg : ∀ x, ContDiffAt ℝ ∞ g (u x o))
    (hu' : ∀ j, ∃ C, ∀ x, ‖iteratedFDeriv ℝ (j + 1) (u x) o‖ ≤ C * H x ^ (j + 1))
    (hg' : ∀ j, ∃ C, ∀ x, ‖iteratedFDeriv ℝ j g (u x o)‖ ≤ C) (j : ℕ) :
    ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (fun y => g (u x y)) o‖ ≤ C * H x ^ j := by
  choose C hC using hu'
  choose C' hC' using hg'
  let B : ℝ := 1 + ∑ i ∈ Finset.range j, |C i|
  let B' : ℝ := ∑ i ∈ Finset.range (j + 1), |C' i|
  have hB : 1 ≤ B := le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => abs_nonneg _)
  have hB' : 0 ≤ B' := Finset.sum_nonneg fun _ _ => abs_nonneg _
  refine ⟨j.factorial * B' * B ^ j, by positivity, fun x => ?_⟩
  have hx := zero_le_one.trans (hH x)
  obtain ⟨t, ht, hgt⟩ := (hg x).contDiffOn (m := j) (by exact_mod_cast le_top) (by simp)
  obtain ⟨s, hs, hus⟩ := (hu x).contDiffOn (m := j) (by exact_mod_cast le_top) (by simp)
  obtain ⟨t', ht', ht'o, hot'⟩ := mem_nhds_iff.1 (by simpa using ht : t ∈ 𝓝 (u x o))
  obtain ⟨s', hs', hs'o, hos'⟩ := mem_nhds_iff.1 (Filter.inter_mem (by simpa using hs)
    ((hu x).continuousAt.preimage_mem_nhds (ht'o.mem_nhds hot')))
  have h := norm_iteratedFDerivWithin_comp_le (hgt.mono ht') (hus.mono fun _ h => (hs' h).1)
    (n := j) le_rfl ht'o.uniqueDiffOn hs'o.uniqueDiffOn (fun _ h => (hs' h).2) hos'
    (C := B') (D := B * H x) (fun i hi => ?_) fun i hi₁ hi => ?_
  · rw [iteratedFDerivWithin_of_isOpen j hs'o hos', mul_pow, ← mul_assoc] at h
    exact h
  · rw [iteratedFDerivWithin_of_isOpen i ht'o hot']
    exact (hC' i x).trans ((le_abs_self _).trans (Finset.single_le_sum
      (f := fun i => |C' i|) (fun _ _ => abs_nonneg _) (Finset.mem_range.2 (Nat.lt_succ_of_le hi))))
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hi₁
    rw [iteratedFDerivWithin_of_isOpen _ hs'o hos', mul_pow]
    refine (hC i x).trans (mul_le_mul_of_nonneg_right ?_ (pow_nonneg hx _))
    refine ((le_abs_self _).trans ?_).trans (le_self_pow₀ hB i.succ_ne_zero)
    exact (Finset.single_le_sum (f := fun i => |C i|) (fun _ _ => abs_nonneg _)
      (Finset.mem_range.2 hi)).trans (le_add_of_nonneg_left zero_le_one)

end Composition

end MathlibExt.SmoothForms
