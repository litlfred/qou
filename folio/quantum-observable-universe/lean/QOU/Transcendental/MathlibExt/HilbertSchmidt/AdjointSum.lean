/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# The Hilbert–Schmidt sum of an operator equals that of its adjoint

For Hilbert bases `b` of `E` and `c` of `F` and a bounded operator `T : E →L[𝕜] F`,

`∑ᵢ ‖T bᵢ‖² = ∑ⱼ ‖T† cⱼ‖²` in `ℝ≥0∞` (`tsum_enorm_sq_apply_eq_adjoint`).

Both sides are the double sum `∑ᵢ ∑ⱼ |⟪cⱼ, T bᵢ⟫|²`, read once by Parseval in `c` and once by
Parseval in `b` after `⟪cⱼ, T bᵢ⟫ = ⟪T† cⱼ, bᵢ⟫`; sums of nonnegative terms in `ℝ≥0∞` may be
exchanged freely. Applied twice it shows that the Hilbert–Schmidt sum does not depend on the basis.

Archimedean step: T3 tsum_enorm_sq_apply_eq_adjoint

No `sorry`, no axiom, no empirical input.
-/

open scoped ENNReal InnerProductSpace

namespace MathlibExt

variable {𝕜 E F ι κ : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace E] [CompleteSpace F]

theorem tsum_enorm_sq_apply_eq_adjoint (b : HilbertBasis ι 𝕜 E) (c : HilbertBasis κ 𝕜 F)
    (T : E →L[𝕜] F) :
    ∑' i, ‖T (b i)‖ₑ ^ 2 = ∑' j, ‖ContinuousLinearMap.adjoint T (c j)‖ₑ ^ 2 := by
  -- Parseval, in `ℝ≥0∞`, for both bases
  have hPF : ∀ (x : F), ‖x‖ₑ ^ 2 = ∑' j, ‖⟪c j, x⟫_𝕜‖ₑ ^ 2 := by
    intro x
    let d := c
    have h := d.hasSum_inner_mul_inner x x
    have h2 : HasSum (fun i => ‖⟪d i, x⟫_𝕜‖ ^ 2) (‖x‖ ^ 2) := by
      have := (RCLike.reCLM (K := 𝕜)).hasSum h
      simp only [RCLike.reCLM_apply, inner_self_eq_norm_sq] at this
      refine this.congr_fun fun i => ?_
      rw [← inner_conj_symm, RCLike.norm_conj, RCLike.mul_conj]
      norm_cast
    have h3 := ENNReal.ofReal_tsum_of_nonneg (fun i => sq_nonneg ‖⟪d i, x⟫_𝕜‖) h2.summable
    rw [h2.tsum_eq] at h3
    simp only [← ofReal_norm, ENNReal.ofReal_pow (norm_nonneg _)] at h3 ⊢
    exact h3
  have hPE : ∀ (x : E), ‖x‖ₑ ^ 2 = ∑' i, ‖⟪b i, x⟫_𝕜‖ₑ ^ 2 := by
    intro x
    let d := b
    have h := d.hasSum_inner_mul_inner x x
    have h2 : HasSum (fun i => ‖⟪d i, x⟫_𝕜‖ ^ 2) (‖x‖ ^ 2) := by
      have := (RCLike.reCLM (K := 𝕜)).hasSum h
      simp only [RCLike.reCLM_apply, inner_self_eq_norm_sq] at this
      refine this.congr_fun fun i => ?_
      rw [← inner_conj_symm, RCLike.norm_conj, RCLike.mul_conj]
      norm_cast
    have h3 := ENNReal.ofReal_tsum_of_nonneg (fun i => sq_nonneg ‖⟪d i, x⟫_𝕜‖) h2.summable
    rw [h2.tsum_eq] at h3
    simp only [← ofReal_norm, ENNReal.ofReal_pow (norm_nonneg _)] at h3 ⊢
    exact h3
  calc ∑' i, ‖T (b i)‖ₑ ^ 2 = ∑' i, ∑' j, ‖⟪c j, T (b i)⟫_𝕜‖ₑ ^ 2 :=
        tsum_congr fun i => hPF _
    _ = ∑' j, ∑' i, ‖⟪c j, T (b i)⟫_𝕜‖ₑ ^ 2 := ENNReal.tsum_comm
    _ = ∑' j, ∑' i, ‖⟪b i, ContinuousLinearMap.adjoint T (c j)⟫_𝕜‖ₑ ^ 2 := by
        refine tsum_congr fun j => tsum_congr fun i => ?_
        rw [← ContinuousLinearMap.adjoint_inner_left, ← ofReal_norm, ← ofReal_norm, norm_inner_symm]
    _ = ∑' j, ‖ContinuousLinearMap.adjoint T (c j)‖ₑ ^ 2 :=
        tsum_congr fun j => (hPE _).symm

end MathlibExt
