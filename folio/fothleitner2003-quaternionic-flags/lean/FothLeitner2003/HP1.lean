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

/-- The two displays of Proposition 4.2 agree, over any commutative ring where `1 + ρ²` is a
unit; `a` stands for the common factor `1/ρ³`. -/
theorem aleph_eq_ratio_mul_chi {K : Type*} [CommRing K] (ρ a : K) [Invertible (1 + ρ ^ 2)] :
    (1 + ρ ^ 2) * (1 + 3 * ρ ^ 4) * a =
      (1 + 3 * ρ ^ 4) * ⅟(1 + ρ ^ 2) ^ 3 * ((1 + ρ ^ 2) ^ 4 * a) := by
  have h : ⅟(1 + ρ ^ 2) * (1 + ρ ^ 2) = 1 := invOf_mul_self _
  have h3 : (⅟(1 + ρ ^ 2) * (1 + ρ ^ 2)) ^ 3 = 1 := by rw [h, one_pow]
  linear_combination (-(1 + ρ ^ 2) * (1 + 3 * ρ ^ 4) * a) * h3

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

/-! ### Erratum E4.2: the printed sentence and its correction

`g` is defined by `ℵ = g(ρ)/ρ³ ∂_ρ ∧ Θ`; the hypothesis `hg` is that definition read against
Proposition 4.2's coefficient of `∂_ρ ∧ Θ`. The author settled (2026-12-04) that Proposition 4.2
is right. Process: `paper-erratum-formalisation` (folio-assistant-sci). -/

/-- **The sentence before Proposition 4.2 of [fothleitner2003], as printed:**
`g(ρ) = (1+3ρ⁴)/(1+ρ²)³`.

Erratum: E4.2 (as printed). False for every `ρ ≠ 0`: `g_as_printed_false`; corrected:
`g_corrected`. -/
theorem g_as_printed (ρ g : ℝ) (_hρ : ρ ≠ 0)
    (_hg : g / ρ ^ 3 = (1 + ρ ^ 2) * (1 + 3 * ρ ^ 4) / ρ ^ 3) :
    g = (1 + 3 * ρ ^ 4) / (1 + ρ ^ 2) ^ 3 := by
  -- Ref: [fothleitner2003] §4, the sentence before Proposition 4.2
  -- Erratum: E4.2 (as printed). The factor printed is `ℵ/χ`; see `g_as_printed_false`.
  sorry

/-- **The sentence before Proposition 4.2, corrected:** `g(ρ) = (1+ρ²)(1+3ρ⁴)`.

Erratum: E4.2 (corrected). -/
theorem g_corrected (ρ g : ℝ) (hρ : ρ ≠ 0)
    (hg : g / ρ ^ 3 = (1 + ρ ^ 2) * (1 + 3 * ρ ^ 4) / ρ ^ 3) :
    g = (1 + ρ ^ 2) * (1 + 3 * ρ ^ 4) := by
  have h3 : ρ ^ 3 ≠ 0 := pow_ne_zero 3 hρ
  rwa [div_left_inj' h3] at hg

/-- The printed statement fails at every `ρ ≠ 0`.

Erratum: E4.2 (refutes printed). Refutes `g_as_printed`. -/
theorem g_as_printed_false (ρ : ℝ) (hρ : ρ ≠ 0) :
    ¬ ∀ g : ℝ, g / ρ ^ 3 = (1 + ρ ^ 2) * (1 + 3 * ρ ^ 4) / ρ ^ 3 →
      g = (1 + 3 * ρ ^ 4) / (1 + ρ ^ 2) ^ 3 := fun h =>
  printed_g_ne ρ hρ (h _ rfl).symm

end FothLeitner2003.HP1
