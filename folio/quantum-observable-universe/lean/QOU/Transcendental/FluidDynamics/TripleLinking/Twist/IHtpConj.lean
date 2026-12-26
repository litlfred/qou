import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsUIConj

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `conj`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `conj`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Conjugation of a homotopy by a map. -/
lemma IHtp.conj {G G' w : E3 → ℍ[ℝ]} (h : IHtp G G') (hw : UMap w) : IHtp (fun x => w x * G x * star (w x)) fun x => w x * G' x * star (w x) := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  refine ⟨fun q => w q.2 * H q * star (w q.2), ((hw.cont.comp continuous_snd).mul cH).mul (hw.cont.comp continuous_snd).star, fun t x i => ?_,
    fun q => (uH q).conj (hw.unit _), fun x => by simp only [H0], fun x => by simp only [H1]⟩
  have a : H (t, x + Pi.single i 1) = H (t, x) := pH t x i
  simp only [hw.per x i, a]

end QOU.TripleLinking
