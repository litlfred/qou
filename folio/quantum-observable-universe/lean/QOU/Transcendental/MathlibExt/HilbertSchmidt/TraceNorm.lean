/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.TracePositive

/-!
# The trace norm

`traceNorm b T = ∑ᵢ ⟪bᵢ, |T| bᵢ⟫ ∈ ℝ≥0∞`, with `|T| = √(T† T)` from the continuous functional
calculus, and it does not depend on the Hilbert basis (`traceNorm_eq`), because `|T|` is positive
(`tsum_inner_apply_nonneg_eq`). An operator is trace class when this is finite.

Archimedean step: T3 traceNorm_eq

No `sorry`, no axiom, no empirical input.
-/

open scoped ENNReal InnerProductSpace

namespace MathlibExt

variable {E ι κ : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- The trace norm `tr |T|`, `|T| = √(T† T)`, computed in the Hilbert basis `b`. -/
noncomputable def traceNorm (b : HilbertBasis ι ℂ E) (T : E →L[ℂ] E) : ℝ≥0∞ :=
  ∑' i, ENNReal.ofReal (RCLike.re ⟪b i, CFC.sqrt (ContinuousLinearMap.adjoint T * T) (b i)⟫_ℂ)

theorem traceNorm_eq (b : HilbertBasis ι ℂ E) (c : HilbertBasis κ ℂ E) (T : E →L[ℂ] E) :
    traceNorm b T = traceNorm c T :=
  tsum_inner_apply_nonneg_eq b c _ (CFC.sqrt_nonneg _)

end MathlibExt
