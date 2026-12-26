import QOU.MassTheory.MTower.KenyonChainKron
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder

variable {q : ℝ}

/-- For `q > 1`: `[k+1] − [k] ≥ 1` and `[k] ≥ 0` (induction on the three-term recurrence). -/
theorem qIntBal_incr (hq : 1 < q) (k : ℕ) :
    1 ≤ qIntBal q (k + 1) - qIntBal q k ∧ 0 ≤ qIntBal q k := by
  have hq0 : q ≠ 0 := by positivity
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hq1 : q - q⁻¹ ≠ 0 := by linarith
  have hm : 0 ≤ q + q⁻¹ - 2 := unknot_series_nonneg (by linarith)
  induction k with
  | zero => simp [qIntBal_eq_div, hq1]
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    have t := qIntBal_three_term q hq0.isUnit k
    rw [Ring.inverse_eq_inv'] at t
    have h3 : 0 ≤ qIntBal q (k + 1) := by linarith
    refine ⟨?_, h3⟩
    show 1 ≤ qIntBal q (k + 2) - qIntBal q (k + 1)
    rw [t]
    nlinarith [mul_nonneg hm h3]

theorem qIntBal_one_le (hq : 1 < q) (k : ℕ) : 1 ≤ qIntBal q (k + 1) := by
  have := qIntBal_incr hq k; linarith

theorem qIntBal_pos (hq : 1 < q) (k : ℕ) : 0 < qIntBal q (k + 1) :=
  lt_of_lt_of_le one_pos (qIntBal_one_le hq k)

/-- The squared step tangent `[k+2]/[k]` (used for `k ≥ 1`). -/
noncomputable def stepRatio (q : ℝ) (k : ℕ) : ℝ := qIntBal q (k + 2) / qIntBal q k

theorem stepRatio_pos (hq : 1 < q) (k : ℕ) : 0 < stepRatio q (k + 1) :=
  div_pos (qIntBal_pos hq _) (qIntBal_pos hq _)

/-! ### Grounded direct-rung class (H4)

Each rail edge `v_k v_{k+1}` (conductance `1`, half-angle `π/4`) bounds a face whose other edges
are the rungs to ground at its ends (conductance `m²`, half-angle `arctan m²`) and ground–ground
edges. Isoradial face closure (`Σ θ = (n − 2)π/2` over the face's `n` edges, each `θ < π/2`)
needs `π/4 + 2 arctan m² ≥ π/2`. This fails whenever `m⁴ + 2m² < 1`
(`direct_rung_closure_fails`), in particular for `1 < q ≤ 3/2`, which contains `q₀`
(`direct_rung_closure_fails_q`). -/
/-! ### The strip angle (K4)

The critical rectangular strip of `KenyonChainKron.lean` (K4) needs `2 tan² θ = [2] − 2`. For
`q > 1` the root `t = √(([2] − 2)/2) > 0` exists (`stripTan_pos`, `stripTan_mass`), and the angle
`θ = arctan t` has `cos² θ = 2/[2] = 1/cosh(ln q)` (`cos_sq_stripAngle`): `cos² θ = sin Π(λ)`,
with `Π` the angle of parallelism of the block's item 3 (`sin Π(λ) = sech λ`). -/
end QOU.MassTheory.MTower.KenyonChainKron

