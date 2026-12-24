import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpConj
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsUIConj

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `conj_htp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `conj_htp`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Conjugation by homotopic maps. -/
lemma IHtp.conj_htp {G w w' : E3 → ℍ[ℝ]} (cG : Continuous G) (pG : IsPer G) (uG : ∀ x, IsUI (G x)) (h : UHtp w w') :
    IHtp (fun x => w x * G x * star (w x)) fun x => w' x * G x * star (w' x) := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  refine ⟨fun q => H q * G q.2 * star (H q), (cH.mul (cG.comp continuous_snd)).mul cH.star, fun t x i => ?_, fun q => (uG _).conj (uH q),
    fun x => by simp only [H0], fun x => by simp only [H1]⟩
  have a : H (t, x + Pi.single i 1) = H (t, x) := pH t x i
  simp only [pG x i, a]

end QOU.TripleLinking
