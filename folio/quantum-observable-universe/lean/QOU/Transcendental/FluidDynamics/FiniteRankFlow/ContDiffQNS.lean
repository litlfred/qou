import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# The incompressible `q`-Navier–Stokes field at finite rank, and its smoothness
-/

open Set
open scoped ContDiff

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E E' : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E']

/-- The right side `β(D v, v) - ν L v` of the incompressible equation. -/
def qNS (β : E' →L[ℝ] E →L[ℝ] E) (D : E →L[ℝ] E') (L : E →L[ℝ] E) (ν : ℝ) (v : E) : E :=
  β (D v) v - ν • L v

variable (β : E' →L[ℝ] E →L[ℝ] E) (D : E →L[ℝ] E') (L : E →L[ℝ] E) {ν : ℝ}

lemma contDiff_qNS : ContDiff ℝ ∞ (qNS β D L ν) :=
  ((β.contDiff.comp D.contDiff).clm_apply contDiff_id).sub (contDiff_const.smul L.contDiff)

end QOU.FluidDynamics.FiniteRankFlow
