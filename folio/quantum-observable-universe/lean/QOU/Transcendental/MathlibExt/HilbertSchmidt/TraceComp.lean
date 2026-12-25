/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.AdjointSum
import QOU.Transcendental.MathlibExt.HilbertSchmidt.InnerSum

/-!
# The trace of a product of two Hilbert–Schmidt operators does not depend on the basis

Let `A B : E →L[𝕜] E` be Hilbert–Schmidt, that is `∑ᵢ ‖A† bᵢ‖²` and `∑ᵢ ‖B bᵢ‖²` are finite for a
Hilbert basis `b`. Then for every other Hilbert basis `b'`

`∑ᵢ ⟪bᵢ, A B bᵢ⟫ = ∑ⱼ ⟪b'ⱼ, A B b'ⱼ⟫` (`tsum_inner_comp_eq`).

Write `⟪bᵢ, A B bᵢ⟫ = ⟪A† bᵢ, B bᵢ⟫`. Reading this Hilbert–Schmidt inner product in a second basis
(`tsum_inner_apply_eq_adjoint`) swaps the pair to `⟪B† ·, A ·⟫`; doing it once more, now into `b'`,
swaps it back, giving `∑ⱼ ⟪A† b'ⱼ, B b'ⱼ⟫`. The finiteness hypotheses move between an operator and
its adjoint by `tsum_enorm_sq_apply_eq_adjoint`. This is the trace of a trace-class operator,
written as a product of two Hilbert–Schmidt factors.

Archimedean step: T3 tsum_inner_comp_eq

No `sorry`, no axiom, no empirical input.
-/

open scoped ENNReal InnerProductSpace

namespace MathlibExt

variable {𝕜 E ι κ : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [CompleteSpace E]

theorem tsum_inner_comp_eq (b : HilbertBasis ι 𝕜 E) (b' : HilbertBasis κ 𝕜 E) (A B : E →L[𝕜] E)
    (hA : ∑' i, ‖ContinuousLinearMap.adjoint A (b i)‖ₑ ^ 2 ≠ ∞)
    (hB : ∑' i, ‖B (b i)‖ₑ ^ 2 ≠ ∞) :
    ∑' i, ⟪b i, (A ∘L B) (b i)⟫_𝕜 = ∑' j, ⟪b' j, (A ∘L B) (b' j)⟫_𝕜 := by
  have hA' : ∑' i, ‖A (b i)‖ₑ ^ 2 ≠ ∞ := by
    rwa [tsum_enorm_sq_apply_eq_adjoint b b A]
  have hB' : ∑' i, ‖ContinuousLinearMap.adjoint B (b i)‖ₑ ^ 2 ≠ ∞ := by
    rwa [← tsum_enorm_sq_apply_eq_adjoint b b B]
  have e : ∀ j, ⟪b j, (A ∘L B) (b j)⟫_𝕜 = ⟪ContinuousLinearMap.adjoint A (b j), B (b j)⟫_𝕜 :=
    fun j => by rw [ContinuousLinearMap.comp_apply, ContinuousLinearMap.adjoint_inner_left]
  have e' : ∀ j, ⟪b' j, (A ∘L B) (b' j)⟫_𝕜 =
      ⟪ContinuousLinearMap.adjoint A (b' j), B (b' j)⟫_𝕜 :=
    fun j => by rw [ContinuousLinearMap.comp_apply, ContinuousLinearMap.adjoint_inner_left]
  have h1 := tsum_inner_apply_eq_adjoint b b (ContinuousLinearMap.adjoint A) B hA hB
  have h2 := tsum_inner_apply_eq_adjoint b b' (ContinuousLinearMap.adjoint B) A hB' hA'
  simp only [ContinuousLinearMap.adjoint_adjoint] at h1 h2
  rw [tsum_congr e, h1, h2]
  exact (tsum_congr e').symm

end MathlibExt
