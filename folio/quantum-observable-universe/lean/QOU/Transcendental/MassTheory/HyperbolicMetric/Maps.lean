import QOU.Transcendental.MassTheory.HyperbolicMetric.DHCommLe
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# `HyperbolicMetric`, step 10 of 35: `dH_comm`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_comm
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **`dH` is symmetric** — `dH x y = dH y x`.  DERIVED (bean `qou-322e`, symmetry
leg), not adopted. -/
theorem dH_comm (x y : E) : dH x y = dH y x :=
  le_antisymm (dH_comm_le x y) (dH_comm_le y x)

/-! ### The isometry engine

A map `φ : E → E` whose Fréchet derivative `Dφ(p)` scales every tangent vector by
`lam(p)` and whose height scales by the SAME `lam(p)` preserves the line element
`‖v‖/z` **pointwise**.  We bundle these four facts as `IsDHIsometry φ` and derive
from them, once and reusably: image-admissibility, length preservation, pointwise
speed preservation, and finally `dH`-invariance.  Both boundary isometries below
(reflection, inversion) and the totally-geodesic classification consume this one
interface. -/



end QOU.Archimedean.HyperbolicMetric
