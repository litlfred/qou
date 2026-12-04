/-
Brane tower, per Reeb mode, in resolvent form.

On a Reeb mode with eigenvalue `λ`, write `x = ħ_q² λ ≥ 0`.  The q-heat equation
`∂ₜu = −Δ_q u` has resolvent `(s + Δ_q)⁻¹`; at `s = ħ_q⁻²` the operator
`1 − s(s + Δ_q)⁻¹` acts on the mode as `x / (1 + x)`, whose expansion is the brane
tower with alternating signs `Σ_{n≥1} (−1)^{n+1} xⁿ`.

This file proves, for real `x ≥ 0`:
* the resolvent form is bounded by 1 on every mode (`resolventMode_lt_one`);
* its distance from the single-jet term is `x²/(1+x) ≤ x²` (`resolventMode_sub_le`);
* for `x < 1` the alternating tower sums to it (`alternatingTower_hasSum`);
* with all-plus signs the tower diverges as soon as `x ≥ 1` (`plusTower_not_summable`).

The identification of the tower with the resolvent at `s = ħ_q⁻²` is an input,
not proved here.
-/
import Mathlib.Tactic

namespace QOU.Observations.BraneTowerResolvent

/-- The resolvent form of the tower on one mode. -/
noncomputable def resolventMode (x : ℝ) : ℝ := x / (1 + x)

theorem resolventMode_lt_one (x : ℝ) (hx : 0 ≤ x) : resolventMode x < 1 := by
  unfold resolventMode
  rw [div_lt_one (by linarith)]
  linarith

theorem resolventMode_nonneg (x : ℝ) (hx : 0 ≤ x) : 0 ≤ resolventMode x := by
  unfold resolventMode
  positivity

theorem resolventMode_sub_le (x : ℝ) (hx : 0 ≤ x) :
    |resolventMode x - x| ≤ x ^ 2 := by
  unfold resolventMode
  have h1 : (0 : ℝ) < 1 + x := by linarith
  have heq : x / (1 + x) - x = -(x ^ 2 / (1 + x)) := by
    field_simp
    ring
  rw [heq, abs_neg, abs_of_nonneg (by positivity)]
  rw [div_le_iff₀ h1]
  nlinarith [sq_nonneg x]

/-- For `0 ≤ x < 1`, the alternating tower `Σ_{n≥0} (−1)ⁿ x^{n+1}` sums to `x/(1+x)`. -/
theorem alternatingTower_hasSum (x : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) :
    HasSum (fun n : ℕ => (-1) ^ n * x ^ (n + 1)) (resolventMode x) := by
  have habs : |(-x)| < 1 := by rw [abs_neg, abs_of_nonneg hx]; exact hx1
  have hg := (hasSum_geometric_of_abs_lt_one habs).mul_left x
  have hfun : (fun n : ℕ => x * (-x) ^ n) = fun n : ℕ => (-1) ^ n * x ^ (n + 1) := by
    funext n
    rw [neg_pow, pow_succ]
    ring
  rw [hfun] at hg
  have hval : x * (1 - -x)⁻¹ = resolventMode x := by
    unfold resolventMode
    rw [sub_neg_eq_add, div_eq_mul_inv]
  rwa [hval] at hg

/-- With all-plus signs the tower on a mode with `x ≥ 1` does not converge. -/
theorem plusTower_not_summable (x : ℝ) (hx : 1 ≤ x) :
    ¬ Summable (fun n : ℕ => x ^ n) := by
  rw [summable_geometric_iff_norm_lt_one, Real.norm_eq_abs, abs_of_nonneg (by linarith)]
  linarith

end QOU.Observations.BraneTowerResolvent
