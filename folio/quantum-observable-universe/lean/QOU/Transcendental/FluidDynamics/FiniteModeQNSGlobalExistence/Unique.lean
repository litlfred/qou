import QOU.Transcendental.FluidDynamics.FiniteModeQNSGlobalExistence.Field
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesUnique

/-!
# Uniqueness for the finite-mode system
-/

open Set
open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteModeQNS

open QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable {ν : ℝ} {Λ : E →L[ℝ] E} {B : E →L[ℝ] E →L[ℝ] E} [FiniteDimensional ℝ E]

/-- **Uniqueness (finite mode).** Two solutions on `[0, T]` with the same start agree
on `[0, T]`. No hypothesis on `ν`, `Λ`, `B` is needed: the field is `C¹`. -/
theorem finiteMode_unique {x y : ℝ → E} {T : ℝ}
    (hx : ∀ t ∈ Icc 0 T, HasDerivAt x (field ν Λ B (x t)) t)
    (hy : ∀ t ∈ Icc 0 T, HasDerivAt y (field ν Λ B (y t)) t) (h0 : x 0 = y 0) :
    EqOn x y (Icc 0 T) :=
  Solves.unique (contDiff_field ν Λ B) (fun t ht => (hx t ht).hasDerivWithinAt)
    (fun t ht => (hy t ht).hasDerivWithinAt) h0

end QOU.FluidDynamics.FiniteModeQNS
