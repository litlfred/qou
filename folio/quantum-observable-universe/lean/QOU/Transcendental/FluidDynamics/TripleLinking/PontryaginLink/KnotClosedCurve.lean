import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass

/-!
# Pontryagin's invariant of three-component links: `closedCurve`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `closedCurve`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma Knot.closedCurve {X : ℝ → S3} (h : Knot X) : S3.ClosedCurve 1 X := by
  obtain ⟨B, hB⟩ := isCompact_Icc.exists_bound_of_continuousOn (s := Icc (0 : ℝ) 1) (h.smooth.continuous_deriv le_rfl).continuousOn
  exact ⟨zero_le_one, h.smooth.continuous.continuousOn, by simpa using h.periodic 0, ∅, countable_empty, B, fun t ht =>
    ⟨h.smooth.differentiable one_ne_zero t, hB t (Ioo_subset_Icc_self ht.1)⟩⟩

end QOU.TripleLinking
