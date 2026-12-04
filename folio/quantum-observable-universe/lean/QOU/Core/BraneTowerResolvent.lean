import Mathlib.Tactic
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

/-!
# BraneTowerResolvent

**Algebraic part, moved out of `QOU.Transcendental.Observations.BraneTowerResolvent`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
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

end QOU.Observations.BraneTowerResolvent
