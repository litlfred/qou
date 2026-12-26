import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.ContinuousAtStereo
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.ContinuousUnst
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.DerivStereoNe
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Structure

/-!
# The inverse of the stereographic projection from a point of the 3-sphere

`unst p : ℝ³ → S³ ∖ {p}` is the inverse of `stereo p`. Both maps are smooth, so smooth regular curves correspond to smooth regular curves.

-- Ref: [dgkmsv2009] §2.
-/
