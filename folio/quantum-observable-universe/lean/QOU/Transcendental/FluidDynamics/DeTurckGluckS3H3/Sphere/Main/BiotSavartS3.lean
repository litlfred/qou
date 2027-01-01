import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.BSGrad
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CDiffBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CDiffPot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CurlSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.DivBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.DivSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.EqZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.GradPotZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Maxwell

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `biotSavartS3`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `biotSavartS3`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace DeTurckGluck

/-- **DeTurck–Gluck, Theorem 2, on `S³`.** -/
theorem biotSavartS3 : BiotSavartS3 := by
  refine ⟨fun n V hn hV => ?_, fun A hadd h1 hdiv hgrad hcurl V hV => ?_⟩
  · have h := hV.mono hn
    refine ⟨hV.BS, ?_, S3.div_BS h, fun ⟨f, hf, e⟩ => S3.BS_grad h hf e, h.pot le_rfl, S3.maxwell h, fun hd y => ?_, S3.sum_leftBS h⟩
    · obtain ⟨C, hC⟩ := (HasCompactSupport.of_compactSpace (S3.BS V)).exists_bound_of_continuous h.BS.continuous
      exact MemLp.of_bound h.BS.continuous.aestronglyMeasurable C (Eventually.of_forall hC)
    · rw [S3.maxwell h, S3.grad_pot_zero hd, sub_zero]
  · have h : S3.CDiff 1 V := hV.mono le_top
    have cB : S3.CDiff ⊤ (S3.curl (S3.BS V)) := hV.BS.curl le_rfl
    have cp : S3.CDiff ⊤ (S3.pot V) := hV.pot le_top
    have e : V = S3.curl (S3.BS V) + S3.grad (S3.pot V) := funext fun y => by
      rw [Pi.add_apply, S3.maxwell h, sub_add_cancel]
    have e2 : A V = A (S3.curl (S3.BS V)) := by
      conv_lhs => rw [e]
      rw [hadd _ _ cB (cp.grad le_rfl), hgrad _ cp, add_zero]
    have hd : ∀ x, S3.div (S3.curl (S3.BS V)) x = 0 := S3.div_curl (hV.BS.mono le_top)
    have hA := h1 _ hV
    refine funext fun y => sub_eq_zero.1 (S3.eq_zero (V := fun y => A V y - S3.BS V y) (hA.sub h.BS) (fun x => ?_) (fun x => ?_) y)
    · rw [S3.div_sub hA h.BS, hdiv V hV, S3.div_BS h, sub_zero]
    · rw [S3.curl_sub hA h.BS, e2, hcurl _ cB hd, sub_self]

end DeTurckGluck

end QOU.FluidDynamics
