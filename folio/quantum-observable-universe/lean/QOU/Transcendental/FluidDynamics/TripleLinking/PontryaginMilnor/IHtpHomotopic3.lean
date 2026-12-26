import QOU.Transcendental.FluidDynamics.TripleLinking.Parity
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.PontryaginModEq

/-!
# Pontryagin's invariant is twice Milnor's invariant: `homotopic3`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginMilnor`.

Archimedean step: T2 `homotopic3`

-- Ref: [dgkmsv2009] Theorem A and Remark 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- A homotopy of maps into the unit imaginary quaternions is a homotopy of maps into the unit sphere of `ℝ³`. -/
lemma IHtp.homotopic3 {g g' : E3 → E3} (h : IHtp (fun x => qI (g x)) fun x => qI (g' x)) : Homotopic3 g g' := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  have e : ∀ q, qI ![(H q).imI, (H q).imJ, (H q).imK] = H q := fun q => by
    have := (uH q).im
    ext <;> simp [qI_apply, quatI]
    exact this.symm
  refine ⟨fun q => ![(H q).imI, (H q).imJ, (H q).imK], ?_, fun x => qI_inj ((e _).trans (H0 x)), fun x => qI_inj ((e _).trans (H1 x)), fun t x i => ?_,
    fun q => ?_⟩
  · refine continuous_pi fun j => ?_
    fin_cases j
    · exact Quaternion.continuous_imI.comp cH
    · exact Quaternion.continuous_imJ.comp cH
    · exact Quaternion.continuous_imK.comp cH
  · have : H (t, x + Pi.single i 1) = H (t, x) := pH t x i
    simp only [this]
  · rw [← norm_qI, e, (uH q).unit]

end QOU.TripleLinking
