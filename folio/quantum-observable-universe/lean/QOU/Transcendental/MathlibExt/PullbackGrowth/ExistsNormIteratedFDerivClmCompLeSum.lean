import Mathlib.Analysis.Calculus.ContDiff.Bounds
import QOU.Transcendental.MathlibExt.FormGrowth

/-!
# The derivatives of a pullback are bounded by the derivatives of the form, step 1 of 3: `exists_norm_iteratedFDeriv_clm_comp_le_sum`

The overview is in `QOU.Transcendental.MathlibExt.PullbackGrowth`.

Archimedean step: T3 `SmoothForms.exists_norm_iteratedFDeriv_clm_comp_le_sum`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace ManifoldForms
open scoped Topology ContDiff

variable {E E' V W F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E']
  [NormedSpace ℝ E'] [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
  [NormedSpace ℝ W] [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- The derivatives of `y ↦ P(y) (u (φ y))` are bounded by those of `u`, uniformly in `u`. -/
theorem exists_norm_iteratedFDeriv_clm_comp_le_sum {o : E} {φ : E → E'} (hφ : ContDiffAt ℝ ∞ φ o)
    {P : E → V →L[ℝ] W} (hP : ContDiffAt ℝ ∞ P o) (j : ℕ) : ∃ C, 0 ≤ C ∧ ∀ (u : E' → V) (M : ℝ),
      ContDiffAt ℝ ∞ u (φ o) → (∀ i ≤ j, ‖iteratedFDeriv ℝ i u (φ o)‖ ≤ M) →
        ‖iteratedFDeriv ℝ j (fun y => P y (u (φ y))) o‖ ≤ C * M := by
  let B : ℝ := 1 + ∑ i ∈ Finset.range (j + 1), ‖iteratedFDeriv ℝ i φ o‖
  have hB : 1 ≤ B := le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => norm_nonneg _)
  have hB₀ : 0 < B := zero_lt_one.trans_le hB
  refine ⟨∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * ‖iteratedFDeriv ℝ i P o‖ *
    ((j - i).factorial * B ^ (j - i)), Finset.sum_nonneg fun i _ => mul_nonneg
      (mul_nonneg (Nat.cast_nonneg _) (norm_nonneg _))
      (mul_nonneg (Nat.cast_nonneg _) (pow_nonneg hB₀.le _)), fun u M hu hM => ?_⟩
  obtain ⟨t, ht, hut⟩ := hu.contDiffOn (m := j) (by exact_mod_cast le_top) (by simp)
  obtain ⟨s, hs, hφs⟩ := hφ.contDiffOn (m := j) (by exact_mod_cast le_top) (by simp)
  obtain ⟨r, hr, hPr⟩ := hP.contDiffOn (m := j) (by exact_mod_cast le_top) (by simp)
  obtain ⟨t', ht', ht'o, hot'⟩ := mem_nhds_iff.1 (by simpa using ht : t ∈ 𝓝 (φ o))
  obtain ⟨s', hs', hs'o, hos'⟩ := mem_nhds_iff.1 (Filter.inter_mem (Filter.inter_mem
    (by simpa using hs) (by simpa using hr)) (hφ.continuousAt.preimage_mem_nhds
        (ht'o.mem_nhds hot')))
  have hφ' := hφs.mono fun _ h => (hs' h).1.1
  have hst : MapsTo φ s' t' := fun _ h => (hs' h).2
  have h₁ (k : ℕ) (hk : k ≤ j) : ‖iteratedFDerivWithin ℝ k (u ∘ φ) s' o‖ ≤
      k.factorial * M * B ^ k := by
    refine norm_iteratedFDerivWithin_comp_le (hut.mono ht') hφ' (by exact_mod_cast hk)
      ht'o.uniqueDiffOn hs'o.uniqueDiffOn hst hos' (fun i hi => ?_) fun i hi₁ hi => ?_
    · rw [iteratedFDerivWithin_of_isOpen i ht'o hot']
      exact hM i (hi.trans hk)
    · rw [iteratedFDerivWithin_of_isOpen _ hs'o hos']
      refine le_trans ?_ (le_self_pow₀ hB (Nat.one_le_iff_ne_zero.1 hi₁))
      exact (Finset.single_le_sum (f := fun i => ‖iteratedFDeriv ℝ i φ o‖)
        (fun _ _ => norm_nonneg _) (Finset.mem_range.2 (Nat.lt_succ_of_le (hi.trans hk)))).trans
          (le_add_of_nonneg_left zero_le_one)
  have h₂ := norm_iteratedFDerivWithin_clm_apply (hPr.mono fun _ h => (hs' h).1.2)
    ((hut.mono ht').comp hφ' hst) hs'o.uniqueDiffOn hos' (n := j) le_rfl
  rw [iteratedFDerivWithin_of_isOpen j hs'o hos'] at h₂
  refine h₂.trans ?_
  rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [iteratedFDerivWithin_of_isOpen i hs'o hos', mul_assoc _ _ M]
  refine mul_le_mul_of_nonneg_left ((h₁ _ (Nat.sub_le j i)).trans_eq (by ring)) (by positivity)

end MathlibExt.SmoothForms
