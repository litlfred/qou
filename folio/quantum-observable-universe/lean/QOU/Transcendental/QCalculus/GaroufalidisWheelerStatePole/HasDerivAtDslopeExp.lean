import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.Defs

/-!
# `GaroufalidisWheelerStatePole`, step 2 of 5: `hasDerivAt_dslope_exp`

One archimedean step per module; the overview is in `GaroufalidisWheelerStatePole.lean`.

Archimedean step: T2 hasDerivAt_dslope_exp
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- `(e^u − 1)/u` near `u = 0`. -/
theorem hasDerivAt_dslope_exp : HasDerivAt (dslope exp 0) (1 / 2) 0 := by
  have ds : Differentiable ℂ (dslope exp 0) := fun x =>
    ((differentiableOn_dslope (univ_mem' fun _ => trivial)).2
      differentiable_exp.differentiableOn).differentiableAt univ_mem
  have h1 : ∀ u : ℂ, u * dslope exp 0 u = exp u - 1 := fun u => by
    have := sub_smul_dslope exp (0 : ℂ) u
    simpa using this
  have h2 : ∀ u : ℂ, dslope exp 0 u + u * deriv (dslope exp 0) u = exp u := by
    intro u
    have d1 := ((hasDerivAt_id u).mul (ds u).hasDerivAt).congr_of_eventuallyEq
      (Eventually.of_forall fun u => (h1 u).symm)
    have := d1.unique ((hasDerivAt_exp u).sub_const 1)
    simpa using this
  have dd : DifferentiableAt ℂ (deriv (dslope exp 0)) 0 :=
    (ds.analyticAt 0).deriv.differentiableAt
  have d2 := ((ds 0).hasDerivAt.add ((hasDerivAt_id (0 : ℂ)).mul dd.hasDerivAt)).congr_of_eventuallyEq
    (Eventually.of_forall fun u => (h2 u).symm)
  have h3 := d2.unique (hasDerivAt_exp 0)
  simp only [id_eq, one_mul, zero_mul, add_zero, exp_zero] at h3
  refine (ds 0).hasDerivAt.congr_deriv ?_
  linear_combination h3 / 2

end QOU.QCalculus.GaroufalidisWheelerFigureEight
