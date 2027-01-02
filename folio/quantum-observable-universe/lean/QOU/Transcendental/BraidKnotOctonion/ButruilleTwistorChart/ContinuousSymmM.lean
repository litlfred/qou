import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.ContDiffLenZ

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 9 of 19: `continuous_symmM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.continuous_symmM`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

theorem continuous_symmM : Continuous fun u : E6 => point (sectM (toC u)) := by
  refine isEmbedding_sepM.continuous_iff.mpr (continuous_pi fun i => continuous_pi fun j => ?_)
  have h1 : Continuous fun u : E6 => (invZ (toC u) : ℂ) :=
    Complex.continuous_ofReal.comp ((Real.continuous_sqrt.comp contDiff_lenZ.continuous).inv₀
      fun u => (Real.sqrt_pos.mpr (lenZ_pos _)).ne')
  have h2 (i : Fin 4) : Continuous fun u : E6 => (invZ (toC u) : ℂ) * ptZ (toC u) i :=
    h1.mul (contDiff_ptZ i).continuous
  refine ((h2 i).mul (continuous_star.comp (h2 j))).congr fun u => ?_
  change _ = sepM (point (sectM (toC u))) i j
  rw [sepM_point]
  exact congrArg₂ (fun a b : ℂ => a * star b) (congrFun (col4_sect _ _ _).symm i)
    (congrFun (col4_sect _ _ _).symm j)

end QOU.Eightfold.ButruilleNK.Twistor
