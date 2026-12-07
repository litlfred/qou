import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Quantum pressure as the reciprocal depth mass of the renewal weights

Bean `qou-9f4h`. Over `ℝ` with `q > 1`; no measured value, no `q₀`.

The truncated brane-tower factor renews with weights `q⁻ʲ` (`TruncationRenewal`). With the
quantum pressure `P = (q − 1)² / q` (`[2] − 2`):

* `depth_mass`: `∑ j · q⁻ʲ = 1 / P`. The pressure is the reciprocal depth mass.
* `weight_mass`: `∑_{j ≥ 1} q⁻ʲ = 1 / (q − 1)`.
* `mean_depth`: the normalised mean renewal depth is `q / (q − 1)`, finite and positive.
* `tail_mass`: the weight beyond depth `k` is `q⁻ᵏ / (q − 1)`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.PressureDepth

/-- Quantum pressure `P = (q − 1)² / q = [2] − 2`. -/
noncomputable def pressure (q : ℝ) : ℝ := (q - 1) ^ 2 / q

theorem pressure_pos {q : ℝ} (hq : 1 < q) : 0 < pressure q := by
  unfold pressure; have : 0 < q - 1 := by linarith
  positivity

private theorem inv_lt_one' {q : ℝ} (hq : 1 < q) : ‖q⁻¹‖ < 1 := by
  rw [Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (by linarith))]
  exact inv_lt_one_of_one_lt₀ hq

/-- **The depth mass is `1 / P`.** -/
theorem depth_mass {q : ℝ} (hq : 1 < q) :
    HasSum (fun j : ℕ => (j : ℝ) * q⁻¹ ^ j) (1 / pressure q) := by
  convert hasSum_coe_mul_geometric_of_norm_lt_one (inv_lt_one' hq) using 1
  have h1 : q - 1 ≠ 0 := by linarith
  have h0 : q ≠ 0 := by linarith
  unfold pressure
  field_simp

/-- **The weight mass beyond depth `k` is `q⁻ᵏ / (q − 1)`.** -/
theorem tail_mass {q : ℝ} (hq : 1 < q) (k : ℕ) :
    HasSum (fun j : ℕ => q⁻¹ ^ (k + 1 + j)) (q⁻¹ ^ k / (q - 1)) := by
  have hg := (hasSum_geometric_of_norm_lt_one (inv_lt_one' hq)).mul_left (q⁻¹ ^ (k + 1))
  convert hg using 1
  · funext j; rw [pow_add]
  · have h1 : q - 1 ≠ 0 := by linarith
    have h0 : q ≠ 0 := by linarith
    rw [pow_succ]
    field_simp

/-- **The total weight mass is `1 / (q − 1)`.** -/
theorem weight_mass {q : ℝ} (hq : 1 < q) :
    HasSum (fun j : ℕ => q⁻¹ ^ (0 + 1 + j)) (1 / (q - 1)) := by
  simpa using tail_mass hq 0

/-- **Mean renewal depth.** Depth mass over weight mass is `q / (q − 1)`: finite and positive
exactly because `P ≠ 0`. -/
theorem mean_depth {q : ℝ} (hq : 1 < q) :
    (1 / pressure q) / (1 / (q - 1)) = q / (q - 1) ∧ 0 < q / (q - 1) := by
  have h1 : q - 1 ≠ 0 := by linarith
  have h0 : q ≠ 0 := by linarith
  refine ⟨?_, div_pos (by linarith) (by linarith)⟩
  unfold pressure
  field_simp

end QOU.MassTheory.MTower.PressureDepth
