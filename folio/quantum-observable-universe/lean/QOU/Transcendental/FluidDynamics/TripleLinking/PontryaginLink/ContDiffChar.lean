import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.ConfFNe
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.ContDiffAtNrm
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.ContDiffConfF
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.ProjContDiff

/-!
# Pontryagin's invariant of three-component links: `contDiff_char`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `contDiff_char`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

namespace Link3
variable (L : Link3)

lemma contDiff_char : ContDiff ℝ 1 L.char := by
  have c := contDiff_confF (proj_contDiff 0 L.hX) (proj_contDiff 1 L.hY) (proj_contDiff 2 L.hZ)
  refine contDiff_iff_contDiffAt.2 fun x => ?_
  exact (((contDiffAt_nrm (L.confF_ne x)).comp x c.contDiffAt).inv (by exact nrm_ne (L.confF_ne x))).smul c.contDiffAt

end Link3

end QOU.TripleLinking
