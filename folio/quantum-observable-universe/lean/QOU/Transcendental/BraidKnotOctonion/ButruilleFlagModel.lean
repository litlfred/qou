import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.FderivMetE

/-!
# Invariance and first derivatives of the tensors of the flag manifold

`met_move` and `cpx_move`: the tensors `metE T` and `cpxE T` are invariant under `SU(3)` for all
parameters `T`, because `SU(3)` multiplies the three coordinates by complex factors (`coords_move`).

`fderiv_metE` and `fderiv_cpxE`: the first derivatives of the tensors at the base point.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.fderiv_cpxE`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

/-- **The first derivative of the endomorphism** at the base point. -/
theorem fderiv_cpxE (v : E6) : toC (fderiv ℝ (cpxE T) 0 X v) =
    ![(T.p - T.q) * star (toC X 2) * toC v 1, (T.p - T.q) * toC X 2 * toC v 0,
      (T.q - T.r) * star (toC X 0) * toC v 1] := by
  have h1 := line_fderiv X (contDiff_cpxE T)
  have h2 : HasDerivAt (fun t : ℝ => cpxE T (0 + t • X) v) (fderiv ℝ (cpxE T) 0 X v) 0 :=
    (h1.clm_apply (hasDerivAt_const 0 v)).congr_deriv (by simp)
  have h3 : HasDerivAt (fun t : ℝ => toC (cpxE T (0 + t • X) v))
      (toC (fderiv ℝ (cpxE T) 0 X v)) 0 :=
    HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => cpxE T (0 + t • X) v) (0 : ℝ)
      toCL.hasFDerivAt h2
  have h4 (i : Fin 3) := hasDerivAt_pi.mp h3 i
  simp only [toC_cpxE] at h4
  have h5 (c : ℂ) : HasDerivAt (fun _ : ℝ => c) 0 0 := hasDerivAt_const _ _
  refine funext3 ((h4 0).unique (((line_saL X v).const_mul T.p).add
    (((line_eeC X 0).mul_const T.q).mul (line_beL X v)) |>.congr_deriv ?_))
    ((h4 1).unique ((((line_toC 0 X 2).mul_const T.p).mul (line_saL X v)).add
    (((line_eeC X 1).mul_const T.q).mul (line_beL X v)) |>.congr_deriv ?_))
    ((h4 2).unique ((((line_eeC X 2).mul_const T.q).mul (line_beL X v)).add
    ((line_tcL X v).const_mul T.r) |>.congr_deriv ?_))
  all_goals
    simp only [base_line, saL_zero, beL_zero, eeC_zero, toC_zero]
    simp
    ring

end QOU.Eightfold.ButruilleNK.Flag
