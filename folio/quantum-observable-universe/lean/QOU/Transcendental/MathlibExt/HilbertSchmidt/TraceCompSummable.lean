/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# The trace series of a product of two Hilbert–Schmidt operators converges absolutely

For bounded operators `A : F →L[𝕜] E`, `B : E →L[𝕜] F` and a Hilbert basis `b` of `E` with
`∑ᵢ ‖A† bᵢ‖²` and `∑ᵢ ‖B bᵢ‖²` finite, the series `∑ᵢ ⟪bᵢ, A B bᵢ⟫` is absolutely summable
(`summable_norm_inner_comp`).

Indeed `⟪bᵢ, A B bᵢ⟫ = ⟪A† bᵢ, B bᵢ⟫`, whose norm is at most `‖A† bᵢ‖ ‖B bᵢ‖ ≤ ‖A† bᵢ‖² + ‖B bᵢ‖²`
by Cauchy–Schwarz, and the right side is summable. So the trace of such a product is a genuine
sum, additive in each factor.

Archimedean step: T3 summable_norm_inner_comp

No `sorry`, no axiom, no empirical input.
-/

open scoped ENNReal NNReal InnerProductSpace

namespace MathlibExt

variable {𝕜 E F ι : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace E] [CompleteSpace F]

theorem summable_norm_inner_comp (b : HilbertBasis ι 𝕜 E) (A : F →L[𝕜] E) (B : E →L[𝕜] F)
    (hA : ∑' i, ‖ContinuousLinearMap.adjoint A (b i)‖ₑ ^ 2 ≠ ∞)
    (hB : ∑' i, ‖B (b i)‖ₑ ^ 2 ≠ ∞) :
    Summable fun i => ‖⟪b i, (A ∘L B) (b i)⟫_𝕜‖ := by
  set g : ι → ℝ≥0 := fun i => ‖ContinuousLinearMap.adjoint A (b i)‖₊ ^ 2 + ‖B (b i)‖₊ ^ 2
  have hg : Summable g := by
    rw [← ENNReal.tsum_coe_ne_top_iff_summable]
    simp only [g, ENNReal.coe_add, ENNReal.coe_pow, ENNReal.tsum_add, enorm_eq_nnnorm] at hA hB ⊢
    exact ENNReal.add_ne_top.mpr ⟨hA, hB⟩
  refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun i => ?_)
    (NNReal.summable_coe.mpr hg)
  rw [ContinuousLinearMap.comp_apply, ← ContinuousLinearMap.adjoint_inner_left]
  simp only [g, NNReal.coe_add, NNReal.coe_pow, coe_nnnorm]
  have := norm_inner_le_norm (𝕜 := 𝕜) (ContinuousLinearMap.adjoint A (b i)) (B (b i))
  nlinarith [sq_nonneg (‖ContinuousLinearMap.adjoint A (b i)‖ - ‖B (b i)‖),
    norm_nonneg (ContinuousLinearMap.adjoint A (b i)), norm_nonneg (B (b i))]

end MathlibExt
