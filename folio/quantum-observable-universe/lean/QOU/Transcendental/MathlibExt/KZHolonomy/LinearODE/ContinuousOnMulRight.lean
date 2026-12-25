import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ContinuousOnMulLeft
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# `LinearODE`, step 6 of 11: `continuousOn_mulRight`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuousOn_mulRight
-/


open Set NNReal

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]


omit [CompleteSpace A] [NormOneClass A] in
lemma continuousOn_mulRight {X : ℝ → A} (hX : ContinuousOn X (Icc 0 1)) :
    ContinuousOn (fun t => (ContinuousLinearMap.mul ℝ A).flip (X t)) (Icc 0 1) :=
  (ContinuousLinearMap.mul ℝ A).flip.continuous.comp_continuousOn hX


end KZHolonomy
