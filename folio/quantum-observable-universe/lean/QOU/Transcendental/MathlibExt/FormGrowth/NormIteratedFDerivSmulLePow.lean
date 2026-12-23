import QOU.Transcendental.MathlibExt.FormGrowth.IteratedFDerivSumApplyOfContDiffAt

/-!
# Forms whose derivatives grow at most like a power of a weight, step 3 of 11: `norm_iteratedFDeriv_smul_le_pow`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.norm_iteratedFDeriv_smul_le_pow`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

/-- The product of a function and a map, with derivatives that grow by one factor for each
order. -/
theorem norm_iteratedFDeriv_smul_le_pow {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup V] [NormedSpace ℝ V] {χ : E → ℝ} {f : E → V} {o : E}
    (hχ : ContDiffAt ℝ ∞ χ o) (hf : ContDiffAt ℝ ∞ f o) {A B H : ℝ} {j e : ℕ} (hA : 0 ≤ A)
    (hH : 0 ≤ H) (h1 : ∀ i ≤ j, ‖iteratedFDeriv ℝ i χ o‖ ≤ A * H ^ i)
    (h2 : ∀ i ≤ j, ‖iteratedFDeriv ℝ i f o‖ ≤ B * H ^ (e + i)) :
    ‖iteratedFDeriv ℝ j (fun y => χ y • f y) o‖ ≤ 2 ^ j * A * B * H ^ (e + j) := by
  obtain ⟨s, hs, hχs⟩ := hχ.contDiffOn (m := j) (by exact_mod_cast le_top) (by simp)
  obtain ⟨t, ht, hft⟩ := hf.contDiffOn (m := j) (by exact_mod_cast le_top) (by simp)
  obtain ⟨W, hW, hWo, hoW⟩ := mem_nhds_iff.1 (Filter.inter_mem hs ht)
  have h := norm_iteratedFDerivWithin_smul_le (hχs.mono fun _ h => (hW h).1)
    (hft.mono fun _ h => (hW h).2) hWo.uniqueDiffOn hoW (n := j) le_rfl
  rw [iteratedFDerivWithin_of_isOpen j hWo hoW] at h
  refine h.trans ?_
  calc _ ≤ ∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * (A * B * H ^ (e + j)) := by
        refine Finset.sum_le_sum fun i hi => ?_
        have hij : i ≤ j := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
        rw [mul_assoc, iteratedFDerivWithin_of_isOpen i hWo hoW,
          iteratedFDerivWithin_of_isOpen (j - i) hWo hoW]
        refine mul_le_mul_of_nonneg_left ((mul_le_mul (h1 i hij) (h2 _ (Nat.sub_le j i))
          (norm_nonneg _) (by positivity)).trans_eq ?_) (Nat.cast_nonneg _)
        rw [show e + j = i + (e + (j - i)) by omega, pow_add]
        ring
    _ = _ := by
        rw [← Finset.sum_mul, ← Nat.cast_sum, Nat.sum_range_choose]
        push_cast
        ring

end MathlibExt.SmoothForms
