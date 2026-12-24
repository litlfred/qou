import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.LinearEqOnOfHasDerivWithinAt
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# `LinearODE`, step 8 of 11: `exists_isFundSol`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_isFundSol
-/


open Set NNReal

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]


omit [NormOneClass A] in
/-- Global existence on `[0,1]` for continuous coefficients. -/
theorem exists_isFundSol {X : ℝ → A} (hX : ContinuousOn X (Icc 0 1)) : ∃ U, IsFundSol X U := by
  obtain ⟨U, hU0, hU⟩ := clm_exists (continuousOn_mulLeft hX) (1 : A)
  exact ⟨U, hU0, by simpa using hU⟩


end KZHolonomy
