import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpConjHtp
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsConjTwistOfIHtp
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsConjTwistUnique
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsDegreeFlat

/-!
# Conjugation of maps of the 3-torus into the 2-sphere

`Tw D G G' n`: the map `G` is homotopic to `w G' w̄` for a map `w` into the unit quaternions of degree `n`. The relation is additive in `n`, and `n` is
defined modulo `2 gcd` of the degrees of `G'` (`Tw.unique`).

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/
