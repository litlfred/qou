import QOU.Transcendental.MathlibExt.KhesinClosed.CurveRegularity.ClosedCurveReg

/-!
# Curves with a bounded derivative off a countable set, and their straightening: `Reg.closedCurve`

One step towards `exists_straight`; see `CurveRegularity.lean`.

Archimedean step: T1 Reg.closedCurve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {a : ℝ} {η η' : ℝ → E3}

lemma Reg.closedCurve (h : Reg a η) (ha : 0 ≤ a) (hc : η a = η 0) : ClosedCurve a η :=
  ⟨ha, h.1, hc, h.2⟩

end MathlibExt.KhesinClosed
