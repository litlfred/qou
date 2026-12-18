import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Algebra.Ring.Pi
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Data.Fintype.Fin

/-!
# The product of two Hecke crossings is cubic, not Hecke

Backup T9 for the colour/flavour choice (bean `qou-z4wf`, option "product
sl₂ × gl₃"). Two crossings acting on different tensor factors commute, so they
generate a commutative algebra; the statements are made over a commutative
ring `R`, with `qi` a two-sided inverse of `q` so that `R` stays generic.

* `prod_crossing_cubic`: if `a` and `b` satisfy the Hecke relation
  `(σ - q)(σ + qi) = 0`, then `a * b` satisfies the cubic
  `(x - q²)(x + 1)(x - qi²) = 0`.
* `modelA`, `modelB`: in the diagonal model `Fin 3 → R`, the pair
  `a = (q, q, -qi)`, `b = (q, -qi, -qi)` satisfies the Hecke relation, and the
  product takes the three values `q², -1, qi²`.
* `no_monic_quadratic_of_three_values`: a monic quadratic cannot vanish at
  three values whose pairwise differences are units, unless the ring is
  zero. So, when `q² + 1`, `qi² + 1` and `q² - qi²` are units, the product
  crossing satisfies no monic quadratic relation, in particular not the
  Hecke relation: it is not a generator of one Hecke tower.
-/

namespace QOU.HeckeTemperleyLieb.ProductCrossing

variable {R : Type*} [CommRing R]

/-- A Hecke crossing: `(σ - q)(σ + qi) = 0`, `qi` the inverse of `q`. -/
def IsHeckeCrossing {S : Type*} [CommRing S] (q qi σ : S) : Prop := (σ - q) * (σ + qi) = 0

/-- **The product of two Hecke crossings is cubic.** -/
theorem prod_crossing_cubic (q qi a b : R) (hq : q * qi = 1)
    (ha : IsHeckeCrossing q qi a) (hb : IsHeckeCrossing q qi b) :
    (a * b - q ^ 2) * (a * b + 1) * (a * b - qi ^ 2) = 0 := by
  unfold IsHeckeCrossing at ha hb
  linear_combination
    (-b ^ 2 * (-a * b - b * q + b * qi + q ^ 2 + qi ^ 2 - 1)) * ha
    + (a * b * q ^ 2 - a * b * q * qi + a * b * qi ^ 2 - a * q ^ 2 * qi
        + a * q * qi ^ 2 + a * q - a * qi + b * q ^ 2 * qi - b * q * qi ^ 2
        - 2 * q ^ 2 * qi ^ 2 + q * qi) * hb
    + (-q * qi * (-2 * a * b + a * q - a * qi + b * q - b * qi + 2 * q * qi)) * hq

/-- **No monic quadratic vanishes at three separated values.** If
`t₁ - t₂` and `t₂ - t₃` are units and `x² + c x + d` vanishes at `t₁, t₂, t₃`,
then `R` is the zero ring. -/
theorem no_monic_quadratic_of_three_values (t₁ t₂ t₃ c d : R)
    (h12 : IsUnit (t₁ - t₂)) (h13 : IsUnit (t₁ - t₃)) (h23 : IsUnit (t₂ - t₃))
    (e₁ : t₁ ^ 2 + c * t₁ + d = 0) (e₂ : t₂ ^ 2 + c * t₂ + d = 0)
    (e₃ : t₃ ^ 2 + c * t₃ + d = 0) : (1 : R) = 0 := by
  -- (t₁ - t₂)(t₁ + t₂ + c) = 0, so t₁ + t₂ + c = 0; likewise t₁ + t₃ + c = 0.
  have k12 : (t₁ - t₂) * (t₁ + t₂ + c) = 0 := by linear_combination e₁ - e₂
  have k13 : (t₁ - t₃) * (t₁ + t₃ + c) = 0 := by linear_combination e₁ - e₃
  have s12 : t₁ + t₂ + c = 0 := (h12.mul_right_eq_zero).1 k12
  have s13 : t₁ + t₃ + c = 0 := (h13.mul_right_eq_zero).1 k13
  have z : t₂ - t₃ = 0 := by linear_combination s12 - s13
  rw [z] at h23
  exact (isUnit_zero_iff.mp h23).symm

/-- The diagonal model on `Fin 3 → R`: crossing values on the factors. -/
def modelA (q qi : R) : Fin 3 → R := ![q, q, -qi]
/-- Second factor's crossing in the diagonal model. -/
def modelB (q qi : R) : Fin 3 → R := ![q, -qi, -qi]

theorem modelA_hecke (q qi : R) :
    IsHeckeCrossing (fun _ => q) (fun _ => qi) (modelA q qi) := by
  funext i; fin_cases i <;> simp [modelA]

theorem modelB_hecke (q qi : R) :
    IsHeckeCrossing (fun _ => q) (fun _ => qi) (modelB q qi) := by
  funext i; fin_cases i <;> simp [modelB]

/-- **The product crossing is not Hecke.** In the diagonal model, if
`q * qi = 1` and the three eigenvalue gaps `q² + 1`, `q² - qi²`, `1 + qi²` are
units in a nontrivial ring, then `modelA * modelB` satisfies no monic quadratic
relation; in particular it does not satisfy `(x - q)(x + qi) = 0`. -/
theorem product_not_monic_quadratic [Nontrivial R] (q qi c d : R) (hq : q * qi = 1)
    (g1 : IsUnit (q ^ 2 + 1)) (g2 : IsUnit (q ^ 2 - qi ^ 2)) (g3 : IsUnit (1 + qi ^ 2))
    (h : let x := modelA q qi * modelB q qi; x ^ 2 + c • x + (fun _ => d) = 0) :
    False := by
  simp only at h
  have e : ∀ i : Fin 3, (modelA q qi * modelB q qi) i ^ 2
      + c * (modelA q qi * modelB q qi) i + d = 0 := by
    intro i; have := congrFun h i; simpa using this
  have e0 := e 0; have e1 := e 1; have e2 := e 2
  simp [modelA, modelB] at e0 e1 e2
  refine one_ne_zero (no_monic_quadratic_of_three_values (q * q) (-(q * qi)) (qi * qi) c d
    ?_ ?_ ?_ ?_ ?_ ?_)
  · rw [hq]; convert g1 using 1; ring
  · convert g2 using 1; ring
  · rw [hq]; convert g3.neg using 1; ring
  · linear_combination e0
  · linear_combination e1
  · linear_combination e2

/-- **The product crossing does not satisfy the Hecke relation.** The Hecke
relation `(x - q)(x + qi) = 0` is the monic quadratic with `c = qi - q`,
`d = -(q * qi)`, so `product_not_monic_quadratic` excludes it. -/
theorem product_not_hecke [Nontrivial R] (q qi : R) (hq : q * qi = 1)
    (g1 : IsUnit (q ^ 2 + 1)) (g2 : IsUnit (q ^ 2 - qi ^ 2)) (g3 : IsUnit (1 + qi ^ 2))
    (h : IsHeckeCrossing (fun _ => q) (fun _ => qi) (modelA q qi * modelB q qi)) :
    False := by
  refine product_not_monic_quadratic q qi (qi - q) (-(q * qi)) hq g1 g2 g3 ?_
  simp only
  rw [← h]
  funext i
  simp only [Pi.add_apply, Pi.pow_apply, Pi.smul_apply, Pi.mul_apply, Pi.sub_apply,
    smul_eq_mul]
  ring

end QOU.HeckeTemperleyLieb.ProductCrossing
