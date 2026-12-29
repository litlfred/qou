import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.CircleCovering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# The variation of the angle along a curve in the circle: `exp_surj`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 exp_surj
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- The angle along `f` changes by `w` from `s` to `t`. -/
def IsVar (f : ℝ → Circle) (s t w : ℝ) : Prop :=
  ∃ θ : ℝ → ℝ, ContinuousOn θ (Icc s t) ∧ (∀ u ∈ Icc s t, f u = Circle.exp (θ u)) ∧ θ t - θ s = w

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

lemma exp_surj (z : Circle) : ∃ θ : ℝ, Circle.exp θ = z := ⟨_, Circle.exp_arg z⟩

end MathlibExt.KhesinClosed
