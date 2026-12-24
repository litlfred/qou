import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# No positive Markov trace on `H₃(q)` gives a chirality expectation between `y_D` and `1`

`QBetaChiralityReduction.lean` reduces the Q_β functional `ε` on `Δ_S` to one number, the
chirality expectation `τ(J) = y₃ − y₁₁₁` of the block-weighted trace
`τ = y₃·χ₍₃₎ + y₂₁·χ₍₂,₁₎ + y₁₁₁·χ₍₁³₎`. This file asks which values a **Markov** trace
(Ocneanu parameter `z`) can give that number, and answers it completely on `H₃`.

The Markov equations are the three used in `MarkovTraceTLUniqueness.lean`
(`tr 1 = 1`, `tr σ₀ = z`, `tr σ₀σ₁ = z²` against the `H₃(q)` character table), with `q⁻¹`
carried as `qi`, `q·qi = 1`.

## Results

* `markov_tauJ_affine` (generic commutative ring): `(q² + 1)·(y₃ − y₁₁₁) = 2qz + 1 − q²`.
  The chirality expectation of a Markov trace is affine in `z`. Only two of the three
  Markov equations are used.
* `markov_y21_closed`, `markov_y111_closed`: the closed forms
  `(q⁴+q²+1)·y₂₁ = −q(z − q)(qz + 1)` and
  `(q²+1)(q⁴+q²+1)·y₁₁₁ = q²(z − q)((q²+1)z − q³)`.
* `positive_markov_tauJ_dichotomy` (ordered field, `0 < q`): if the trace is positive on the
  two blocks that can go negative (`0 ≤ y₂₁`, `0 ≤ y₁₁₁`), then either `τ(J) = 1` (the
  trivial character, `z = q`) or `(q²+1)²·τ(J) ≤ q⁴ + 1`, i.e. `τ(J) ≤ y_D`, the
  convention-D value. Every value strictly between `y_D` and `1` needs a negative
  `y₁₁₁` (for `z_D < z < q`) or a negative `y₂₁` (for `z > q`).

## Scope

This is a statement about Markov traces only. A block-weighted trace that is not Markov can
give any `τ(J)` in `[−1, 1]`; such a trace is not fixed by `z` and its weight is a free choice.
No measured value enters any statement here. The comparison with the value Q_β would need is
in `docs/audits/2026-12-03-y3-markov-positivity-gap.md`, outside the proofs.
-/

namespace QOU.Confinement.QBetaChiralityMarkovGap

section Ring

variable {R : Type*} [CommRing R]

/-- **The chirality expectation of a Markov trace is affine in `z`.** -/
theorem markov_tauJ_affine (q qi z y₃ y₂₁ y₁₁₁ : R)
    (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₁₁ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₁₁ = z) :
    (q ^ 2 + 1) * (y₃ - y₁₁₁) = 2 * q * z + 1 - q ^ 2 := by
  linear_combination -(q ^ 2 - 1) * hnorm + 2 * q * hsigma + 2 * (y₂₁ + y₁₁₁) * hqi

/-- Closed form of the standard-block weight of a Markov trace. -/
theorem markov_y21_closed (q qi z y₃ y₂₁ y₁₁₁ : R)
    (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₁₁ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₁₁ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₁₁ = z ^ 2) :
    (q ^ 4 + q ^ 2 + 1) * y₂₁ = -(q * (z - q) * (q * z + 1)) := by
  linear_combination q ^ 2 * hnorm + q * (q ^ 2 - 1) * hsigma - q ^ 2 * hsigmasigma
    + (y₂₁ * q ^ 2 - y₂₁ + y₁₁₁ * q ^ 2 + y₁₁₁ * q * qi) * hqi

/-- Closed form of the sign-block weight of a Markov trace. -/
theorem markov_y111_closed (q qi z y₃ y₂₁ y₁₁₁ : R)
    (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₁₁ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₁₁ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₁₁ = z ^ 2) :
    (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * y₁₁₁ = q ^ 2 * (z - q) * ((q ^ 2 + 1) * z - q ^ 3) := by
  linear_combination q ^ 6 * hnorm - q ^ 3 * (2 * q ^ 2 + 1) * hsigma
    + q ^ 2 * (q ^ 2 + 1) * hsigmasigma
    + (-2 * y₂₁ * q ^ 4 - y₂₁ * q ^ 2 - 2 * y₁₁₁ * q ^ 4 - y₁₁₁ * q ^ 3 * qi
        - 2 * y₁₁₁ * q ^ 2 - y₁₁₁ * q * qi - y₁₁₁) * hqi

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Positive Markov traces on `H₃` miss the open interval `(y_D, 1)`.**

For a normalised Markov trace with `0 < q`, `0 ≤ y₂₁` and `0 ≤ y₁₁₁`, the chirality
expectation `τ(J) = y₃ − y₁₁₁` is either exactly `1` (the trivial character) or at most the
convention-D value `y_D = (q⁴+1)/(q²+1)²`. -/
theorem positive_markov_tauJ_dichotomy (q qi z y₃ y₂₁ y₁₁₁ : K)
    (hq : 0 < q)
    (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₁₁ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₁₁ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₁₁ = z ^ 2)
    (h21 : 0 ≤ y₂₁) (h111 : 0 ≤ y₁₁₁) :
    y₃ - y₁₁₁ = 1 ∨ (q ^ 2 + 1) ^ 2 * (y₃ - y₁₁₁) ≤ q ^ 4 + 1 := by
  have hA := markov_tauJ_affine q qi z y₃ y₂₁ y₁₁₁ hqi hnorm hsigma
  have hB := markov_y21_closed q qi z y₃ y₂₁ y₁₁₁ hqi hnorm hsigma hsigmasigma
  have hC := markov_y111_closed q qi z y₃ y₂₁ y₁₁₁ hqi hnorm hsigma hsigmasigma
  have hq2 : 0 < q ^ 2 + 1 := by positivity
  rcases le_or_gt ((q ^ 2 + 1) * z) (q ^ 3) with hz | hz
  · -- `z ≤ z_D`: the affine law gives `τ(J) ≤ y_D`.
    right
    nlinarith [hA, hz, hq2, hq]
  · -- `z > z_D`: positivity of `y₁₁₁` forces `z ≥ q`, positivity of `y₂₁` forces `z ≤ q`.
    left
    have hpos : 0 < (q ^ 2 + 1) * z - q ^ 3 := by linarith
    have hD : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
    have hzq_ge : q ≤ z := by
      by_contra hlt
      push_neg at hlt
      have h1 : q ^ 2 * (z - q) * ((q ^ 2 + 1) * z - q ^ 3) < 0 := by
        have : q ^ 2 * (z - q) < 0 := mul_neg_of_pos_of_neg (by positivity) (by linarith)
        exact mul_neg_of_neg_of_pos this hpos
      have h2 : 0 ≤ (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * y₁₁₁ := by positivity
      linarith
    have hz0 : 0 < z := lt_of_lt_of_le hq hzq_ge
    have hzq_le : z ≤ q := by
      by_contra hlt
      push_neg at hlt
      have h1 : 0 < q * (z - q) * (q * z + 1) := by
        have : 0 < q * (z - q) := mul_pos hq (by linarith)
        exact mul_pos this (by positivity)
      have h2 : 0 ≤ (q ^ 4 + q ^ 2 + 1) * y₂₁ := by positivity
      linarith
    have hzq : z = q := le_antisymm hzq_le hzq_ge
    rw [hzq] at hA
    have : (q ^ 2 + 1) * (y₃ - y₁₁₁) = (q ^ 2 + 1) * 1 := by linear_combination hA
    exact mul_left_cancel₀ hq2.ne' this

end Ordered

end QOU.Confinement.QBetaChiralityMarkovGap
