/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.AdjointSum
import QOU.Transcendental.MathlibExt.HilbertSchmidt.InnerSum

/-!
# Cyclicity of the trace for Hilbert–Schmidt factors

For bounded operators `A : F →L[𝕜] E` and `B : E →L[𝕜] F` with finite Hilbert–Schmidt sums, and
Hilbert bases `b` of `E` and `c` of `F`,

`∑ᵢ ⟪bᵢ, A B bᵢ⟫ = ∑ⱼ ⟪cⱼ, B A cⱼ⟫` (`tsum_inner_comp_comm`),

that is `tr(AB) = tr(BA)`, the two traces being taken on different spaces.

Write `⟪bᵢ, A B bᵢ⟫ = ⟪A† bᵢ, B bᵢ⟫`, a Hilbert–Schmidt inner product of the two operators
`A†, B : E → F`. Reading it in the basis `c` (`tsum_inner_apply_eq_adjoint`) gives
`∑ⱼ ⟪B† cⱼ, A cⱼ⟫ = ∑ⱼ ⟪cⱼ, B A cⱼ⟫`.

Archimedean step: T3 tsum_inner_comp_comm

No `sorry`, no axiom, no empirical input.
-/

open scoped ENNReal InnerProductSpace

namespace MathlibExt

variable {𝕜 E F ι κ : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace E] [CompleteSpace F]

theorem tsum_inner_comp_comm (b : HilbertBasis ι 𝕜 E) (c : HilbertBasis κ 𝕜 F)
    (A : F →L[𝕜] E) (B : E →L[𝕜] F)
    (hA : ∑' j, ‖A (c j)‖ₑ ^ 2 ≠ ∞) (hB : ∑' i, ‖B (b i)‖ₑ ^ 2 ≠ ∞) :
    ∑' i, ⟪b i, (A ∘L B) (b i)⟫_𝕜 = ∑' j, ⟪c j, (B ∘L A) (c j)⟫_𝕜 := by
  have hA' : ∑' i, ‖ContinuousLinearMap.adjoint A (b i)‖ₑ ^ 2 ≠ ∞ := by
    rwa [← tsum_enorm_sq_apply_eq_adjoint c b A]
  have h := tsum_inner_apply_eq_adjoint b c (ContinuousLinearMap.adjoint A) B hA' hB
  rw [ContinuousLinearMap.adjoint_adjoint] at h
  calc ∑' i, ⟪b i, (A ∘L B) (b i)⟫_𝕜
        = ∑' i, ⟪ContinuousLinearMap.adjoint A (b i), B (b i)⟫_𝕜 := tsum_congr fun i => by
          rw [ContinuousLinearMap.comp_apply, ContinuousLinearMap.adjoint_inner_left]
    _ = _ := h
    _ = ∑' j, ⟪c j, (B ∘L A) (c j)⟫_𝕜 := tsum_congr fun j => by
          rw [ContinuousLinearMap.comp_apply, ContinuousLinearMap.adjoint_inner_left]

end MathlibExt
