import QOU.Transcendental.MathlibExt.GaussLinking.CurvePotential
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.BumpFunction.Basic
import Mathlib.Analysis.Calculus.ContDiff.Basic

/-!
# Curves with a bounded derivative off a countable set, and their straightening: `ClosedCurve.reg`

One step towards `exists_straight`; see `CurveRegularity.lean`.

Archimedean step: T1 ClosedCurve.reg
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- Continuous on `[0, a]`, and differentiable off a countable set with bounded derivative. -/
def Reg (a : ℝ) (η : ℝ → E3) : Prop :=
  ContinuousOn η (Icc 0 a) ∧ ∃ C : Set ℝ, C.Countable ∧ ∃ B : ℝ, ∀ t ∈ Ioo 0 a \ C,
    DifferentiableAt ℝ η t ∧ ‖deriv η t‖ ≤ B

variable {a : ℝ} {η η' : ℝ → E3}

lemma ClosedCurve.reg (h : ClosedCurve a η) : Reg a η := ⟨h.cont, h.ex⟩

end MathlibExt.KhesinClosed
