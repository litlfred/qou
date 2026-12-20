import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolExistsInverse
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# `LinearODE`, step 11 of 11: `IsFundSol.isUnit`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsFundSol.isUnit
-/


open Set NNReal

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]


omit [NormOneClass A] in
theorem IsFundSol.isUnit {X U : ℝ → A} (hX : ContinuousOn X (Icc 0 1)) (hU : IsFundSol X U) :
    ∀ t ∈ Icc (0:ℝ) 1, IsUnit (U t) := by
  obtain ⟨L, hL⟩ := hU.exists_inverse hX
  intro t ht
  exact ⟨⟨U t, L t, (hL t ht).2, (hL t ht).1⟩, rfl⟩


end KZHolonomy
