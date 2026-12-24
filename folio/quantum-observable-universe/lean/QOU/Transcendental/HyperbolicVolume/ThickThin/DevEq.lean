import QOU.Transcendental.HyperbolicVolume.ThickThin.DevBasePt
import QOU.Transcendental.HyperbolicVolume.Isometry.SmulHDmPrime
import QOU.Transcendental.HyperbolicVolume.Generators

/-!
# The deviation at a point of the upper half space

Archimedean step: T3 dev_eq
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **The deviation at the point `(z, t)`.** -/
theorem dev_eq (g : SL2) (y : H3) : dev g y =
    ‖e00 (ent g) - y.z * e10 (ent g) - 1‖ ^ 2 +
      ‖e01 (ent g) + (e00 (ent g) - e11 (ent g)) * y.z - e10 (ent g) * y.z ^ 2‖ ^ 2 / y.t ^ 2 +
      ‖e10 (ent g)‖ ^ 2 * y.t ^ 2 + ‖e10 (ent g) * y.z + e11 (ent g) - 1‖ ^ 2 := by
  have ht := y.pos
  have hs : 0 < √y.t := Real.sqrt_pos.2 ht
  have hs0 : ((√y.t : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have hsq : ((√y.t : ℝ) : ℂ) ^ 2 = y.t := by exact_mod_cast Real.sq_sqrt ht.le
  let k : SL2 := Tm y.z * Dm (√y.t : ℝ) hs0
  have hk : smulH k basePt = y := by
    rw [smulH_mul, smulH_Dm', smulH_Tm]
    refine H3.ext ?_ ?_
    · simp [transH, basePt]
    · simp only [transH, basePt, mul_one, Complex.norm_real, Real.norm_of_nonneg hs.le]
      exact Real.sq_sqrt ht.le
  have h1 : dev g y = dev (k⁻¹ * g * k) basePt := by
    conv_lhs => rw [← hk, show g = k * (k⁻¹ * g * k) * k⁻¹ by group]
    exact dev_smulH _ _ _
  have ht0 : (y.t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have e0 : e00 (ent (k⁻¹ * g * k)) = e00 (ent g) - y.z * e10 (ent g) := by
    simp only [k, ent_mul, ent_inv, Tm, ent_Dm, ent_mkSL, adj, ofE, e00_mul, e01_mul, e10_mul, e11_mul]
    field_simp; ring
  have e1 : e01 (ent (k⁻¹ * g * k)) =
      (e01 (ent g) + (e00 (ent g) - e11 (ent g)) * y.z - e10 (ent g) * y.z ^ 2) / y.t := by
    simp only [k, ent_mul, ent_inv, Tm, ent_Dm, ent_mkSL, adj, ofE, e00_mul, e01_mul, e10_mul, e11_mul]
    rw [← hsq]; field_simp; ring
  have e2 : e10 (ent (k⁻¹ * g * k)) = e10 (ent g) * y.t := by
    simp only [k, ent_mul, ent_inv, Tm, ent_Dm, ent_mkSL, adj, ofE, e00_mul, e01_mul, e10_mul, e11_mul]
    rw [← hsq]; ring
  have e3 : e11 (ent (k⁻¹ * g * k)) = e10 (ent g) * y.z + e11 (ent g) := by
    simp only [k, ent_mul, ent_inv, Tm, ent_Dm, ent_mkSL, adj, ofE, e00_mul, e01_mul, e10_mul, e11_mul]
    field_simp; ring
  rw [h1, dev_basePt, devE, e0, e1, e2, e3, norm_div, norm_mul, Complex.norm_real,
    Real.norm_of_nonneg ht.le, div_pow, mul_pow]

end QOU.HyperbolicVolume
