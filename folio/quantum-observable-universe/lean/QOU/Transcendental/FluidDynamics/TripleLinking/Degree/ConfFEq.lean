import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.DotFSelf
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.OneSubDotFPos
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.StereoEqImL

/-!
# The degrees of the characteristic map of a three-component link: `confF_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `confF_eq`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The map `F` in stereographic coordinates from the point `p`. -/
lemma confF_eq {p y z : S3} (hy : y ≠ p) (hz : z ≠ p) : confF p y z =
    ((1 - dotF (WithLp.ofLp p.v) (WithLp.ofLp y.v)) * (1 - dotF (WithLp.ofLp p.v) (WithLp.ofLp z.v))) •
      rotL p (bendMap (1, stereo p y, stereo p z)) := by
  rw [confF, charF_eq (dotF_self p), ← stereo_eq_imL p y (one_sub_dotF_pos hy).ne', ← stereo_eq_imL p z (one_sub_dotF_pos hz).ne',
    ← map_smul]
  change rot _ _ = rot _ _
  congr 1
  simp only [bendMap, one_smul, map_smul, LinearMap.smul_apply]
  module

end QOU.TripleLinking
