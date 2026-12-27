import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.AbsSubGaussLe

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `tendsto_rad`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

theorem tendsto_rad [DecidableEq ι] : Tendsto F.rad cofinite atTop := by
  refine tendsto_atTop.2 fun R => ?_
  rw [eventually_cofinite]
  simp only [not_le]
  obtain ⟨C, hC⟩ := F.B.symm.toLinearMap.toContinuousLinearMap.isBoundedLinearMap.bound
  obtain ⟨N, hN⟩ := exists_nat_ge (C * R)
  refine (Finite.pi' fun _ : ι => finite_Icc (-(N : ℤ)) N).subset fun x hx => ?_
  have hx' : F.rad x < R := hx
  have h1 : ‖F.B (castVec x)‖ ≤ F.rad x := by
    refine (pi_norm_le_iff_of_nonneg (F.rad_nonneg x)).2 fun i => abs_le_sqrt ?_
    exact Finset.single_le_sum (f := fun i => F.B (castVec x) i ^ 2)
      (fun _ _ => sq_nonneg _) (Finset.mem_univ i)
  have h2 := hC.2 (F.B (castVec x))
  have h3 : ‖(castVec x : ι → ℝ)‖ ≤ N := by
    have e : F.B.symm.toLinearMap.toContinuousLinearMap (F.B (castVec x)) = castVec x :=
      F.B.symm_apply_apply _
    rw [e] at h2
    exact (h2.trans (mul_le_mul_of_nonneg_left (h1.trans hx'.le) hC.1.le)).trans hN
  have h4 (i : ι) : |x i| ≤ N := by
    have := (norm_le_pi_norm (castVec x) i).trans h3
    simp only [castVec, norm_eq_abs] at this
    exact_mod_cast this
  exact fun i => abs_le.1 (h4 i)

end Frame

end Walk

end LatticeWalk.Decay
