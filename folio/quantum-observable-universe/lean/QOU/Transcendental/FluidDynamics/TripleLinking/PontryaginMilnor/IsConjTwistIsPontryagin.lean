import QOU.Transcendental.FluidDynamics.TripleLinking.Parity
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.PontryaginModEq
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginMilnor.IHtpHomotopic3

/-!
# Pontryagin's invariant is twice Milnor's invariant: `isPontryagin`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginMilnor`.

Archimedean step: T2 `isPontryagin`

-- Ref: [dgkmsv2009] Theorem A and Remark 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- **From a comparison map to Pontryagin's invariant.** -/
theorem IsConjTwist.isPontryagin (hD : IsDegree D) {g g' : E3 → E3} {p : Fin 3 → ℤ} (h : SphMap (fun x => qI (g' x)) p) {n : ℤ}
    (t : IsConjTwist D (fun x => qI (g x)) (fun x => qI (g' x)) n) : IsPontryagin g g' (-n) := by
  obtain ⟨w, uw, dw, hw⟩ := t
  obtain ⟨W, cW, uW, hW⟩ := uw.exists_smooth
  let u : E3 → S3 := fun x => ptS (W x) (uW.unit x)
  have cu : ContDiff ℝ 1 fun x => (u x).v := coL.contDiff.comp cW
  refine ⟨u, cu, fun x i => by simp only [u, uW.per x i], ?_, IHtp.homotopic3 ?_⟩
  · rw [deg3_eq cu]
    show sphDeg W = _
    rw [← hD.smooth uW cW, ← hD.htp hW, dw]; push_cast; ring
  · have : (fun x => qI (-rotL (u x) (g' x))) = fun x => W x * qI (g' x) * star (W x) := funext fun x => qI_rotL _ _
    rw [this]
    exact hw.trans (.conj_htp h.smooth.continuous h.per h.isUI hW)

end QOU.TripleLinking
