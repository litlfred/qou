import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.IsPerExistsCube

/-!
# The degree of maps into the 3-sphere is additive: `bounded`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `bounded`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

variable {F : Type*} [NormedAddCommGroup F]

lemma IsPer.bounded {f : E3 → F} (h : IsPer f) (hc : Continuous f) : ∃ C, 0 ≤ C ∧ ∀ x, ‖f x‖ ≤ C := by
  obtain ⟨C, hC⟩ := isCompact_Icc.exists_bound_of_continuousOn (s := Icc (0 : E3) 1) hc.continuousOn
  refine ⟨max C 0, le_max_right _ _, fun x => ?_⟩
  obtain ⟨y, hy, c, rfl, hp⟩ := IsPer.exists_cube (A := F) x
  rw [hp h]; exact (hC y hy).trans (le_max_left _ _)

end QOU.TripleLinking
