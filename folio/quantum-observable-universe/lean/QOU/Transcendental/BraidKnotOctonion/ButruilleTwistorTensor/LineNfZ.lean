import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.CpxZero

/-!
# The invariant tensors of the twistor space, step 24 of 29: `line_nfZ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.line_nfZ`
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

theorem line_nfZ : HasDerivAt (fun t : ℝ => nfZ (0 + t • X)) 0 0 := by
  have z (i : Fin 3) : toC (0 + (0 : ℝ) • X) i = 0 := by rw [base_line, toC_zero]; rfl
  have n (i : Fin 3) := line_normSq (line_toC 0 X i) (z i)
  have h : HasDerivAt (fun t : ℝ => lenZ (toC (0 + t • X))) 0 0 :=
    (((hasDerivAt_const _ _).add (n 0)).add ((n 1).add (n 2))).congr_deriv (by simp)
  exact (h.fun_inv (lenZ_pos _).ne').congr_deriv (by simp)

end QOU.Eightfold.ButruilleNK.Twistor
