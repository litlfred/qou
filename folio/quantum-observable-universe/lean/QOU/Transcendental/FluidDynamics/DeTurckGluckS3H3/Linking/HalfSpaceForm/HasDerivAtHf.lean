import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HrPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HReflPos

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand: `hasDerivAt_hf`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm`.

Archimedean step: T3 `hasDerivAt_hf`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_hf {x : ℝ → Fin 3 → ℝ} {a : Fin 3 → ℝ} {s : ℝ} (h : HasDerivAt x a s) {y : Fin 3 → ℝ} (b : Fin 3 → ℝ) (hne : x s ≠ y)
    (hx : 0 < x s 2) (hy : 0 < y 2) : HasDerivAt (fun s => hf (x s) y b) (dhf (x s) y a b) s := by
  have c := fun i => hasDerivAt_pi.1 h i
  have p1 := hr_pos hne
  have p2 := hR_pos hx hy
  have k := ((((c 0).sub_const (y 0)).pow 2).add (((c 1).sub_const (y 1)).pow 2))
  have d1 : HasDerivAt (fun s => hr (x s) y)
      (((x s 0 - y 0) * a 0 + (x s 1 - y 1) * a 1 + (x s 2 - y 2) * a 2) / hr (x s) y) s := by
    refine ((k.add (((c 2).sub_const (y 2)).pow 2)).sqrt (sqrt_pos.1 p1).ne').congr_deriv ?_
    change _ / (2 * hr (x s) y) = _
    field_simp
    ring
  have d2 : HasDerivAt (fun s => hR (x s) y)
      (((x s 0 - y 0) * a 0 + (x s 1 - y 1) * a 1 + (x s 2 + y 2) * a 2) / hR (x s) y) s := by
    refine ((k.add (((c 2).add_const (y 2)).pow 2)).sqrt (sqrt_pos.1 p2).ne').congr_deriv ?_
    change _ / (2 * hR (x s) y) = _
    field_simp
    ring
  have d3 := (d2.add ((c 2).const_mul 2)).div ((d1.mul d2).mul ((d2.add (c 2)).add_const (y 2)))
    (mul_pos (mul_pos p1 p2) (add_pos (add_pos p2 hx) hy)).ne'
  refine (d3.mul ((((c 0).const_sub (y 0)).mul_const (b 1)).sub (((c 1).const_sub (y 1)).mul_const (b 0)))).congr_deriv ?_
  simp only [dhf, Pi.add_apply, Pi.mul_apply, Pi.div_apply, Pi.sub_apply]
  ring

end QOU.FluidDynamics.H3
