import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Real.Basic

/-!
# §4 The radial factor on `HP¹` — [fothleitner2003, §4]

[fothleitner2003, §4] writes the Bruhat quatrisson structure as `ℵ = g(ρ)/ρ³ ∂_ρ ∧ Θ`
and states `g(ρ) = (1+3ρ⁴)/(1+ρ²)³`. Proposition 4.2 then gives
`ℵ = (1+ρ²)(1+3ρ⁴)/ρ³ ∂_ρ ∧ Θ` and `ℵ = (1+3ρ⁴)/(1+ρ²)³ · χ` with
`χ = (1+ρ²)⁴/ρ³ ∂_ρ ∧ Θ`. The two displays of Proposition 4.2 agree (`aleph_eq_ratio_mul_chi`);
the factor `(1+3ρ⁴)/(1+ρ²)³` is the ratio `ℵ/χ`, not `g`. Read against Proposition 4.2,
`g(ρ) = (1+ρ²)(1+3ρ⁴)`, and the printed `g` differs from it at every `ρ ≠ 0`
(`printed_g_ne`). This checks internal consistency only; it does not recompute `ℵ`.
-/

namespace FothLeitner2003.HP1

/-- The two displays of Proposition 4.2 agree, over any field where `ρ ≠ 0` and
`1 + ρ² ≠ 0`. -/
theorem aleph_eq_ratio_mul_chi {K : Type*} [Field K] (ρ : K) (hρ : ρ ≠ 0)
    (h1 : 1 + ρ ^ 2 ≠ 0) :
    (1 + ρ ^ 2) * (1 + 3 * ρ ^ 4) / ρ ^ 3 =
      (1 + 3 * ρ ^ 4) / (1 + ρ ^ 2) ^ 3 * ((1 + ρ ^ 2) ^ 4 / ρ ^ 3) := by
  field_simp

/-- The printed `g(ρ) = (1+3ρ⁴)/(1+ρ²)³` is not the coefficient Proposition 4.2 gives,
`(1+ρ²)(1+3ρ⁴)`, at any real `ρ ≠ 0`. -/
theorem printed_g_ne (ρ : ℝ) (hρ : ρ ≠ 0) :
    (1 + 3 * ρ ^ 4) / (1 + ρ ^ 2) ^ 3 ≠ (1 + ρ ^ 2) * (1 + 3 * ρ ^ 4) := by
  intro h
  have hs : (0 : ℝ) < ρ ^ 2 := by positivity
  have hp : (1 : ℝ) < 1 + ρ ^ 2 := by linarith
  have hq : (0 : ℝ) < 1 + 3 * ρ ^ 4 := by positivity
  have h4 : (1 : ℝ) < (1 + ρ ^ 2) ^ 4 := one_lt_pow₀ hp (by norm_num)
  rw [div_eq_iff (by positivity)] at h
  have h0 : (1 + 3 * ρ ^ 4) * ((1 + ρ ^ 2) ^ 4 - 1) = 0 := by linear_combination -h
  rcases mul_eq_zero.mp h0 with h0 | h0
  · exact hq.ne' h0
  · linarith

end FothLeitner2003.HP1
