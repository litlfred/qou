import Mathlib.Algebra.DualNumber
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.RingTheory.Artinian.Ring
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The Markov trace at `q² = −1`: a counterexample to the trace route of Wenzl's step

At `q² = −1` the rank-two Hecke algebra `H₂ = R⟨g⟩/((g − q)(g + q⁻¹))` is the dual numbers
`R[ε]/(ε²)` with `g = q + ε`, because `q⁻¹ = −q` makes the Hecke relation `(g − q)² = 0`.
The Markov trace with `τ 1 = 1`, `τ g = z` is `τ (a + b ε) = a + (z − q) b`.

* `hecke_relation`: `g = q + ε` satisfies `(g − q)(g + q⁻¹) = 0` whenever `q · q' = 1`, `q² = −1`.
* `markovTrace_one`, `markovTrace_g`: the trace is the Markov trace with parameter `z`.
* `markovTrace_eps`: the nilpotent `ε` has trace `z − q`.
* Over a nontrivial commutative ring with `z − q` a unit (over a field, `z ≠ q`): the pairing is non-degenerate (`markovTrace_nondegenerate`), so the
  trace radical is zero and the quotient is `H₂` itself, which is not semisimple
  (`not_isSemisimpleRing`). Hence a non-degenerate tracial trace on a non-semisimple algebra:
  the hypothesis "the descended trace kills nilpotents" of the trace route fails, and so does the
  conclusion of `WenzlTowerStep` from `H₁ = K` to `H₂`.
* At `z = q` the trace kills `ε`; over a field the radical is `K ε` and the quotient is `K`.

Everything holds over a commutative ring: non-degeneracy needs `z − q` to be a unit and
non-semisimplicity needs the ring to be nontrivial. Prior art in the corpus:
`TraceNondegeneracyInsufficient` (bean `qou-s7z2`, brick 4) gives the same algebra with the
abstract functional `a + bε ↦ b`; here the functional is the Markov trace of `H₂` itself, which
answers the ascent question of `qou-s7z2` negatively at `q² = −1`. Classically this is the
non-semisimple Temperley–Lieb algebra at `δ = [2] = 0` (Goodman–de la Harpe–Jones,
*Coxeter graphs and towers of algebras*, Springer MSRI Publ. 14, 1989).
-/

namespace QOU.QBeta.MarkovTraceRootOfUnity

open DualNumber TrivSqZeroExt

section Ring

variable {R : Type*} [CommRing R]

/-- The Hecke generator `g = q + ε` in the dual numbers. -/
def gen (q : R) : DualNumber R := inl q + ε

/-- At `q² = −1` (with `q' = q⁻¹`), `g = q + ε` satisfies the Hecke relation. -/
theorem hecke_relation (q q' : R) (hinv : q * q' = 1) (hsq : q * q = -1) :
    (gen q - inl q) * (gen q + inl q') = 0 := by
  have hq' : q' = -q := by
    have : q * (q' + q) = 0 := by rw [mul_add, hinv, hsq]; ring
    have h2 : q' * (q * (q' + q)) = q' + q := by
      rw [← mul_assoc, mul_comm q' q, hinv, one_mul]
    rw [this, mul_zero] at h2
    linear_combination -h2
  subst hq'
  simp only [gen, add_sub_cancel_left, TrivSqZeroExt.inl_neg]
  rw [show inl q + ε + -inl q = (ε : DualNumber R) by abel, eps_mul_eps]

/-- The Markov trace with parameter `z`: `τ (a + b ε) = a + (z − q) b`. -/
def markovTrace (q z : R) (x : DualNumber R) : R := x.fst + (z - q) * x.snd

theorem markovTrace_one (q z : R) : markovTrace q z 1 = 1 := by
  simp [markovTrace]

theorem markovTrace_g (q z : R) : markovTrace q z (gen q) = z := by
  simp [markovTrace, gen]

theorem markovTrace_eps (q z : R) : markovTrace q z ε = z - q := by
  simp [markovTrace]

theorem eps_isNilpotent : IsNilpotent (ε : DualNumber R) := ⟨2, by rw [pow_two, eps_mul_eps]⟩

theorem markovTrace_cyclic (q z : R) (x y : DualNumber R) :
    markovTrace q z (x * y) = markovTrace q z (y * x) := by rw [mul_comm]

/-- `ε` lies in the Jacobson radical: `1 + ε y` is a unit with inverse `1 − ε y`. -/
theorem eps_mem_jacobson : (ε : DualNumber R) ∈ Ring.jacobson (DualNumber R) := by
  rw [← Ideal.jacobson_bot, Ideal.mem_jacobson_bot]
  intro y
  refine ⟨⟨ε * y + 1, 1 - ε * y, ?_, ?_⟩, rfl⟩ <;>
  · ring_nf
    rw [show (ε : DualNumber R) ^ 2 = ε * ε by ring, eps_mul_eps]; ring

end Ring

section NontrivialRing

/-! Over any nontrivial commutative ring, with `z − q` a unit (over a field: `z ≠ q`). -/

variable {K : Type*} [CommRing K]

/-- If `z − q` is a unit, the pairing `(y, w) ↦ τ (y w)` is non-degenerate. -/
theorem markovTrace_nondegenerate (q z : K) (hz : IsUnit (z - q)) (y : DualNumber K)
    (hy : y ≠ 0) : ∃ w : DualNumber K, markovTrace q z (y * w) ≠ 0 := by
  by_cases ha : y.fst = 0
  · refine ⟨1, ?_⟩
    have hb : y.snd ≠ 0 := fun hb => hy (TrivSqZeroExt.ext (by simpa using ha) (by simpa using hb))
    simpa [markovTrace, ha] using fun h => hb (hz.mul_right_eq_zero.mp h)
  · refine ⟨ε, ?_⟩
    simpa [markovTrace, ha] using fun h => ha (hz.mul_right_eq_zero.mp h)

/-- The dual numbers over a nontrivial commutative ring are not semisimple. -/
theorem not_isSemisimpleRing [Nontrivial K] : ¬ IsSemisimpleRing (DualNumber K) := by
  intro h
  have h := h.jacobson_eq_bot
  have := eps_mem_jacobson (R := K)
  rw [h, Ideal.mem_bot] at this
  have h1 := congrArg TrivSqZeroExt.snd this
  simp at h1

/-- **Counterexample.** At `q² = −1` and `z − q` a unit, the rank-two Markov trace is tracial
and non-degenerate (so its radical is zero and the quotient is all of `H₂`), it does not kill the
nilpotent `ε`, and `H₂` is not semisimple. Over a field the hypothesis is `z ≠ q`
(`(sub_ne_zero.mpr h).isUnit`). -/
theorem counterexample [Nontrivial K] (q z : K) (hz : IsUnit (z - q)) :
    (∀ x y : DualNumber K, markovTrace q z (x * y) = markovTrace q z (y * x)) ∧
    (∀ y : DualNumber K, y ≠ 0 → ∃ w, markovTrace q z (y * w) ≠ 0) ∧
    IsNilpotent (ε : DualNumber K) ∧ markovTrace q z ε ≠ 0 ∧
    ¬ IsSemisimpleRing (DualNumber K) :=
  ⟨markovTrace_cyclic q z, markovTrace_nondegenerate q z hz, eps_isNilpotent,
    by rw [markovTrace_eps]; exact hz.ne_zero, not_isSemisimpleRing⟩

/-- At `z = q` the trace kills `ε`, and `ε` pairs to zero with everything: it spans the radical. -/
theorem eps_mem_radical_at_q (q : K) (w : DualNumber K) : markovTrace q q (ε * w) = 0 := by
  simp [markovTrace]

end NontrivialRing

end QOU.QBeta.MarkovTraceRootOfUnity

