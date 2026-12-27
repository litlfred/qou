/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The masses that the mass definition gives to the lepton words

The mass of a braid class (`def:mass-identity`) is its framing-corrected Markov trace. The charged
lepton of generation `g` is the class of `σ₀^{2g}` (named choice N5). This file computes the three
masses from these two inputs and nothing else.

`p` is the inverse of `q`. A two-strand operator is `a + b e`, with the cup-cap `e`, `e² = δ e`,
`δ = q + p`, and the crossing is `σ = q - e`. Its closure is `a δ² + b δ`.

* `closure_crossing_pow`: the closure of `σⁿ` is `qⁿ (q² + 1 + p²) + (-p)ⁿ`.
* `leptonMass_eq`: the mass of generation `g` is `(q² + 1 + p²) p^{2g} + p^{6g}`, up to the factor
  `δ²`, which is the same for all generations.
* `mass_product`: `m₁ m₃ - m₂² = (q² + 1 + p²) p¹² (1 - p⁴)²`, over every commutative ring.
* `muon_sq_le`: hence `m₂² ≤ m₁ m₃` in an ordered ring, for every `q`.
* `leptonMass_succ_lt`, `leptonMass_lt_succ`: the masses fall with `g` when `p < 1` and rise when
  `1 < p`; `leptonMass_one`: they are all equal at `q = 1`.
* `ladder_sq_le`: the same inequality for every ladder in which each generation repeats one step
  with nonnegative eigenvalues in a nonnegative state.

No measured value is used.
-/

set_option autoImplicit false

namespace QOU.MassTheory.ThirdLepton

section Ring

variable {R : Type*} [CommRing R]

/-- The pair `(a, b)` stands for the two-strand operator `a + b e`. Right multiplication by the
crossing `q - e`, with `e² = (q + p) e`. -/
def mulCrossing (q p : R) (x : R × R) : R × R := (q * x.1, q * x.2 - x.1 - (q + p) * x.2)

/-- The closure of `a + b e`: two loops for the identity, one for the cup-cap. -/
def closure (q p : R) (x : R × R) : R := x.1 * (q + p) ^ 2 + x.2 * (q + p)

/-- The operator `σⁿ`. -/
def crossingPow (q p : R) (n : ℕ) : R × R := (mulCrossing q p)^[n] (1, 0)

/-- The framing-corrected closure of `σ₀^{2g}`; the framing factor is `q^{-2w}` with writhe
`w = 2g`. -/
def leptonMass (q p : R) (g : ℕ) : R := p ^ (4 * g) * closure q p (crossingPow q p (2 * g))

theorem closure_crossing_pow {q p : R} (hq : q * p = 1) (n : ℕ) :
    closure q p (crossingPow q p n) = q ^ n * (q ^ 2 + 1 + p ^ 2) + (-p) ^ n := by
  have key : (crossingPow q p n).1 = q ^ n ∧
      (crossingPow q p n).2 * (q + p) = (-p) ^ n - q ^ n := by
    induction n with
    | zero => simp [crossingPow]
    | succ n ih =>
      obtain ⟨h1, h2⟩ := ih
      rw [crossingPow] at h1 h2 ⊢
      rw [Function.iterate_succ_apply']
      constructor
      · simp only [mulCrossing]; rw [h1]; ring
      · simp only [mulCrossing]; rw [h1]; linear_combination (-p) * h2
  rw [closure, key.1, key.2]
  linear_combination 2 * q ^ n * hq

/-- **The mass of generation `g`.** -/
theorem leptonMass_eq {q p : R} (hq : q * p = 1) (g : ℕ) :
    leptonMass q p g = (q ^ 2 + 1 + p ^ 2) * p ^ (2 * g) + p ^ (6 * g) := by
  have h : p ^ (2 * g) * q ^ (2 * g) = 1 := by rw [← mul_pow, mul_comm, hq, one_pow]
  have e : p ^ (4 * g) = p ^ (2 * g) * p ^ (2 * g) := by rw [← pow_add]; congr 1; ring
  have e' : p ^ (6 * g) = p ^ (4 * g) * p ^ (2 * g) := by rw [← pow_add]; congr 1; ring
  rw [leptonMass, closure_crossing_pow hq, (even_two_mul g).neg_pow, e', e]
  linear_combination p ^ (2 * g) * (q ^ 2 + 1 + p ^ 2) * h

/-- The third mass, cleared of denominators. -/
theorem leptonMass_three {q p : R} (hq : q * p = 1) :
    q ^ 18 * leptonMass q p 3 = (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) := by
  have h : ∀ n, q ^ n * p ^ n = 1 := fun n => by rw [← mul_pow, hq, one_pow]
  rw [leptonMass_eq hq]
  linear_combination q ^ 12 * (q ^ 2 + 1) * h 6 + q ^ 10 * h 8 + h 18

/-- **The defect of the three masses is a square times the triplet dimension.** -/
theorem mass_product {q p : R} (hq : q * p = 1) :
    leptonMass q p 1 * leptonMass q p 3 - leptonMass q p 2 ^ 2 =
      (q ^ 2 + 1 + p ^ 2) * p ^ 12 * (1 - p ^ 4) ^ 2 := by
  simp only [leptonMass_eq hq]; ring

/-- At `q = 1` all generations have the same mass. -/
theorem leptonMass_one (g : ℕ) : leptonMass (1 : R) 1 g = 4 := by
  rw [leptonMass_eq (by ring)]; norm_num

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The square of the second mass is at most the product of the first and the third**, for every
`q`. -/
theorem muon_sq_le {q p : R} (hq : q * p = 1) :
    leptonMass q p 2 ^ 2 ≤ leptonMass q p 1 * leptonMass q p 3 := by
  have := mass_product hq
  have h : 0 ≤ (q ^ 2 + 1 + p ^ 2) * p ^ 12 * (1 - p ^ 4) ^ 2 := by positivity
  linarith

/-- For `0 < p < 1`, that is `q > 1`, each generation is lighter than the one before. -/
theorem leptonMass_succ_lt {q p : R} (hq : q * p = 1) (hp : 0 < p) (hp1 : p < 1) (g : ℕ) :
    leptonMass q p (g + 1) < leptonMass q p g := by
  rw [leptonMass_eq hq, leptonMass_eq hq]
  have a : p ^ (2 * (g + 1)) < p ^ (2 * g) := pow_lt_pow_right_of_lt_one₀ hp hp1 (by omega)
  have b : p ^ (6 * (g + 1)) < p ^ (6 * g) := pow_lt_pow_right_of_lt_one₀ hp hp1 (by omega)
  have t : 0 < q ^ 2 + 1 + p ^ 2 := by positivity
  have := mul_lt_mul_of_pos_left a t
  linarith

/-- For `1 < p`, that is `0 < q < 1`, each generation is heavier than the one before. -/
theorem leptonMass_lt_succ {q p : R} (hq : q * p = 1) (hp1 : 1 < p) (g : ℕ) :
    leptonMass q p g < leptonMass q p (g + 1) := by
  rw [leptonMass_eq hq, leptonMass_eq hq]
  have a : p ^ (2 * g) < p ^ (2 * (g + 1)) := pow_lt_pow_right₀ hp1 (by omega)
  have b : p ^ (6 * g) < p ^ (6 * (g + 1)) := pow_lt_pow_right₀ hp1 (by omega)
  have t : 0 < q ^ 2 + 1 + p ^ 2 := by positivity
  have := mul_lt_mul_of_pos_left a t
  linarith

/-- **The same inequality for every ladder with a repeated step.** If generation `g` has mass
`Σ cᵢ hᵢ^g` with `cᵢ, hᵢ ≥ 0`, then `m₂² ≤ m₁ m₃`. -/
theorem ladder_sq_le {ι : Type*} (s : Finset ι) (c h : ι → R) (hc : ∀ i ∈ s, 0 ≤ c i)
    (hh : ∀ i ∈ s, 0 ≤ h i) :
    (∑ i ∈ s, c i * h i ^ 2) ^ 2 ≤ (∑ i ∈ s, c i * h i ^ 1) * ∑ i ∈ s, c i * h i ^ 3 :=
  Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul s
    (fun i hi => mul_nonneg (hc i hi) (pow_nonneg (hh i hi) 1))
    (fun i hi => mul_nonneg (hc i hi) (pow_nonneg (hh i hi) 3)) (fun i _ => by ring)

end Ordered

end QOU.MassTheory.ThirdLepton
