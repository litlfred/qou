import QOU.Transcendental.MassTheory.ConvolutionFlowFibre.AltEigenOne

/-!
# ConvolutionFlowFibre: the archimedean step

The algebraic part of this module lives in `QOU.Core.ConvolutionFlowFibre` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `halfTwist_one` (kept with it, because their statements or proofs are analytic or use it: `halfTwist`, `halfTwist_add`, `fullTwist`, `halfTwist_unit`, `alt_eigen_arg`, `altEigen`, `altEigen_one`, `altEigen_eq_scale_halfTwist`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `ConvolutionFlowFibre/`, one
archimedean step each (issue #12834).

Archimedean step: T1 altEigen_eq_scale_halfTwist
-/

namespace QOU.MassTheory.ConvolutionFlowFibre

open Complex Real

/-- **The flow's phase factor is the half twist's**: `altEigen q t = q^{−t} · (halfTwist t 1)`. -/
theorem altEigen_eq_scale_halfTwist (q t : ℝ) :
    altEigen q t = ((q ^ (-t) : ℝ) : ℂ) * halfTwist t 1 := by
  unfold altEigen halfTwist; ring

end QOU.MassTheory.ConvolutionFlowFibre
