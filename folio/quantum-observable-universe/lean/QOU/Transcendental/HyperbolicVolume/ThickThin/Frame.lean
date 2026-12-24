import QOU.Transcendental.HyperbolicVolume.ThickThin.DevBasePt
import QOU.Transcendental.HyperbolicVolume.Isometry.SmulHDmPrime
import QOU.Transcendental.HyperbolicVolume.Generators

/-!
# Moving a point to the base point

Archimedean step: T3 exists_frame
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Every point is the image of the base point under some `k`,** and the deviation at the point is that of the
conjugate by `k` at the base point. -/
theorem exists_frame (y : H3) :
    ∃ k : SL2, smulH k basePt = y ∧ ∀ g, dev g y = devE (ent (k⁻¹ * g * k)) := by
  have ht := y.pos
  have hs : 0 < √y.t := Real.sqrt_pos.2 ht
  have hs0 : ((√y.t : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  let k : SL2 := Tm y.z * Dm (√y.t : ℝ) hs0
  have hk : smulH k basePt = y := by
    rw [smulH_mul, smulH_Dm', smulH_Tm]
    refine H3.ext ?_ ?_
    · simp [transH, basePt]
    · simp only [transH, basePt, mul_one, Complex.norm_real, Real.norm_of_nonneg hs.le]
      exact Real.sq_sqrt ht.le
  refine ⟨k, hk, fun g => ?_⟩
  rw [← dev_basePt]
  conv_lhs => rw [← hk, show g = k * (k⁻¹ * g * k) * k⁻¹ by group]
  exact dev_smulH _ _ _

end QOU.HyperbolicVolume
