import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ContinuousOnMulRight
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# `LinearODE`, step 7 of 11: `linear_eqOn_of_hasDerivWithinAt`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 linear_eqOn_of_hasDerivWithinAt
-/


open Set NNReal

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]


omit [CompleteSpace A] [NormOneClass A] in
/-- Uniqueness for the linear equation `W' = X W` (any initial value). -/
theorem linear_eqOn_of_hasDerivWithinAt {X : ℝ → A} (hX : ContinuousOn X (Icc 0 1))
    {W W' : ℝ → A}
    (hW : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt W (X t * W t) (Icc 0 1) t)
    (hW' : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt W' (X t * W' t) (Icc 0 1) t)
    (h0 : W 0 = W' 0) : EqOn W W' (Icc 0 1) :=
  clm_eqOn_of_hasDerivWithinAt (B := fun t => ContinuousLinearMap.mul ℝ A (X t))
    (continuousOn_mulLeft hX) (by simpa using hW) (by simpa using hW') h0


end KZHolonomy
