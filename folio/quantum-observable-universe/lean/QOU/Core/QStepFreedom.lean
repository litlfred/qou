import MathlibExt.QStep
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination

/-!
# How much freedom there is in the choice of a `q`-step

Bean `qou-pa4q` asked which step is canonical: `Δ₊ = q − 1`, `Δ₋ = 1 − q⁻¹`, `h = q − q⁻¹`,
`h/2` or `ln q`. The relations between the steps are `MathlibExt/QStep.lean` and
`QOU/Core/QStepIdentities.lean`. This file proves what properties of a step do and do not fix it.

* `normalised_step_iff`: a combination `a q + b + c q⁻¹` that vanishes at `q = 1` and has slope
  `1` there is `Δ₊ + c Δ₊Δ₋`, for exactly one `c`. So the choice among the normalised
  nearest-neighbour steps is one free coefficient: `c = 0` is `Δ₊` and `c = −1` is `Δ₋`
  (`normalisedStep_zero`, `normalisedStep_neg_one`).
* `normalisedStep_bar_odd_iff`: that step changes sign under `q ↔ q⁻¹` exactly when
  `(2c + 1)(q − 2 + q⁻¹) = 0`; `two_mul_normalisedStep_of_half`: at `2c = −1` twice the step is `h`.
* `slope_even_of_bar_odd`: every Laurent polynomial over `ℤ` that changes sign under `q ↔ q⁻¹` has
  even slope at `q = 1`. So no step over `ℤ[q, q⁻¹]` is both bar-odd and normalised
  (`no_bar_odd_normalised_step`): normalising a bar-odd step requires `1/2`.
* `eq_zero_of_additive_step`: over any commutative ring, a Laurent polynomial with
  `f(q²) = 2 f(q)` is zero. So the additive step `ln q` is not a Laurent polynomial in `q`.

Ref: [leitner2026] `def:q-step`, `prop:q-step-identities`.
-/

set_option autoImplicit false

namespace QOU.Core.QStepFreedom

open QStep LaurentPolynomial

section Three

variable {R : Type*} [CommRing R]

/-- The normalised nearest-neighbour step with second-order coefficient `c`. -/
def normalisedStep (q qi c : R) : R := stepFwd q + c * (stepFwd q * stepBwd qi)

theorem normalisedStep_zero (q qi : R) : normalisedStep q qi 0 = stepFwd q := by
  simp [normalisedStep]

theorem normalisedStep_neg_one {q qi : R} (hq : q * qi = 1) :
    normalisedStep q qi (-1) = stepBwd qi := by
  simp only [normalisedStep, stepFwd, stepBwd]; linear_combination hq

/-- **The choice is one coefficient.** The value at `q = 1` of `a q + b + c q⁻¹` is `a + b + c`
and its slope there is `a − c`. Both conditions hold exactly when the coefficients are
`(1 + c, −(1 + 2c), c)`, and then the step is `Δ₊ + c Δ₊Δ₋`. -/
theorem normalised_step_iff (a b c : R) :
    (a + b + c = 0 ∧ a - c = 1) ↔
      (a = 1 + c ∧ b = -(1 + 2 * c)) := by
  constructor
  · rintro ⟨h0, h1⟩
    exact ⟨by linear_combination h1, by linear_combination h0 - h1⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨by ring, by ring⟩

theorem step_eq_normalisedStep {q qi a b c : R} (hq : q * qi = 1) (h0 : a + b + c = 0)
    (h1 : a - c = 1) : a * q + b + c * qi = normalisedStep q qi c := by
  obtain ⟨rfl, rfl⟩ := (normalised_step_iff a b c).1 ⟨h0, h1⟩
  simp only [normalisedStep, stepFwd, stepBwd]; linear_combination c * hq

/-- The step changes sign under `q ↔ q⁻¹` exactly when `(2c + 1)(q − 2 + q⁻¹) = 0`. -/
theorem normalisedStep_bar_odd_iff {q qi : R} (hq : q * qi = 1) (c : R) :
    normalisedStep qi q c = -normalisedStep q qi c ↔ (2 * c + 1) * (q - 2 + qi) = 0 := by
  simp only [normalisedStep, stepFwd, stepBwd]
  constructor <;> intro h
  · linear_combination h + 2 * c * hq
  · linear_combination h - 2 * c * hq

/-- At `2c = −1` twice the normalised step is the two-sided step `h`. -/
theorem two_mul_normalisedStep_of_half {q qi c : R} (hq : q * qi = 1) (hc : 2 * c = -1) :
    2 * normalisedStep q qi c = stepTwo q qi := by
  simp only [normalisedStep, stepFwd, stepBwd, stepTwo]
  linear_combination ((q - 1) * (1 - qi)) * hc + hq

end Three

section Laurent

/-- The slope at `q = 1` of `Σ aₙ qⁿ`, namely `Σ n aₙ`. -/
def slope {R : Type*} [CommRing R] (f : R[T;T⁻¹]) : R := f.coeff.sum fun n a => (n : R) * a

/-- **A bar-odd integral step has even slope.** -/
theorem slope_even_of_bar_odd (f : ℤ[T;T⁻¹]) (hf : ∀ n : ℤ, f.coeff (-n) = -f.coeff n) :
    Even (slope f) := by
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd _ 2 |>.trans (even_iff_two_dvd).symm]
  unfold slope Finsupp.sum
  push_cast
  refine Finset.sum_involution (fun n _ => -n) ?_ ?_ ?_ ?_
  · intro n _
    rw [hf n]; push_cast; ring_nf
    have h2 : (2 : ZMod 2) = 0 := rfl
    simp [h2]
  · intro n _ hn h
    have h' : -n = n := h
    have h0 : n = 0 := by omega
    subst h0; simp at hn
  · intro n hn
    rw [Finsupp.mem_support_iff] at hn ⊢
    rw [hf n]; exact neg_ne_zero.2 hn
  · intro n _; exact neg_neg n

/-- No Laurent polynomial over `ℤ` is both bar-odd and of slope `1` at `q = 1`. -/
theorem no_bar_odd_normalised_step :
    ¬ ∃ f : ℤ[T;T⁻¹], (∀ n : ℤ, f.coeff (-n) = -f.coeff n) ∧ slope f = 1 := by
  rintro ⟨f, hf, h1⟩
  have h := slope_even_of_bar_odd f hf
  rw [h1] at h
  exact absurd h (by decide)

/-- **The logarithmic step is not a Laurent polynomial.** If the coefficients of `f(q²)` and
`2 f(q)` agree (an additive step satisfies `f(xy) = f(x) + f(y)`, so `f(q²) = 2 f(q)`), then
`f = 0`, over any commutative ring. -/
theorem eq_zero_of_additive_step {R : Type*} [CommRing R] (f : R[T;T⁻¹])
    (hf : ∀ n : ℤ, f.coeff n = 2 * f.coeff (2 * n)) : f = 0 := by
  have hpow : ∀ (k : ℕ) (n : ℤ), f.coeff n = 2 ^ k * f.coeff (2 ^ k * n) := by
    intro k
    induction k with
    | zero => intro n; simp
    | succ k ih =>
      intro n
      rw [ih n, hf (2 ^ k * n), pow_succ, pow_succ, ← mul_assoc, ← mul_assoc]
      congr 2; ring
  refine AddMonoidAlgebra.ext (Finsupp.ext fun n => ?_)
  by_cases hn : n = 0
  · subst hn
    have h := hf 0
    rw [mul_zero] at h
    show f.coeff 0 = 0
    linear_combination -h
  · obtain ⟨k, hk⟩ : ∃ k : ℕ, (2 : ℤ) ^ k * n ∉ f.coeff.support := by
      by_contra hall
      push_neg at hall
      refine Set.infinite_of_injective_forall_mem (f := fun k : ℕ => (2 : ℤ) ^ k * n) ?_ hall
        f.coeff.support.finite_toSet
      intro a b hab
      exact pow_right_injective₀ (by norm_num) (by norm_num) (mul_right_cancel₀ hn hab)
    show f.coeff n = 0
    rw [hpow k n, Finsupp.notMem_support_iff.1 hk, mul_zero]

end Laurent

end QOU.Core.QStepFreedom
