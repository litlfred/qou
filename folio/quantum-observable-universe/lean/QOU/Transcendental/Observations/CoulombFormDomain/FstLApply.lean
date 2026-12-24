import QOU.Transcendental.Observations.CoulombFormDomain.EqZeroOfInner

/-!
# CoulombFormDomain: `fstL_apply`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 fstL_apply
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- Pairs in `L²(0, ∞)²`. -/
abbrev Pair : Type := WithLp 2 (L2 × L2)

/-- The first component. -/
noncomputable def fstL : Pair →L[ℂ] L2 :=
  (ContinuousLinearMap.fst ℂ L2 L2).comp
    (WithLp.prodContinuousLinearEquiv 2 ℂ L2 L2).toContinuousLinearMap

/-- The second component. -/
noncomputable def sndL : Pair →L[ℂ] L2 :=
  (ContinuousLinearMap.snd ℂ L2 L2).comp
    (WithLp.prodContinuousLinearEquiv 2 ℂ L2 L2).toContinuousLinearMap

theorem fstL_apply (w : Pair) : fstL w = w.fst := rfl

end QOU.Transcendental.Observations.CoulombFormDomain
