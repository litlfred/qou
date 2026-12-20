import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.HeckeAugmentationFiltrationBorromean`

The `h`-adic (augmentation, Vassiliev) filtration on a Hecke-type algebra, and where the
Borromean braid `(σ₀ σ₁⁻¹)³` sits in it. Everything is division-free: a (noncommutative) ring `A`
with an element `h` commuting with the two generators, or an algebra `A` over a commutative
ring `R` with `h : R`. No field, no order (except one ordered-ring corollary), no analytic
import, no fitted parameter.

Filtration: `F^k = h^k · A`. At `h = 0` the quadratic relation `σ² = 1 + h σ` becomes `σ² = 1`,
so `A / hA` is the symmetric-group quotient, where every pure braid is `1` (the closure falls
apart into an unlink).

## Results

1. `commutator_sub_one_mem_filtration` (general, any number of strands): if `a = 1 + h^j x` and
   `b = 1 + h^k y` have right inverses `a'`, `b'`, then
   `a b a' b' - 1 = h^(j+k) · (x y - y x) a' b'`. This is the induction step of
   "the `k`-th lower-central-series term of a group of `h`-unipotent units lies in `1 + h^k A`".
   With Stanford's theorem (an `n`-strand Brunnian braid lies in the `(n-1)`-st lower central
   series term of the pure braid group; cited, not formalised here) it gives
   `β - 1 ∈ h^(n-1) A` for every `n`-strand Brunnian braid `β`.
2. `hecke_generator_right_inverse`: `σ (σ - h) = 1`, so `σ - h` is `σ⁻¹`.
3. `borromean_cube_expansion`: for `a, b` with `a² = 1 + h a`, `b² = 1 + h b`, `b a b = a b a`,
   `(a (b - h))³ = 1 + h² (a b - b a) + h³ (b - a) + h⁴ (a b - 1) - h⁵ a`.
   So `β_Bor - 1 ∈ F²`, with degree-2 symbol `a b - b a` (the two 3-cycles with opposite signs;
   the coefficient `±1` is Milnor's triple linking number), and the `h⁰` and `h¹` parts (the
   symmetric-group part and the pairwise linking numbers) vanish.
4. `borromean_trace_expansion`: for every additive, `R`-homogeneous `τ : A → R` with `τ a = τ b` and
   `τ (a b) = τ (b a)`: `τ β_Bor = τ 1 + h⁴ (τ (a b) - τ 1) - h⁵ τ a`. The degree-2 and
   degree-3 symbols are killed by any such functional; the first contribution is at `h⁴`.
5. `borromean_markov_trace` / `borromean_markov_trace_cleared`: with `τ 1 = 1`, `τ a = τ b = z`,
   `τ (a b) = z²`: `τ β_Bor = 1 + h⁴ (z² - h z - 1)`, and if `(4 + h²) · z (z - h) = 1` (the
   repo's Markov parameter, `z (z - h) = [2]⁻²`) then `(4 + h²)(τ β_Bor - 1) = -h⁴ (3 + h²)`,
   i.e. the closed form `1 - h⁴ [3] / [2]²` used in `QOU.MassTheory.ProtonTwelveOrigin.trMBor`.
6. `brunnian_three_cumulant`: the connected (Möbius) cumulant of a split-multiplicative link
   invariant on a three-component Brunnian link is `W - u³`: the background enters with
   coefficient `1`, not `6`. With item 5: the connected Markov trace of the Borromean braid is
   `h⁴ (z² - h z - 1)`, of filtration degree exactly `4`.
7. `factorial_eq_two_pow_sub_two_iff`: `n! = 2^n - 2` holds exactly for `n = 2, 3`. The two
   readings of the `6` in the proton offset `-12 = -2·6` (order of `S₃` versus the number of
   proper non-empty sublinks) agree at three strands and separate at four (`24` versus `14`).
8. `borromean_observable_augmentation`: if `t = 1 + h⁴ s` and `c = 6 + h d` then
   `t c - 6 = h (d + h³ s c)`: the observable `F = t · c` is congruent to `6` modulo `h`, so
   subtracting `F(1) = 6` is subtracting the filtration-degree-0 part of `F`.

Relation to `QOU.MassTheory.MilnorOrderLawGeneral` / `MilnorExactCoefficient`: those files
bound the order of the trace deficit through a tower of *ring* commutators and record that the
Hecke image of the actual *group* word was not formalised. Items 1 and 3 here are that image:
the group-commutator step with its exact quotient, and the three-strand word itself.

-- Ref: [stanford1999] Brunnian braids and some of their generalizations
-- Ref: [milnor1954] Link groups
-- Ref: [jones1987] Hecke algebra representations of braid groups and link polynomials
-- Ref: [habegger-lin1990] The classification of links up to link-homotopy
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeAugmentationFiltrationBorromean

section Ring

variable {A : Type*} [Ring A]

/-- Core of the commutator step, with the two filtration factors `P`, `Q` as plain elements. -/
private lemma commutator_core (P Q x y a' b' : A)
    (e1 : x * Q = Q * x) (e2 : y * P = P * y) (e3 : Q * P = P * Q)
    (haa : (1 + P * x) * a' = 1) (hbb : (1 + Q * y) * b' = 1) :
    (1 + P * x) * (1 + Q * y) * a' * b' - 1 = P * Q * ((x * y - y * x) * a' * b') := by
  linear_combination (norm := noncomm_ring)
    (P * e1 * y - Q * e2 * x - e3 * (y * x)) * (a' * b') + (1 + Q * y) * haa * b' + hbb

/-- **Commutators raise the filtration degree additively.** If `a = 1 + h^j x` and
`b = 1 + h^k y` (with `h` commuting with `x` and `y`) have right inverses `a'` and `b'`, then
`a b a' b' - 1 = h^(j+k) · (x y - y x) a' b'`. -/
theorem commutator_sub_one_mem_filtration (h x y a' b' : A) (j k : ℕ)
    (hx : Commute h x) (hy : Commute h y)
    (haa : (1 + h ^ j * x) * a' = 1) (hbb : (1 + h ^ k * y) * b' = 1) :
    (1 + h ^ j * x) * (1 + h ^ k * y) * a' * b' - 1 =
      h ^ (j + k) * ((x * y - y * x) * a' * b') := by
  rw [pow_add]
  exact commutator_core (h ^ j) (h ^ k) x y a' b'
    ((hx.pow_left k).eq.symm) ((hy.pow_left j).eq.symm)
    (((Commute.refl h).pow_pow k j).eq) haa hbb

/-- `σ (σ - h) = 1`: under the quadratic relation `σ² = 1 + h σ`, `σ - h` is `σ⁻¹`. -/
theorem hecke_generator_right_inverse (h b : A) (hcb : b * h = h * b)
    (hb : b * b = 1 + h * b) : b * (b - h) = 1 := by
  linear_combination (norm := noncomm_ring) hb - hcb

/-- The square of `σ₀ σ₁⁻¹ = a (b - h)` in normal form. -/
private lemma hecke_word_sq (h a b : A)
    (hca : a * h = h * a) (hcb : b * h = h * b)
    (ha : a * a = 1 + h * a) (hbr : b * a * b = a * b * a) :
    (a * b - a * h) * (a * b - a * h) =
      b * a - h * b - h * h * a * b + h * h + h * h * h * a := by
  linear_combination (norm := noncomm_ring)
    (a * hbr) + (ha * (b * a)) + (-1) * (a * b * hca) + (-1) * (a * hcb * a) + (-1) * (hca *
      (a * b)) + (hca * (a * h)) + (-1) * (hca * (b * a)) + (-1) * (h * ha * b) + (h * a *
      hca) + (h * hca * a) + (h * h * ha)

/-- The cube of `σ₀ σ₁⁻¹ = a (b - h)` in normal form (one more factor on the square). -/
private lemma hecke_word_cube (h a b : A)
    (hca : a * h = h * a) (hcb : b * h = h * b)
    (ha : a * a = 1 + h * a) (hb : b * b = 1 + h * b) (hbr : b * a * b = a * b * a) :
    (a * b - a * h) * (b * a - h * b - h * h * a * b + h * h + h * h * h * a) =
      1 + h * h * a * b - h * h * b * a - h * h * h * a + h * h * h * b
        + h * h * h * h * a * b - h * h * h * h - h * h * h * h * h * a := by
  linear_combination (norm := noncomm_ring)
    (a * hb * a) + (ha) + (-1) * (a * hcb * b) + (a * hcb * h) + (-1) * (a * hcb * (h * a *
      b)) + (a * hcb * (h * h * a)) + (-1) * (hca * (b * b)) + (hca * (b * h)) + (-1) * (hca
      * (b * h * a * b)) + (hca * (b * h * h * a)) + (hca * (h * b)) + (-1) * (hca * (h *
      h)) + (hca * (h * h * a * b)) + (-1) * (hca * (h * h * h * a)) + (-1) * (h * a * hb) +
      (h * a * hcb) + (-1) * (h * a * hcb * (a * b)) + (h * a * hcb * (h * a)) + (h * hca *
      b) + (-1) * (h * hca * (b * a * b)) + (h * hca * (b * h * a)) + (-1) * (h * hca * h) +
      (h * hca * (h * a * b)) + (-1) * (h * hca * (h * h * a)) + (-1) * (h * h * a * hbr) +
      (-1) * (h * h * ha * (b * a)) + (h * h * a * hcb * a) + (-1) * (h * h * hca) + (h * h
      * hca * (a * b)) + (h * h * hca * (b * a)) + (-1) * (h * h * hca * (h * a)) + (h * h *
      h * ha * b) + (-1) * (h * h * h * hca * a) + (-1) * (h * h * h * h * ha)

/-- **The Borromean braid in the `h`-adic filtration.** In any ring with two elements `a`, `b`
satisfying the braid relation and the quadratic relations `a² = 1 + h a`, `b² = 1 + h b`
(with `h` commuting with `a` and `b`),
`(σ₀ σ₁⁻¹)³ = 1 + h² (a b - b a) + h³ (b - a) + h⁴ (a b - 1) - h⁵ a`. -/
theorem borromean_cube_expansion (h a b : A)
    (hca : a * h = h * a) (hcb : b * h = h * b)
    (ha : a * a = 1 + h * a) (hb : b * b = 1 + h * b) (hbr : b * a * b = a * b * a) :
    (a * (b - h)) ^ 3 =
      1 + h ^ 2 * (a * b - b * a) + h ^ 3 * (b - a) + h ^ 4 * (a * b - 1) - h ^ 5 * a := by
  have e2 := hecke_word_sq h a b hca hcb ha hbr
  have e3 := hecke_word_cube h a b hca hcb ha hb hbr
  have hsplit : (a * (b - h)) ^ 3 =
      (a * b - a * h) * ((a * b - a * h) * (a * b - a * h)) := by noncomm_ring
  rw [hsplit, e2, e3]
  noncomm_ring

/-- **`β_Bor - 1` lies in filtration degree 2**, with an explicit quotient whose `h⁰` part is
the antisymmetric 3-cycle element `a b - b a`. -/
theorem borromean_cube_sub_one_mem_filtration_two (h a b : A)
    (hca : a * h = h * a) (hcb : b * h = h * b)
    (ha : a * a = 1 + h * a) (hb : b * b = 1 + h * b) (hbr : b * a * b = a * b * a) :
    (a * (b - h)) ^ 3 - 1 =
      h ^ 2 * ((a * b - b * a) + h * (b - a) + h ^ 2 * (a * b - 1) - h ^ 3 * a) := by
  rw [borromean_cube_expansion h a b hca hcb ha hb hbr]
  noncomm_ring

end Ring

section Algebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Any symmetric linear functional sees the Borromean braid first at `h⁴`.** For an
`R`-algebra `A`, `h : R`, generators `a, b` as above and an additive, `R`-homogeneous
`τ : A → R` with `τ a = τ b` and `τ (a b) = τ (b a)`:
`τ ((σ₀ σ₁⁻¹)³) = τ 1 + h⁴ (τ (a b) - τ 1) - h⁵ τ a`. -/
theorem borromean_trace_expansion (h : R) (a b : A)
    (ha : a * a = 1 + h • a) (hb : b * b = 1 + h • b) (hbr : b * a * b = a * b * a)
    (τ : A → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y) (hsmul : ∀ (r : R) x, τ (r • x) = r * τ x)
    (hτab : τ a = τ b) (hτsym : τ (a * b) = τ (b * a)) :
    τ ((a * (b - h • (1 : A))) ^ 3) = τ 1 + h ^ 4 * (τ (a * b) - τ 1) - h ^ 5 * τ a := by
  have hsm : ∀ x : A, h • x = algebraMap R A h * x := fun x => Algebra.smul_def h x
  have hexp := borromean_cube_expansion (algebraMap R A h) a b
    (Algebra.commutes h a).symm (Algebra.commutes h b).symm
    (by rw [ha, hsm]) (by rw [hb, hsm]) hbr
  have hone : h • (1 : A) = algebraMap R A h := by rw [hsm, mul_one]
  have hneg : ∀ x, τ (-x) = -τ x := fun x => by
    have := hsmul (-1) x; simpa using this
  have hsub : ∀ x y, τ (x - y) = τ x - τ y := fun x y => by
    rw [sub_eq_add_neg, hadd, hneg, sub_eq_add_neg]
  rw [hone, hexp]
  simp only [← map_pow, ← Algebra.smul_def, hadd, hsub, hsmul]
  rw [hτsym, hτab]
  ring

/-- **Markov-type trace of the Borromean braid**: with `τ 1 = 1`, `τ a = τ b = z` and
`τ (a b) = τ (b a) = z²`, `τ ((σ₀ σ₁⁻¹)³) = 1 + h⁴ (z² - h z - 1)`. -/
theorem borromean_markov_trace (h z : R) (a b : A)
    (ha : a * a = 1 + h • a) (hb : b * b = 1 + h • b) (hbr : b * a * b = a * b * a)
    (τ : A → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y) (hsmul : ∀ (r : R) x, τ (r • x) = r * τ x)
    (hτ1 : τ 1 = 1) (hτa : τ a = z) (hτb : τ b = z)
    (hτab : τ (a * b) = z ^ 2) (hτba : τ (b * a) = z ^ 2) :
    τ ((a * (b - h • (1 : A))) ^ 3) = 1 + h ^ 4 * (z ^ 2 - h * z - 1) := by
  rw [borromean_trace_expansion h a b ha hb hbr τ hadd hsmul (by rw [hτa, hτb]) (by rw [hτab, hτba]),
    hτ1, hτab, hτa]
  ring

/-- **Cleared closed form at the Jones–Markov parameter.** If `(4 + h²) · z (z - h) = 1`
(that is `z (z - h) = [2]⁻²` with `[2]² = 4 + h²`), then
`(4 + h²) (τ β_Bor - 1) = -h⁴ (3 + h²)`: the connected trace is `-h⁴ [3] / [2]²`. -/
theorem borromean_markov_trace_cleared (h z : R) (a b : A)
    (ha : a * a = 1 + h • a) (hb : b * b = 1 + h • b) (hbr : b * a * b = a * b * a)
    (τ : A → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y) (hsmul : ∀ (r : R) x, τ (r • x) = r * τ x)
    (hτ1 : τ 1 = 1) (hτa : τ a = z) (hτb : τ b = z)
    (hτab : τ (a * b) = z ^ 2) (hτba : τ (b * a) = z ^ 2)
    (hz : (4 + h ^ 2) * (z * (z - h)) = 1) :
    (4 + h ^ 2) * (τ ((a * (b - h • (1 : A))) ^ 3) - 1) = -(h ^ 4 * (3 + h ^ 2)) := by
  rw [borromean_markov_trace h z a b ha hb hbr τ hadd hsmul hτ1 hτa hτb hτab hτba]
  linear_combination h ^ 4 * hz

end Algebra

section Cumulant

variable {R : Type*} [CommRing R]

/-- Connected (Möbius) cumulant of a link invariant on a three-component link: the sum over the
five set partitions of the components with weights `+1` (one block), `-1` (three partitions of
type `2 + 1`) and `+2` (three singletons). -/
def cumulantThree (w123 w12 w13 w23 w1 w2 w3 : R) : R :=
  w123 - w12 * w3 - w13 * w2 - w23 * w1 + 2 * (w1 * w2 * w3)

/-- On a split union `L₁₂ ⊔ L₃` of a split-multiplicative invariant the cumulant vanishes. -/
theorem cumulantThree_split (w12 w1 w2 w3 : R) :
    cumulantThree (w12 * w3) w12 (w1 * w3) (w2 * w3) w1 w2 w3 = 0 := by
  unfold cumulantThree; ring

/-- **Brunnian cumulant.** If every proper sublink is an unlink (value `u` per component), the
connected cumulant is `W - u³`: the disconnected background enters with coefficient `1`. -/
theorem brunnian_three_cumulant (w u : R) :
    cumulantThree w (u * u) (u * u) (u * u) u u u = w - u ^ 3 := by
  unfold cumulantThree; ring

/-- **`F ≡ 6` modulo `h`.** If the trace factor is `t = 1 + h⁴ s` and the normaliser is
`c = 6 + h d`, then `t c - 6 = h (d + h³ s c)`. -/
theorem borromean_observable_augmentation (h s d t c : R)
    (ht : t = 1 + h ^ 4 * s) (hc : c = 6 + h * d) :
    t * c - 6 = h * (d + h ^ 3 * s * c) := by
  rw [ht]; linear_combination hc

end Cumulant

/-- `2^n < n!` for `n ≥ 4`. -/
private lemma two_pow_lt_factorial : ∀ n : ℕ, 4 ≤ n → 2 ^ n < n.factorial
  | 0, h | 1, h | 2, h | 3, h => by omega
  | 4, _ => by decide
  | n + 5, _ => by
    have ih := two_pow_lt_factorial (n + 4) (by omega)
    rw [Nat.factorial_succ, pow_succ]
    nlinarith [Nat.zero_le n]

/-- **Arity separation of the two readings of `6`.** `n! = 2^n - 2` exactly when `n = 2` or
`n = 3`: the order of the symmetric group and the number of proper non-empty sublinks agree at
three strands (and at two), and nowhere else. -/
theorem factorial_eq_two_pow_sub_two_iff (n : ℕ) :
    n.factorial = 2 ^ n - 2 ↔ n = 2 ∨ n = 3 := by
  constructor
  · intro hn
    rcases Nat.lt_or_ge n 4 with h4 | h4
    · interval_cases n
      · exact absurd hn (by decide)
      · exact absurd hn (by decide)
      · exact Or.inl rfl
      · exact Or.inr rfl
    · have hlt := two_pow_lt_factorial n h4
      have hle : 2 ^ n - 2 ≤ 2 ^ n := Nat.sub_le _ _
      rw [← hn] at hle
      exact absurd hlt (not_lt.mpr hle)
  · rintro (rfl | rfl) <;> decide

/-- The two readings at four strands: `4! = 24` and `2⁴ - 2 = 14`. -/
theorem readings_separate_at_four : Nat.factorial 4 = 24 ∧ 2 ^ 4 - 2 = 14 := by decide

end QOU.BraidsAndKnots.HeckeAugmentationFiltrationBorromean
