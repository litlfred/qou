import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpConj
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpTrans
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsUIConj

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `trans`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `trans`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma IsConjTwist.trans (hD : IsDegree D) {G G' G'' : E3 → ℍ[ℝ]} {n m : ℤ} (h : IsConjTwist D G G' n) (h' : IsConjTwist D G' G'' m) : IsConjTwist D G G'' (n + m) := by
  obtain ⟨w, hw, rfl, H⟩ := h
  obtain ⟨w', hw', rfl, H'⟩ := h'
  refine ⟨_, hw.mul hw', hD.mul hw hw', ?_⟩
  have := H.trans (H'.conj hw)
  have e : (fun x => w x * (w' x * G'' x * star (w' x)) * star (w x)) = fun x => w x * w' x * G'' x * star (w x * w' x) := funext fun x => by
    rw [star_mul]; noncomm_ring
  rwa [e] at this

end QOU.TripleLinking
