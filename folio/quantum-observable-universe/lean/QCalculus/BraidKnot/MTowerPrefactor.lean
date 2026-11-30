import Mathlib.Analysis.SpecificLimits.Basic

/-!
# QOU.BraidKnot.MTowerPrefactor — two finite identities of the M_tower

Front F9 of epic `qou-mfx2` (PR #10489). Owner, 2026-11-30: "prove all assertions you can".

* `radial_weights_hasSum`: for real `q > 1`, the radial weights `q^{−(2m+1)}`, `m ≥ 0`,
  sum to `1/(q − q⁻¹)`. So the prefactor `h = q − q⁻¹` of
  `−Li₂^q(−x) = h · Σ_m ln(1 + x q^{−(2m+1)})` is the reciprocal of the total radial weight.
  Whether that total is the q-dimension of a Verma module is NOT claimed here.
* `markov_param_convD`: the convention-D Markov parameter satisfies
  `q − 1/(q + q⁻¹) = q³/(q² + 1)`.

No `sorry`, no axiom.
-/

namespace QOU.BraidKnot.MTowerPrefactor

/-- The radial weights `q^{−(2m+1)}` sum to `1/(q − q⁻¹)` for `q > 1`. -/
theorem radial_weights_hasSum (q : ℝ) (hq : 1 < q) :
    HasSum (fun m : ℕ => q⁻¹ ^ (2 * m + 1)) (1 / (q - q⁻¹)) := by
  have hq0 : 0 < q := by linarith
  have hr0 : 0 ≤ q⁻¹ ^ 2 := by positivity
  have hr1 : q⁻¹ ^ 2 < 1 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have h0 : 0 ≤ q⁻¹ := by positivity
    nlinarith
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_left q⁻¹
  have hfun : (fun m : ℕ => q⁻¹ * (q⁻¹ ^ 2) ^ m) = fun m : ℕ => q⁻¹ ^ (2 * m + 1) := by
    funext m; rw [← pow_mul, pow_succ]; ring
  rw [hfun] at hg
  convert hg using 1
  have hne : q ≠ 0 := hq0.ne'
  have h2 : q ^ 2 - 1 ≠ 0 := by nlinarith
  field_simp

/-- The convention-D Markov parameter: `q − 1/[2] = q³/(q² + 1)`, `[2] = q + q⁻¹`. -/
theorem markov_param_convD (q : ℝ) (hq : 0 < q) :
    q - 1 / (q + q⁻¹) = q ^ 3 / (q ^ 2 + 1) := by
  have hne : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  field_simp
  ring

end QOU.BraidKnot.MTowerPrefactor
