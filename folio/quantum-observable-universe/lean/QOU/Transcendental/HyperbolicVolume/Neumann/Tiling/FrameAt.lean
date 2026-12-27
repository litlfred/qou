import QOU.BraidsAndKnots.NeumannFrames.Stabilizer
import QOU.BraidsAndKnots.NeumannFrames.SmulMemUpperHalfSpace
import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.RotationEntries

/-!
# The linear frame at an ideal point

`frameAt g` is the linear frame at the ideal point `g · ∞`. Two elements `g` and `g b` with `b` upper triangular have the same ideal point.
Their linear frames differ by one constant rotation about the direction to that point. So the 2-forms that compare linear frames, which do
not see constant rotations, depend on the ideal points only.

Archimedean step: T3 frameAt_mul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.MobiusDivisionRing QOU.Core.SlTwoEntries QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

/-- The linear frame at the ideal point `g · ∞`. -/
noncomputable def frameAt (g : SL2C) (q : Fin 3 → ℝ) : SL2C := g * pointFrame (g⁻¹ • q)

/-- **The linear frame depends on the ideal point only**, up to a constant rotation. -/
theorem frameAt_mul (g : SL2C) {b : SL2C} (hb : b 1 0 = 0) :
    ∃ u : Circle, ∀ q ∈ upperHalfSpace, frameAt (g * b) q = frameAt g q * rotation u := by
  have hbd : b 0 0 * b 1 1 = 1 := by have := sl_det b; rw [hb] at this; linear_combination this
  have hb1 : b 1 1 ≠ 0 := right_ne_zero_of_mul_eq_one hbd
  have hn : (‖b 1 1‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 hb1
  have hu : star (b 1 1) / (‖b 1 1‖ : ℂ) ∈ Submonoid.unitSphere ℂ := by
    rw [Submonoid.unitSphere, ← SetLike.mem_coe]
    show _ ∈ Metric.sphere (0 : ℂ) 1
    rw [mem_sphere_zero_iff_norm, norm_div, norm_star, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 hb1)]
  refine ⟨⟨_, hu⟩, fun q hq => ?_⟩
  have hp : g⁻¹ • q ∈ upperHalfSpace := (QOU.Core.QuaternionPoincare.mobiusSMul_mem_iff g⁻¹ q).2 hq
  have hp' : (g * b)⁻¹ • q ∈ upperHalfSpace := (QOU.Core.QuaternionPoincare.mobiusSMul_mem_iff (g * b)⁻¹ q).2 hq
  obtain ⟨x, hx⟩ : ∃ x, x = (pointFrame (g⁻¹ • q))⁻¹ * (b * pointFrame ((g * b)⁻¹ • q)) := ⟨_, rfl⟩
  have h1 : x • origin = origin := by
    rw [hx, mul_smul, mul_smul, pointFrame_smul_origin hp', inv_smul_eq_iff, pointFrame_smul_origin hp, mul_inv_rev, mul_smul,
      smul_inv_smul]
  have hU := isUnitary_of_smul_origin h1
  obtain ⟨a1, a2, a3, a4⟩ := pointFrame_entries (g⁻¹ • q)
  obtain ⟨b1, b2, b3, b4⟩ := pointFrame_entries ((g * b)⁻¹ • q)
  obtain ⟨c1, c2, c3, c4⟩ := inv_entries (pointFrame (g⁻¹ • q))
  have x10 : x 1 0 = 0 := by rw [hx, mul_entry, mul_entry, mul_entry, c3, a3, hb, b3]; ring
  obtain ⟨r, hr, x11⟩ : ∃ r : ℝ, 0 < r ∧ x 1 1 = r * b 1 1 := by
    refine ⟨_, mul_pos (Real.exp_pos (Real.log ((g⁻¹ • q) 2) / 2)) (Real.exp_pos (-(Real.log (((g * b)⁻¹ • q) 2) / 2))), ?_⟩
    rw [hx, mul_entry, mul_entry, mul_entry, c3, c4, a3, a1, hb, b4, Complex.ofReal_mul]; ring
  have x01 : x 0 1 = 0 := by
    have := hU.1; rw [x10] at this
    exact star_eq_zero.1 (neg_eq_zero.1 this.symm)
  have x00 : x 0 0 = star (x 1 1) := by rw [hU.2, star_star]
  have hn1 : r * ‖b 1 1‖ = 1 := by
    have h2 := sl_det x
    rw [x10, mul_zero, sub_zero, x00] at h2
    have h3 : ‖x 1 1‖ * ‖x 1 1‖ = 1 := by
      have := congrArg norm h2; rwa [norm_mul, norm_star, norm_one] at this
    have h4 : ‖x 1 1‖ = r * ‖b 1 1‖ := by rw [x11, norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.le]
    rw [← h4]
    exact (mul_self_eq_one_iff.1 h3).resolve_right fun h => by linarith [norm_nonneg (x 1 1)]
  have hrc : (r : ℂ) * ‖b 1 1‖ = 1 := by exact_mod_cast hn1
  have hr' : (r : ℂ) = (‖b 1 1‖ : ℂ)⁻¹ := eq_inv_of_mul_eq_one_left hrc
  have x11' : x 1 1 = star (star (b 1 1) / (‖b 1 1‖ : ℂ)) := by
    rw [x11, hr', star_div₀, star_star, show star (‖b 1 1‖ : ℂ) = _ from Complex.conj_ofReal _]; ring
  obtain ⟨d1, d2, d3, d4⟩ := rotation_entries ⟨_, hu⟩
  have hrot : x = rotation ⟨_, hu⟩ := sl_ext fun i j => by
    fin_cases i <;> fin_cases j
    · exact (x00.trans (by rw [x11', star_star])).trans d1.symm
    · exact x01.trans d2.symm
    · exact x10.trans d3.symm
    · exact x11'.trans d4.symm
  rw [← hrot, hx, frameAt, frameAt]
  group

end QOU.HyperbolicVolume.Neumann
