import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.HasDerivAtKJ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.HasDerivAtKP
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.KPRel

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance: `kP'_rel`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel`.

Archimedean step: T2 `kP'_rel`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.Core

namespace QOU.FluidDynamics.S3

/-- **The second relation.** -/
lemma kP'_rel {c : ℝ} (h0 : -1 ≤ c) (h1 : c < 1) : kP' c * (1 - c ^ 2) = 3 * c * kP c + kJ c := by
  have hd : ∀ x < 1, HasDerivAt (fun c => kP c * (1 - c ^ 2) - (c * kJ c + 1))
      (kP' x * (1 - x ^ 2) + kP x * (-(2 * x)) - (kJ x + x * kP x)) x := fun x hx => by
    refine (((hasDerivAt_kP hx).mul (((hasDerivAt_id x).pow 2).const_sub 1)).sub
      (((hasDerivAt_id x).mul (hasDerivAt_kJ hx)).add_const 1)).congr_deriv ?_
    simp
  have h2 : HasDerivWithinAt (fun c => kP c * (1 - c ^ 2) - (c * kJ c + 1)) 0 (Ico (-1) 1) c :=
    (hasDerivWithinAt_const c _ (0 : ℝ)).congr (fun x hx => sub_eq_zero.2 (kP_rel hx.1 hx.2)) (sub_eq_zero.2 (kP_rel h0 h1))
  have := (uniqueDiffOn_Ico (-1 : ℝ) 1 c ⟨h0, h1⟩).eq_deriv _ (hd c h1).hasDerivWithinAt h2
  linarith

end QOU.FluidDynamics.S3
