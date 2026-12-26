import Mathlib.Data.Complex.Basic
import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# Growth of a linear recurrence over `ℚ(i)`

The trace of the powers of `s₁⁻¹s₂s₃` in the three-dimensional representation of the Temperley–Lieb
algebra at `√t = (3 + 4i)/5` satisfies the recurrence
`a (m + 3) + c₁ a (m + 2) + c₂ a (m + 1) + c₃ a m = 0` below. Its characteristic polynomial has one
root of absolute value `1.609…`, one of absolute value `1` and one of absolute value `0.621…`.

`exists_large`: `|a m|` is larger than any given number for all large `m`. The proof is exact
arithmetic: a Hermitian form `coneForm` in three consecutive terms grows at least by the factor
`6/5` in every step (`coneForm_step`) and is at most `20 |a m|²` (`coneForm_le`).
-/

namespace QOU.LinkCarrier.ExchangeExample

open Complex

/-- The coefficients of the recurrence. -/
noncomputable def c₁ : ℂ := ⟨117 / 125, 156 / 125⟩
@[inherit_doc c₁] noncomputable def c₂ : ℂ := ⟨20553 / 15625, 13104 / 15625⟩
@[inherit_doc c₁] noncomputable def c₃ : ℂ := ⟨237 / 3125, 3116 / 3125⟩

/-- A Hermitian form which is positive near the direction of the largest root. -/
noncomputable def coneForm (x y z : ℂ) : ℝ :=
  -14 * normSq x - 9 * normSq y - 5 * normSq z
    + 2 * ((-8 * (x.re * y.re + x.im * y.im) + 3 * (x.re * y.im - x.im * y.re))
      + (-7 * (x.re * z.re + x.im * z.im) - 2 * (x.re * z.im - x.im * z.re))
      + (-4 * (y.re * z.re + y.im * z.im) - 5 * (y.re * z.im - y.im * z.re)))

theorem coneForm_le (x y z : ℂ) : coneForm x y z ≤ 20 * normSq x := by
  have h1 := normSq_nonneg (z + ⟨4 / 5, 1⟩ * y + ⟨7 / 5, 2 / 5⟩ * x)
  have h2 := normSq_nonneg (y + ⟨1 / 2, 3⟩ * x)
  have h3 := normSq_nonneg x
  have e : 20 * normSq x - coneForm x y z = 5 * normSq (z + ⟨4 / 5, 1⟩ * y + ⟨7 / 5, 2 / 5⟩ * x)
      + 4 / 5 * normSq (y + ⟨1 / 2, 3⟩ * x) + 16 * normSq x := by
    simp only [coneForm, normSq_apply, add_re, add_im, mul_re, mul_im]; ring
  linarith

theorem coneForm_step (x y z : ℂ) :
    6 / 5 * coneForm x y z ≤ coneForm y z (-(c₃ * x + c₂ * y + c₁ * z)) := by
  have h1 := normSq_nonneg (x + ⟨23266 / 36875, 9412 / 36875⟩ * y + ⟨889 / 1475, -227 / 1475⟩ * z)
  have h2 := normSq_nonneg (y + ⟨-101540 / 862807, -217320 / 862807⟩ * z)
  have h3 := normSq_nonneg z
  have e : coneForm y z (-(c₃ * x + c₂ * y + c₁ * z)) - 6 / 5 * coneForm x y z
      = 59 / 5 * normSq (x + ⟨23266 / 36875, 9412 / 36875⟩ * y + ⟨889 / 1475, -227 / 1475⟩ * z)
        + 862807 / 921875 * normSq (y + ⟨-101540 / 862807, -217320 / 862807⟩ * z)
        + 697558 / 4314035 * normSq z := by
    simp only [coneForm, c₁, c₂, c₃, normSq_apply, add_re, add_im, mul_re, mul_im, neg_re, neg_im]; ring
  linarith

/-- A solution of the recurrence with the first terms `3`, `−c₁`, `c₁² − 2c₂` is unbounded, and only
finitely many of its terms are below any given number. -/
theorem exists_large {a : ℕ → ℂ} (h0 : a 0 = 3) (h1 : a 1 = -c₁) (h2 : a 2 = c₁ ^ 2 - 2 * c₂)
    (hrec : ∀ m, a (m + 3) = -(c₃ * a m + c₂ * a (m + 1) + c₁ * a (m + 2))) (B : ℝ) :
    ∃ M, ∀ m, M ≤ m → B < normSq (a m) := by
  have hstart : 1 ≤ coneForm (a 3) (a 4) (a 5) := by
    have e3 := hrec 0; have e4 := hrec 1; have e5 := hrec 2
    simp only [Nat.zero_add, Nat.reduceAdd] at e3 e4 e5
    rw [e5, e4, e3, h2, h1, h0]
    simp only [coneForm, c₁, c₂, c₃, normSq_apply, add_re, add_im, mul_re, mul_im, neg_re, neg_im, sub_re, sub_im, pow_two,
      re_ofNat, im_ofNat]
    norm_num
  have hgrow (m : ℕ) : (6 / 5 : ℝ) ^ m ≤ coneForm (a (m + 3)) (a (m + 4)) (a (m + 5)) := by
    induction m with
    | zero => simpa using hstart
    | succ m ih =>
      have h := coneForm_step (a (m + 3)) (a (m + 4)) (a (m + 5))
      rw [← hrec (m + 3)] at h
      rw [pow_succ]
      exact le_trans (by linarith) h
  obtain ⟨M, hM⟩ := pow_unbounded_of_one_lt (20 * B) (by norm_num : (1 : ℝ) < 6 / 5)
  refine ⟨M + 3, fun m hm => ?_⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' (le_trans (Nat.le_add_left 3 M) hm)
  have h4 := hgrow j
  have h5 := coneForm_le (a (j + 3)) (a (j + 4)) (a (j + 5))
  have h6 : (6 / 5 : ℝ) ^ M ≤ (6 / 5) ^ j := pow_le_pow_right₀ (by norm_num) (by omega)
  linarith

end QOU.LinkCarrier.ExchangeExample
