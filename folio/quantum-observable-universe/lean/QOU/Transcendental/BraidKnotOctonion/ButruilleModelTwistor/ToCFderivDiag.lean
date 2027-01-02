import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.ExistsModelCP3

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`, step 7 of 10: `toC_fderiv_diag`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.toC_fderiv_diag`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

theorem toC_fderiv_diag {u z w : ℂ} (hu : u * star u = 1) (h : z * star z + w * star w = 1)
    (v : E6) : toC (fderiv ℝ (charted.move (diagSp u z w hu h)) 0 v) =
      ![star u * star u * toC v 0, star u * (z * toC v 1 - star w * toC v 2),
        star u * (star z * toC v 2 + w * toC v 1)] := by
  have a0 : denZ (diagSp u z w hu h) 0 = u := by
    rw [denZ, toC_zero, lin4_diag]; simp [ptZ]
  have hu0 : u ≠ 0 := left_ne_zero_of_mul (hu.trans_ne one_ne_zero)
  rw [toC_fderiv_move _ (a0.trans_ne hu0), a0, toC_zero]
  exact dactZ_diag hu h _

end QOU.Eightfold.ButruilleNK.Twistor
