import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.RotationEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff.RotationNeg
import QOU.BraidsAndKnots.NeumannFrames.Quat

/-!
# The phase of a complex number

`circ z` is the point `z / |z|` of the unit circle, for `z ≠ 0`. If `w = r z²` with `r ≥ 0`, then `circ z` is half the phase of `w`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Core.SlTwoEntries

/-- The phase of `z`, and `1` for `z = 0`. -/
noncomputable def circ (z : ℂ) : Circle :=
  if h : z = 0 then 1 else ⟨z * (‖z‖ : ℂ)⁻¹, mem_sphere_zero_iff_norm.2 (by
    rw [norm_mul, norm_inv, Complex.norm_real, norm_norm, mul_inv_cancel₀ (norm_ne_zero_iff.2 h)])⟩

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
theorem coe_circ {z : ℂ} (h : z ≠ 0) : (circ z : ℂ) = z * (‖z‖ : ℂ)⁻¹ := by
  rw [circ, dif_neg h]

theorem circ_neg {z : ℂ} (h : z ≠ 0) : (circ (-z) : ℂ) = -circ z := by
  rw [coe_circ h, coe_circ (neg_ne_zero.2 h), norm_neg, neg_mul]

theorem circ_sq {z w : ℂ} {r : ℝ} (h : z ≠ 0) (hr : 0 ≤ r) (e : r * z ^ 2 = w) : (circ z : ℂ) ^ 2 * ‖w‖ = w := by
  have h1 : (‖z‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 h
  rw [coe_circ h, ← e, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hr]
  push_cast
  linear_combination (r : ℂ) * z ^ 2 * ((‖z‖ : ℂ)⁻¹ * ‖z‖ + 1) * inv_mul_cancel₀ h1

/-- Two square roots of the same phase agree up to sign. -/
theorem sameFrame_rotation {u v : Circle} {w : ℂ} (hw : w ≠ 0) (hu : (u : ℂ) ^ 2 * ‖w‖ = w) (hv : (v : ℂ) ^ 2 * ‖w‖ = w) :
    SameFrame (rotation u) (rotation v) := by
  have h1 : (‖w‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 hw
  have h2 : (u : ℂ) ^ 2 = (v : ℂ) ^ 2 := mul_right_cancel₀ h1 (hu.trans hv.symm)
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 h2 with h | h
  · exact Or.inl (by rw [Subtype.ext h])
  · exact Or.inr (rotation_neg h)

end QOU.HyperbolicVolume.Neumann
