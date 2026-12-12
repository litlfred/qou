import QOU.Core.PLSampleTimes
import QOU.Core.PLParamGeneric

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# QOU.Core.PLSampleGeneric — sampling a polygon at an ordered set of times, over an ordered ring

The generic (ordered commutative ring with `ℚ`-algebra structure and floor; no field) form of the
combinatorial lemmas of `QOU.Transcendental.BraidKnotOctonion.PLSampleGeom`: the sampled
polygon, the hypotheses `IsSampleG`, and the three lemmas `param_snext`, `piece`, `edge_param`.
Norm-based lemmas stay over `ℝ`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open QOU.Core.PLParamGeneric

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
  {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- The polygon through `Q.paramG` at the sampled times `σ`. -/
def sampledG [FloorRing 𝕜] [Algebra ℚ 𝕜] (Q : Polygon 𝕜 E) {m : ℕ} (hm : 2 ≤ m)
    (σ : Fin (m + 1) → 𝕜) : Polygon 𝕜 E where
  n := m
  two_le := hm
  v k := paramG Q (σ k)

/-- The sampling hypotheses, over an ordered ring. -/
structure IsSampleG [FloorRing 𝕜] [Algebra ℚ 𝕜] (Q : Polygon 𝕜 E) {m : ℕ}
    (σ : Fin (m + 1) → 𝕜) (γ Γ : 𝕜) : Prop extends SampleTimes σ where
  vert : ∀ i, ∃ k, σ k = vtime Q i
  gap_ge : ∀ k, γ ≤ snext σ k - σ k
  gap_le : ∀ k, snext σ k - σ k ≤ Γ

namespace IsSampleG

variable [FloorRing 𝕜] [Algebra ℚ 𝕜] {Q : Polygon 𝕜 E} {m : ℕ} {σ : Fin (m + 1) → 𝕜}
  {γ Γ : 𝕜}

lemma param_snext (k : Fin (m + 1)) :
    paramG Q (snext σ k) = paramG Q (σ (finRotate (m + 1) k)) := by
  by_cases hk : k = Fin.last m
  · simp only [snext, hk, if_true]; exact paramG_add_one Q _
  · rw [snext_of_ne hk]

/-- **Each sampled edge lies on one edge of `Q`.** -/
lemma piece (hS : IsSampleG Q σ γ Γ) (k : Fin (m + 1)) :
    ∃ (i : Fin (Q.n + 1)) (a b : 𝕜), 0 ≤ a ∧ a ≤ b ∧ b ≤ 1 ∧
      σ k = ((i : 𝕜) + a) * invN Q ∧ snext σ k = ((i : 𝕜) + b) * invN Q := by
  obtain ⟨i, a, ha0, ha1, hk⟩ := exists_piece Q (hS.mem k).1 (hS.mem k).2
  have hN := natPos Q
  have hv := invN_pos Q
  refine ⟨i, a, ((Q.n : 𝕜) + 1) * snext σ k - i, ha0, ?_, ?_, hk, ?_⟩
  · have := hS.lt_snext k
    have h2 : ((Q.n : 𝕜) + 1) * σ k < ((Q.n : 𝕜) + 1) * snext σ k :=
      mul_lt_mul_of_pos_left this hN
    rw [hk, N_mul_div] at h2
    linarith
  · suffices h : snext σ k ≤ ((i : 𝕜) + 1) * invN Q by
      have h2 := mul_le_mul_of_nonneg_left h hN.le
      rw [N_mul_div] at h2
      linarith
    by_cases hi : (i : ℕ) + 1 < Q.n + 1
    · obtain ⟨k', hk'⟩ := hS.vert ⟨i + 1, hi⟩
      have hvt : vtime Q ⟨i + 1, hi⟩ = ((i : 𝕜) + 1) * invN Q := by simp [vtime]
      rw [hvt] at hk'
      have hlt : σ k < σ k' := by
        rw [hk, hk']; exact mul_lt_mul_of_pos_right (by linarith) hv
      have hkk : k < k' := hS.mono.lt_iff_lt.mp hlt
      have hkl : k ≠ Fin.last m := fun h => by
        rw [h] at hkk; exact absurd hkk (not_lt.mpr (Fin.le_last _))
      rw [snext_of_ne hkl, ← hk']
      apply hS.mono.monotone
      rw [Fin.le_iff_val_le_val, coe_finRotate_of_ne_last hkl]
      rw [Fin.lt_iff_val_lt_val] at hkk
      omega
    · have : (i : 𝕜) + 1 = Q.n + 1 := by
        have := i.isLt; norm_cast; omega
      rw [this, mul_invN]; exact hS.snext_le_one k
  · rw [add_sub_cancel]
    linear_combination (-(snext σ k)) * mul_invN Q

/-- **Points of a sampled edge are `Q.paramG` of the matching times.** -/
lemma edge_param (hS : IsSampleG Q σ γ Γ) (hm : 2 ≤ m) (k : Fin (m + 1)) {r : 𝕜}
    (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    (sampledG Q hm σ).v k + r • ((sampledG Q hm σ).v ((sampledG Q hm σ).next k) -
      (sampledG Q hm σ).v k) = paramG Q (σ k + r * (snext σ k - σ k)) := by
  obtain ⟨i, a, b, ha0, hab, hb1, hk, hk'⟩ := hS.piece k
  have hvk : (sampledG Q hm σ).v k = Q.v i + a • (Q.v (Q.next i) - Q.v i) := by
    show paramG Q (σ k) = _; rw [hk]; exact paramG_local Q i ha0 (hab.trans hb1)
  have hvk' : (sampledG Q hm σ).v ((sampledG Q hm σ).next k) =
      Q.v i + b • (Q.v (Q.next i) - Q.v i) := by
    show paramG Q (σ (finRotate (m + 1) k)) = _
    rw [← param_snext k, hk']; exact paramG_local Q i (ha0.trans hab) hb1
  have ht : σ k + r * (snext σ k - σ k) = ((i : 𝕜) + (a + r * (b - a))) * invN Q := by
    rw [hk, hk']; ring
  rw [hvk, hvk', ht, paramG_local Q i (by nlinarith [mul_nonneg hr0 (sub_nonneg.mpr hab)])
    (by nlinarith [mul_le_mul_of_nonneg_right hr1 (sub_nonneg.mpr hab)])]
  module

end IsSampleG

end QOU.MathlibExt.PL
