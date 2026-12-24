import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.ConjConjCancel
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpConj
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsUIConj

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `symm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `symm`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma IsConjTwist.symm (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} {n : ℤ} (h : IsConjTwist D G G' n) : IsConjTwist D G' G (-n) := by
  obtain ⟨w, hw, rfl, H⟩ := h
  refine ⟨_, hw.star, hD.star hw, ?_⟩
  have := (H.conj hw.star).symm
  simpa only [conj_conj_cancel (hw.unit _)] using this

end QOU.TripleLinking
