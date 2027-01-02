import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.FderivMetE

/-!
# The invariant tensors of the twistor space

At each point `u` of the chart, the tangent space `ℂ³` is the sum of the vertical line, which
`veC u` spans, and the horizontal space, on which the form `thL u` is zero. For parameters `T`,
`metE T` is the metric with the weights `x` and `y` on the two subspaces, and `cpxE T` is the
endomorphism with the factors `p` and `q`.

`met_move`, `cpx_move`: the action of `Sp(2)` preserves the two tensors. `met_zero`, `cpx_zero`,
`fderiv_metE`, `fderiv_cpxE`: their values and their first derivatives at the base point.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.fderiv_cpxE`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC toC_zero contDiff_toC contDiff_star
  contDiff_csmul line_toC toCL_apply ofCL_apply sqL sqL_apply contDiff_sqL re_factor cast_normSq
  inv_of_mul toC_inj toC_neg sq_unit re_self line_star line_normSq line_cast line_re line_fderiv
  base_line)

variable (T : Par)

variable (g : Sp2) {u : E6}

variable (X : E6)

/-- **The first derivative of the endomorphism** at the base point. -/
theorem fderiv_cpxE (v : E6) : toC (fderiv ℝ (cpxE T) 0 X v) =
    ![(T.p - T.q) * (toC X 1 * toC v 2 - toC X 2 * toC v 1),
      -((T.p - T.q) * toC v 0 * star (toC X 2)), (T.p - T.q) * toC v 0 * star (toC X 1)] := by
  have h1 := line_fderiv X (contDiff_cpxE T)
  have h2 : HasDerivAt (fun t : ℝ => cpxE T (0 + t • X) v) (fderiv ℝ (cpxE T) 0 X v) 0 :=
    (h1.clm_apply (hasDerivAt_const 0 v)).congr_deriv (by simp)
  have h3 : HasDerivAt (fun t : ℝ => toC (cpxE T (0 + t • X) v))
      (toC (fderiv ℝ (cpxE T) 0 X v)) 0 :=
    HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => cpxE T (0 + t • X) v) (0 : ℝ)
      toCL.hasFDerivAt h2
  have h4 (i : Fin 3) := hasDerivAt_pi.mp h3 i
  simp only [toC_cpxE, cpxC_apply] at h4
  have h5 (i : Fin 3) := ((((line_cast (line_nfZ X)).mul (line_veC X i)).mul_const
    (T.p - T.q)).mul (line_thL X v)).const_add (T.q * toC v i)
  refine funext3 (((h4 0).unique (h5 0)).trans ?_) (((h4 1).unique (h5 1)).trans ?_)
    (((h4 2).unique (h5 2)).trans ?_) <;>
  · simp only [Pi.mul_apply, base_line, thL_zero, veC_zero, nfZ_zero]
    simp <;> ring

end QOU.Eightfold.ButruilleNK.Twistor
