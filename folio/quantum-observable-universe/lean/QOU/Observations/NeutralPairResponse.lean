import QOU.Observations.MolecularOrderingSelection
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Module

/-!
# How a neutral pair answers an outside strand

Bean `qou-zf5a`. An outside strand links an electron in one sense and a proton in the other, because
their charges are opposite. The change of the Markov trace of the pair is the model's counterpart of
a polarizability. `a` and `b` are the two crossings on three strands, `σ² = h σ + 1`, and `z` is the
trace of a crossing. Strand 1 is the proton, strand 2 the electron and strand 3 the outside strand.

* `response`: for a pair with the word `σⁿ`, the trace changes by exactly
  `h² (1 + h z - z²) growth h n`. There is no term of first order in `h`.
* `response_inv`: a pair bound by a single inverse crossing does not answer at all.
* `response_pos`: for `q > 1` the change is positive, so the trace always rises.
* `square_trace`: for any set of links with charges `ε`, the trace of the square of their sum is
  `κ (∑ ε)² + (1 - κ) ∑ ε²`. `neutral_count`: between two neutral bodies it counts pairs of charged
  strands, and is therefore proportional to the product of the two numbers of strands.
-/

set_option autoImplicit false

namespace QOU.Molecular.NeutralPairResponse

open QOU.Molecular.OrderingSelection

section Exact

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A Markov trace on three strands, on the six words that span the algebra. -/
structure MarkovTrace₃ (h z : R) (a b : A) (t : A →  R) : Prop where
  linear : ∀ (r : R) (x y : A), t (r • x + y) = r * t x + t y
  one : t 1 = 1
  cyclic : ∀ x y : A, t (x * y) = t (y * x)
  sq_a : a * a = h • a + 1
  sq_b : b * b = h • b + 1
  braid : a * b * a = b * a * b
  markov_one : t b = z
  markov_a : t (a * b) = z * t a
  trace_a : t a = z

variable {h z : R} {a b : A} {t : A → R}

/-- The outside strand passes round the electron once, and round the proton once in the other sense:
`σ₂² · σ₂ σ₁⁻² σ₂⁻¹`, with `σ⁻¹ = σ - h`. -/
def neutralLoop (h : R) (a b : A) : A :=
  b * b * (b * (a - h • 1) * (a - h • 1) * (b - h • 1))

/-- The loop in the spanning words. -/
theorem neutralLoop_eq (T : MarkovTrace₃ h z a b t) :
    neutralLoop h a b = (h ^ 3) • a + ((h * (1 + h ^ 2)) • b + ((h ^ 2 * (1 + h ^ 2)) • (b * a)
      + ((-h ^ 2) • (a * b) + ((-(h * (1 + h ^ 2))) • (a * b * a) + ((1 + h ^ 2) • 1 + 0))))) := by
  have ha : (a - h • 1) * (a - h • 1) = (1 + h ^ 2) • (1 : A) - h • a := by
    simp only [sub_mul, mul_sub, T.sq_a, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  have hb : b * b * b = (1 + h ^ 2) • b + h • (1 : A) := by
    simp only [T.sq_b, add_mul, smul_mul_assoc, one_mul, smul_add]
    module
  have e : neutralLoop h a b = b * b * b * ((a - h • 1) * (a - h • 1)) * (b - h • 1) := by
    simp only [neutralLoop, mul_assoc]
  rw [e, ha, hb]
  simp only [sub_mul, mul_sub, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
    smul_add, smul_sub, ← T.braid, T.sq_b]
  module

/-- The answer of the pair without a crossing, and of the pair with one crossing. -/
theorem response_zero (T : MarkovTrace₃ h z a b t) :
    t (neutralLoop h a b) - 1 = h ^ 2 * (1 + h * z - z ^ 2) := by
  have t0 : t 0 = 0 := by simpa using T.linear (-1) 0 0
  have h1 : t (a * b * a) = z * (h * z + 1) := by
    have : t (a * a * b) = h * (z * z) + z := by
      rw [T.sq_a, add_mul, smul_mul_assoc, one_mul, T.linear, T.markov_a, T.trace_a, T.markov_one]
    rw [T.cyclic, ← mul_assoc, this]; ring
  have h2 : t (b * a) = z * z := by rw [T.cyclic, T.markov_a, T.trace_a]
  rw [neutralLoop_eq T]
  simp only [T.linear, t0, T.one, h1, h2, T.markov_a, T.trace_a, T.markov_one]
  ring

theorem response_one (T : MarkovTrace₃ h z a b t) :
    t (a * neutralLoop h a b) - z = h ^ 2 * (1 + h * z - z ^ 2) * h := by
  have t0 : t 0 = 0 := by simpa using T.linear (-1) 0 0
  have hab : t (a * a * b) = h * (z * z) + z := by
    rw [T.sq_a, add_mul, smul_mul_assoc, one_mul, T.linear, T.markov_a, T.trace_a, T.markov_one]
  have haba : t (a * (b * a)) = h * (z * z) + z := by
    rw [← mul_assoc, T.cyclic, ← mul_assoc, hab]
  have haa : t (a * a) = h * z + 1 := by
    have : a * a = h • a + (1 : A) := T.sq_a
    rw [this, T.linear, T.trace_a, T.one]
  have h3 : t (a * (a * b * a)) = h * (h * (z * z) + z) + z * z := by
    have : a * (a * b * a) = h • (a * b * a) + b * a := by
      rw [← mul_assoc, ← mul_assoc, T.sq_a, add_mul, add_mul, one_mul, smul_mul_assoc,
        smul_mul_assoc]
    rw [this, T.linear, mul_assoc, haba, T.cyclic b a, T.markov_a, T.trace_a]
  rw [neutralLoop_eq T]
  simp only [mul_add, mul_smul_comm, mul_one, mul_zero, T.linear, t0, haba, h3, haa, T.markov_a,
    T.trace_a, ← mul_assoc a a b, hab]
  ring

/-- `growth 0 = 1`, `growth 1 = h`, and the recursion of the powers of a crossing. -/
def growth (h : R) : ℕ → R
  | 0 => 1
  | 1 => h
  | n + 2 => h * growth h (n + 1) + growth h n

/-- **The answer of a neutral pair**, exact, for the word `σⁿ`. -/
theorem response (T : MarkovTrace₃ h z a b t) : ∀ n : ℕ,
    t (a ^ n * neutralLoop h a b) - t (a ^ n) = h ^ 2 * (1 + h * z - z ^ 2) * growth h n
  | 0 => by rw [pow_zero, one_mul, T.one, response_zero T, growth, mul_one]
  | 1 => by rw [pow_one, T.trace_a, response_one T, growth]
  | n + 2 => by
    have h1 := response T (n + 1)
    have h0 := response T n
    have e : a ^ (n + 2) = h • a ^ (n + 1) + a ^ n := by
      rw [pow_add, pow_two, T.sq_a, mul_add, mul_one, mul_smul_comm, ← pow_succ]
    rw [e, add_mul, smul_mul_assoc, T.linear, T.linear, growth]
    linear_combination h * h1 + h0

/-- **A pair bound by one inverse crossing does not answer.** -/
theorem response_inv (T : MarkovTrace₃ h z a b t) :
    t ((a - h • 1) * neutralLoop h a b) = t (a - h • 1) := by
  have e1 : (a - h • 1) * neutralLoop h a b =
      (-h) • neutralLoop h a b + a * neutralLoop h a b := by
    rw [sub_mul, smul_mul_assoc, one_mul]; module
  have e2 : a - h • (1 : A) = (-h) • (1 : A) + a := by module
  rw [e1, T.linear, e2, T.linear, T.one, T.trace_a]
  linear_combination response_one T - h * response_zero T

end Exact

section Sign

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q p z : R}

theorem growth_pos {h : R} (hh : 0 < h) : ∀ n : ℕ, 0 < growth h n
  | 0 => one_pos
  | 1 => hh
  | n + 2 => by
    rw [growth]
    exact add_pos (mul_pos hh (growth_pos hh (n + 1))) (growth_pos hh n)

/-- **The trace rises**, for every `q > 1` and every word `σⁿ`. -/
theorem response_pos (hq : 1 < q) (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (n : ℕ) :
    0 < (q - p) ^ 2 * (1 + (q - p) * z - z ^ 2) * growth (q - p) n := by
  have hh : 0 < q - p := by
    have q0 : 0 < q := one_pos.trans hq
    refine pos_of_mul_pos_right (a := q) ?_ q0.le
    rw [mul_sub, hqp, sub_pos]
    exact one_lt_mul_of_lt_of_le hq hq.le
  refine mul_pos (mul_pos (pow_pos hh 2) ?_) (growth_pos hh n)
  refine pos_of_mul_pos_right (a := (q ^ 2 + 1) ^ 2) ?_ (by positivity)
  have : (q ^ 2 + 1) ^ 2 * (1 + (q - p) * z - z ^ 2) = q ^ 4 + q ^ 2 + 1 := by
    linear_combination ((q - p) * (q ^ 2 + 1) - z * (q ^ 2 + 1) - q ^ 3) * hz - (q ^ 4 + q ^ 2) * hqp
  rw [this]
  positivity

end Sign

section Count

variable {R A ι κι : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The square of a sum of links.** If every link has square of trace `1` and every product of two
different links has trace `κ`, only the total charge and the number of links matter. -/
theorem square_trace [DecidableEq ι] (τ : A →+ R) (hτ : ∀ (r : R) (x : A), τ (r • x) = r * τ x)
    (S : Finset ι) (x : ι → A) (κ : R)
    (hx : ∀ i ∈ S, ∀ j ∈ S, τ (x i * x j) = if i = j then 1 else κ) (ε : ι → R) :
    τ ((∑ i ∈ S, ε i • x i) * ∑ i ∈ S, ε i • x i) =
      κ * (∑ i ∈ S, ε i) ^ 2 + (1 - κ) * ∑ i ∈ S, ε i ^ 2 := by
  have e : ∀ i ∈ S, ∀ j ∈ S, τ (ε i • x i * ε j • x j) =
      κ * (ε i * ε j) + if i = j then (1 - κ) * (ε i * ε j) else 0 := by
    intro i hi j hj
    rw [smul_mul_assoc, mul_smul_comm, hτ, hτ, hx i hi j hj]
    split_ifs <;> ring
  rw [Finset.sum_mul_sum, map_sum, pow_two, Finset.sum_mul_sum, Finset.mul_sum, Finset.mul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [map_sum, Finset.sum_congr rfl (e i hi), Finset.sum_add_distrib, ← Finset.mul_sum,
    Finset.sum_ite_eq S i, if_pos hi, pow_two]

/-- **Two neutral bodies.** The links join each strand of `S` to each strand of `S'`, with the product
of the charges, and all charges are `±1`. If `S` is neutral, only the numbers of strands matter. -/
theorem neutral_count [DecidableEq ι] [DecidableEq κι] (τ : A →+ R)
    (hτ : ∀ (r : R) (x : A), τ (r • x) = r * τ x) (S : Finset ι) (S' : Finset κι)
    (x : ι × κι → A) (κ : R)
    (hx : ∀ i ∈ S ×ˢ S', ∀ j ∈ S ×ˢ S', τ (x i * x j) = if i = j then 1 else κ)
    (ε : ι → R) (ε' : κι → R) (hε : ∀ i ∈ S, ε i ^ 2 = 1) (hε' : ∀ j ∈ S', ε' j ^ 2 = 1)
    (h0 : ∑ i ∈ S, ε i = 0) :
    τ ((∑ i ∈ S ×ˢ S', (ε i.1 * ε' i.2) • x i) * ∑ i ∈ S ×ˢ S', (ε i.1 * ε' i.2) • x i) =
      (1 - κ) * (S.card * S'.card) := by
  rw [square_trace τ hτ _ x κ hx (fun i => ε i.1 * ε' i.2)]
  have hQ : ∑ i ∈ S ×ˢ S', ε i.1 * ε' i.2 = 0 := by
    rw [Finset.sum_product, ← Finset.sum_mul_sum, h0, zero_mul]
  have : ∑ i ∈ S ×ˢ S', (ε i.1 * ε' i.2) ^ 2 = (S.card * S'.card : R) := by
    rw [Finset.sum_congr rfl (g := fun _ => (1 : R)), Finset.sum_const, Finset.card_product,
      nsmul_eq_mul, mul_one, Nat.cast_mul]
    intro i hi
    rw [Finset.mem_product] at hi
    rw [mul_pow, hε _ hi.1, hε' _ hi.2, one_mul]
  rw [this, hQ]
  ring

end Count

end QOU.Molecular.NeutralPairResponse
