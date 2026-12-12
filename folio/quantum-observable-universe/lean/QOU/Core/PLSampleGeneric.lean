import QOU.Core.PLSampleTimes
import QOU.Core.PLParamGeneric

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# QOU.Core.PLSampleGeneric — the sampling hypotheses, over an ordered ring (scalar side)

`IsSampleN n σ γ Γ`: the times `σ` are sample times, contain every vertex time `vtime n i`, with
gaps between `γ` and `Γ`; and `IsSampleN.piece`: each sampled edge lies on one piece. These
mention only the number `n` of vertices, no polygon and no vector space (`T2`); the
vector-valued consequences (`edge_param`) are in `QOU.Core.PLPolygonParam`. No `sorry`, no axiom,
no empirical input.
-/

namespace QOU.MathlibExt.PL

open QOU.Core.PLParamGeneric

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
  [FloorRing 𝕜] [Algebra ℚ 𝕜]

/-- The sampling hypotheses, over an ordered ring. -/
structure IsSampleN (n : ℕ) {m : ℕ} (σ : Fin (m + 1) → 𝕜) (γ Γ : 𝕜) : Prop
    extends SampleTimes σ where
  vert : ∀ i : Fin (n + 1), ∃ k, σ k = vtime n i
  gap_ge : ∀ k, γ ≤ snext σ k - σ k
  gap_le : ∀ k, snext σ k - σ k ≤ Γ

namespace IsSampleN

variable {n m : ℕ} {σ : Fin (m + 1) → 𝕜} {γ Γ : 𝕜}

/-- **Each sampled edge lies on one piece.** -/
lemma piece (hS : IsSampleN n σ γ Γ) (k : Fin (m + 1)) :
    ∃ (i : Fin (n + 1)) (a b : 𝕜), 0 ≤ a ∧ a ≤ b ∧ b ≤ 1 ∧
      σ k = ((i : 𝕜) + a) * invN n ∧ snext σ k = ((i : 𝕜) + b) * invN n := by
  obtain ⟨i, a, ha0, ha1, hk⟩ := exists_piece n (hS.mem k).1 (hS.mem k).2
  have hN := natPos (𝕜 := 𝕜) n
  have hv := invN_pos (𝕜 := 𝕜) n
  refine ⟨i, a, ((n : 𝕜) + 1) * snext σ k - i, ha0, ?_, ?_, hk, ?_⟩
  · have := hS.lt_snext k
    have h2 : ((n : 𝕜) + 1) * σ k < ((n : 𝕜) + 1) * snext σ k :=
      mul_lt_mul_of_pos_left this hN
    rw [hk, N_mul_div] at h2
    linarith
  · suffices h : snext σ k ≤ ((i : 𝕜) + 1) * invN n by
      have h2 := mul_le_mul_of_nonneg_left h hN.le
      rw [N_mul_div] at h2
      linarith
    by_cases hi : (i : ℕ) + 1 < n + 1
    · obtain ⟨k', hk'⟩ := hS.vert ⟨i + 1, hi⟩
      have hvt : vtime n ⟨i + 1, hi⟩ = ((i : 𝕜) + 1) * invN n := by simp [vtime]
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
    · have : (i : 𝕜) + 1 = n + 1 := by
        have := i.isLt; norm_cast; omega
      rw [this, mul_invN]; exact hS.snext_le_one k
  · rw [add_sub_cancel]
    linear_combination (-(snext σ k)) * mul_invN (𝕜 := 𝕜) n

end IsSampleN

end QOU.MathlibExt.PL
