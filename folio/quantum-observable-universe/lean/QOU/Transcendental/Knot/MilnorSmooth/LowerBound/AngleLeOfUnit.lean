import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.Defs

/-!
# Milnor's lower bound for smooth closed curves: `angle_le_of_unit`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `angle_le_of_unit`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The angle of two unit vectors is their distance, up to a cubic error. -/
lemma angle_le_of_unit {x y : V} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    angle x y ≤ ‖x - y‖ + ‖x - y‖ ^ 3 := by
  set θ := angle x y
  have h0 : 0 ≤ θ := angle_nonneg _ _
  have hπ : θ ≤ Real.pi := angle_le_pi _ _
  have hd : ‖x - y‖ = 2 * Real.sin (θ / 2) := by
    have h1 : ‖x - y‖ ^ 2 = (2 * Real.sin (θ / 2)) ^ 2 := by
      have h2 : ⟪x, y⟫ = Real.cos θ := by rw [cos_angle, hx, hy]; simp
      rw [@norm_sub_sq_real, hx, hy, h2]
      have h3 : Real.cos θ = 1 - 2 * Real.sin (θ / 2) ^ 2 := by
        have := Real.cos_two_mul (θ / 2)
        rw [show 2 * (θ / 2) = θ by ring] at this
        rw [this, Real.cos_sq']; ring
      rw [h3]; ring
    have hs : 0 ≤ Real.sin (θ / 2) := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
    exact (pow_left_inj₀ (norm_nonneg _) (by linarith) two_ne_zero).1 h1
  have hJ : 2 / Real.pi * (θ / 2) ≤ Real.sin (θ / 2) :=
    Real.mul_le_sin (by linarith) (by linarith)
  have hp4 := Real.pi_le_four
  rcases eq_or_lt_of_le h0 with h | h
  · rw [← h]; positivity
  have h3 : θ / 4 ≤ Real.sin (θ / 2) := by
    refine le_trans ?_ hJ
    rw [div_mul_div_comm, div_le_div_iff₀ (by norm_num) (by positivity)]
    nlinarith
  have h4 : (θ / 4) ^ 3 ≤ Real.sin (θ / 2) ^ 3 := pow_le_pow_left₀ (by linarith) h3 3
  rw [hd]
  by_cases h1 : θ / 2 ≤ 1
  · have h2 := Real.sin_gt_sub_cube (by linarith : 0 < θ / 2)
    have h5 : 2 * Real.sin (θ / 2) > θ - θ ^ 3 / 16 := by nlinarith [pow_pos h 3]
    have h6 : (2 * Real.sin (θ / 2)) ^ 3 ≥ θ ^ 3 / 8 := by nlinarith
    have h7 : 0 < θ ^ 3 := pow_pos h 3
    linarith
  · push_neg at h1
    have h5 : 4 * θ ≤ θ ^ 3 := by nlinarith [mul_pos h h]
    nlinarith

end QOU.Transcendental.Knot.MilnorSmooth
