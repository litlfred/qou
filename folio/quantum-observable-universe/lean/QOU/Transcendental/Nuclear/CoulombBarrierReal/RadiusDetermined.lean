import QOU.Transcendental.Nuclear.CoulombBarrierReal.BarrierStrictAntiOn

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 radius_determined
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- **The barrier is a one-to-one function of the radius.** Two radii with the same turning point
and the same barrier are equal; so data that fix only `b` leave the radius open. -/
theorem radius_determined {b R R' : ℝ} (hR : R ∈ Icc 0 b) (hR' : R' ∈ Icc 0 b)
    (h : barrier b R = barrier b R') : R = R' :=
  barrier_strictAntiOn.injOn hR hR' h

end QOU.Transcendental.Nuclear.CoulombBarrierReal
