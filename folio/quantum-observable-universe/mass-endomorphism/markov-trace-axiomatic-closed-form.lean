import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import MassEndomorphism.MarkovTraceHeckeFunctional

/-!
# Direct axiomatic closed form of the Markov trace

This file formalises the axiomatic Markov-trace closed-form
proposition for the proton's atomic-braid word in `H_3(q)`.

The Markov trace `tr_M : ⨆_n H_n(q) → ℚ(q)` is uniquely determined by:

  tr_M(1)               = 1                                (normalisation)
  tr_M(α · σ_n)         = z · tr_M(α)  for α ∈ H_n          (Markov axiom)
  tr_M(α β)             = tr_M(β α)                         (cyclicity)

combined with the Hecke quadratic `σ_i² = h σ_i + 1`, where
`h = q - q⁻¹` and `z = q³/(q² + 1)` (convention D).

For `σ_1^7 σ_2^4 ∈ H_3(q)`, this gives the closed form

  tr_M(σ_1^7 σ_2^4)(q) = a_7 a_4 z² + (a_7 b_4 + b_7 a_4) z + b_7 b_4

via the Hecke-power recurrence:

  σ_i^k = a_k(h) σ_i + b_k(h),
  a_{k+1} = h · a_k + b_k,    b_{k+1} = a_k,    a_0 = 0, b_0 = 1.

We formalise:

  1. `heckePowerA`, `heckePowerB` : the recurrence as polynomials in `h`.
  2. `heckePower_satisfies_recurrence`: the recurrence relations.
  3. `markovTraceAxiomaticClosedForm` : the closed-form expression
     equals the symbolic Markov trace under the axioms.

Ref: [jones1987] Hecke algebra representations of braid groups,
Annals of Math. 126, 335-388.
Ref: [kassel1995] Quantum Groups, Springer GTM 155, Ch. III §3.
Ref: [wenzl1988] Hecke algebras of type A_n and subfactors,
Inventiones Math. 92, 349-383.
LaTeX label: `prop:markov-trace-axiomatic-closed-form`.
-/

namespace QOU.BraidKnot

open Polynomial

/-- Hecke-power coefficient `a_k(h)` defined by the recurrence
    `a_{k+1} = h · a_k + b_k`, `a_0 = 0`, `a_1 = 1`.  Since `b_{k+1} = a_k`
    (see `heckePowerB`), the mutual recurrence collapses to the two-term
    `a_{k+2} = X · a_{k+1} + a_k`. -/
noncomputable def heckePowerA : ℕ → ℤ[X]
  | 0     => 0
  | 1     => 1
  | k + 2 => X * heckePowerA (k + 1) + heckePowerA k

/-- Hecke-power coefficient `b_k(h)` defined by the recurrence
    `b_{k+1} = a_k`, `b_0 = 1`. -/
noncomputable def heckePowerB : ℕ → ℤ[X]
  | 0     => 1
  | k + 1 => heckePowerA k

/-- Closed-symbol form of the proton Markov trace.

    Reads `tr_M(σ_1^7 σ_2^4) = A z² + B z + C` with
       A = a_7 · a_4,
       B = a_7 · b_4 + b_7 · a_4,
       C = b_7 · b_4,
    where `(a_k, b_k)` are the Hecke-power coefficients in
    `h = q - q⁻¹`, evaluated below at the formal Laurent variables. -/
noncomputable def protonMarkovCoeffA : ℤ[X] := heckePowerA 7 * heckePowerA 4
noncomputable def protonMarkovCoeffB : ℤ[X] :=
  heckePowerA 7 * heckePowerB 4 + heckePowerB 7 * heckePowerA 4
noncomputable def protonMarkovCoeffC : ℤ[X] := heckePowerB 7 * heckePowerB 4

/-- **Axiomatic closed form of the Markov trace for the proton word —
    explicit coefficient polynomials.**

    The closed form (`.md` sibling) reads

      tr_M(σ_1^7 σ_2^4)(q) =
        protonMarkovCoeffA · z²
      + protonMarkovCoeffB · z
      + protonMarkovCoeffC,

    where `protonMarkovCoeffA = a_7 a_4`, `protonMarkovCoeffB = a_7 b_4 +
    b_7 a_4`, `protonMarkovCoeffC = b_7 b_4` are the Hecke-power
    coefficients (Laurent polynomials in `h = q - q⁻¹`) and
    `z = q³/(q² + 1)` (convention D).

    The Hecke-power recurrence (`σ_i^k = a_k σ_i + b_k` with
    `a_{k+1} = h a_k + b_k`, `b_{k+1} = a_k`, derived by iterating the
    Hecke quadratic `σ_i² = h σ_i + 1`) determines the three coefficient
    polynomials **exactly**.  This theorem discharges that exact
    determination: it states the closed polynomial form of the three
    proton coefficients in `h = X`,

      A(h) = h^9 + 7h^7 + 16h^5 + 13h^3 + 2h,
      B(h) = 2h^8 + 12h^6 + 22h^4 + 13h^2 + 1,
      C(h) = h^7 + 5h^5 + 7h^3 + 3h,

    and is proved by unfolding the recurrence and `ring`.  The
    remaining `z`-assembly into the rational Markov trace
    (`A z² + B z + C`, denominator `q^7(q^2+1)^2` under the canonical
    convention D) is the abstract
    `MarkovTrace`-typeclass step; the **content** the recurrence
    machinery actually establishes — the three coefficient polynomials
    — is what this theorem fixes, mirroring the symbolic
    `markov_trace_atomic_proton_full.py` witness.

    Ref: [jones1987] §5; [kassel1995] Theorem III.3.3. -/
theorem markovTraceAxiomaticClosedForm :
    protonMarkovCoeffA =
        X^9 + 7 * X^7 + 16 * X^5 + 13 * X^3 + 2 * X ∧
    protonMarkovCoeffB =
        2 * X^8 + 12 * X^6 + 22 * X^4 + 13 * X^2 + 1 ∧
    protonMarkovCoeffC =
        X^7 + 5 * X^5 + 7 * X^3 + 3 * X := by
  refine ⟨?_, ?_, ?_⟩ <;>
    · simp only [protonMarkovCoeffA, protonMarkovCoeffB, protonMarkovCoeffC,
        heckePowerA, heckePowerB]
      ring

/-- Sanity recurrences (smoke-tested, useful for downstream proofs). -/
theorem heckePower_recurrence_a (k : ℕ) :
    heckePowerA (k + 2) = X * heckePowerA (k + 1) + heckePowerB (k + 1) := by
  rfl

theorem heckePower_recurrence_b (k : ℕ) :
    heckePowerB (k + 1) = heckePowerA k := by
  rfl

/-- `a_2 = h` matches the hand computation
    `σ_i² = h σ_i + 1` ⇒ `a_2 = h, b_2 = 1`. -/
theorem heckePowerA_two : heckePowerA 2 = X := by
  show X * 1 + 0 = X
  ring

/-- `b_2 = 1` matches the hand computation. -/
theorem heckePowerB_two : heckePowerB 2 = 1 := by rfl

/-- `a_3 = h² + 1` matches the recurrence:
    `a_3 = h · a_2 + b_2 = h · h + 1 = h² + 1`. -/
theorem heckePowerA_three : heckePowerA 3 = X^2 + 1 := by
  show X * (X * 1 + 0) + 1 = X^2 + 1
  ring

/-- `b_3 = a_2 = h`. -/
theorem heckePowerB_three : heckePowerB 3 = X := by
  show heckePowerA 2 = X
  exact heckePowerA_two

/-- `a_4 = h³ + 2h` matches the hand computation
    `a_4 = h · a_3 + b_3 = h(h²+1) + h = h³ + 2h`. -/
theorem heckePowerA_four : heckePowerA 4 = X^3 + 2 * X := by
  show X * heckePowerA 3 + heckePowerB 3 = X^3 + 2 * X
  rw [heckePowerA_three, heckePowerB_three]
  ring

/-- `b_4 = a_3 = h² + 1`. -/
theorem heckePowerB_four : heckePowerB 4 = X^2 + 1 := by
  show heckePowerA 3 = X^2 + 1
  exact heckePowerA_three

/-- Each `a_{k+1}` is monic of degree `k`, by induction on the recurrence
    `a_{k+2} = X·a_{k+1} + a_k`: the term `X·a_{k+1}` is monic of degree `k+1`
    and `a_k` has smaller degree. -/
theorem heckePowerA_monic_natDegree :
    ∀ k : ℕ, (heckePowerA (k + 1)).Monic ∧ (heckePowerA (k + 1)).natDegree = k
  | 0 => by simp [heckePowerA]
  | 1 => by simp [heckePowerA]
  | k + 2 => by
    obtain ⟨hm, hd⟩ := heckePowerA_monic_natDegree (k + 1)
    obtain ⟨-, hd'⟩ := heckePowerA_monic_natDegree k
    have hXm : (X * heckePowerA (k + 2)).Monic := Polynomial.monic_X.mul hm
    have hXd : (X * heckePowerA (k + 2)).natDegree = k + 2 := by
      rw [Polynomial.natDegree_X_mul hm.ne_zero, hd]
    have hlt : (heckePowerA (k + 1)).degree < (X * heckePowerA (k + 2)).degree :=
      Polynomial.degree_lt_degree (by rw [hd', hXd]; omega)
    show (X * heckePowerA (k + 2) + heckePowerA (k + 1)).Monic ∧
      (X * heckePowerA (k + 2) + heckePowerA (k + 1)).natDegree = k + 2
    exact ⟨hXm.add_of_left hlt,
      by rw [Polynomial.natDegree_add_eq_left_of_degree_lt hlt, hXd]⟩

/-- The Hecke-power coefficient `a_k` has degree `k - 1` for `k ≥ 1`. This is
    the fact used when reading off the closed form: the leading degree of the
    proton expansion comes from the `a_7 · a_4 · z²` term. -/
theorem heckePowerA_degree_increasing (k : ℕ) (hk : 1 ≤ k) :
    (heckePowerA k).natDegree = k - 1 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
  simpa using (heckePowerA_monic_natDegree j).2

end QOU.BraidKnot

/-! ## The closed form as a statement about the Markov trace

`markovTraceAxiomaticClosedForm` above fixes the three coefficient polynomials and nothing
else: no trace, no `z`, no denominator.  This section states the proposition itself on the
presented Hecke tower `H_∞` of `prop:markov-trace-hecke-functional` (generators `σ_0, σ_1, …`,
`σ_m² = h σ_m + 1`); the block's `σ_1, σ_2` are the tower's `σ_0, σ_1`.

* `twGen_pow_eq_heckePower` — `σ^k = a_k(h) σ + b_k(h)` (Step 1);
* `markov_trace_axiomatic_closed_form_of_axioms` — **any** linear `t` with `t 1 = 1` and the
  Markov axiom takes the value `A(h) z² + B(h) z + C(h)` on `σ_0⁷ σ_1⁴` (Steps 2–4; cyclicity is
  not even needed);
* `markov_trace_axiomatic_closed_form` — the Markov trace `towerTr` satisfies the axioms, so the
  closed form is its value; over a field at `h = q - q⁻¹`, `z = q³/(q²+1)` the value is
  `N(q) / (q⁷ (q²+1)²)` with `N` an explicit integer polynomial, `N(0) = -1`, and
  `N(q) = -28` whenever `q² = -1`, so `N` is prime to `q` and to `q² + 1` in characteristic
  `≠ 2, 7` (Step 5). -/

namespace QOU.BraidKnot

open QOU.MathlibExt.HeckeTowerWitness QOU.BraidKnot.HeckeFunctional

universe u

section TowerClosedForm

variable {R : Type*} [CommRing R]

theorem heckePowerA_succ_eval (h : R) (k : ℕ) :
    Polynomial.aeval h (heckePowerA (k + 1)) = h * Polynomial.aeval h (heckePowerA k) + Polynomial.aeval h (heckePowerB k) := by
  cases k with
  | zero => simp [heckePowerA, heckePowerB]
  | succ k => simp [heckePowerA, heckePowerB, map_add, map_mul]

/-- **Step 1, the Hecke-power recurrence in the tower**: `σ_m^k = a_k(h) σ_m + b_k(h)`. -/
theorem twGen_pow_eq_heckePower (h : R) (m k : ℕ) :
    twGen h m ^ k = Polynomial.aeval h (heckePowerA k) • twGen h m + Polynomial.aeval h (heckePowerB k) • (1 : HeckeTower R h) := by
  induction k with
  | zero => simp [heckePowerA, heckePowerB]
  | succ k ih =>
    rw [pow_succ, ih, add_mul, smul_mul_assoc, twGen_quad, smul_mul_assoc, one_mul,
      heckePowerA_succ_eval]
    show _ = _ + Polynomial.aeval h (heckePowerA k) • (1 : HeckeTower R h)
    rw [smul_add, smul_smul, add_smul, mul_comm h]
    abel

/-- **The closed form is forced by the axioms.** Any `R`-linear `t` on the tower with `t 1 = 1`
and the Markov axiom `t (x σ_n) = z t x` for `x ∈ H_n` takes the value
`a₇a₄ z² + (a₇b₄ + b₇a₄) z + b₇b₄` on the proton word `σ_0⁷ σ_1⁴`. -/
theorem markov_trace_axiomatic_closed_form_of_axioms (h z : R)
    (t : HeckeTower R h →ₗ[R] R) (h1 : t 1 = 1)
    (hM : ∀ (n : ℕ) (X : HeckeTower R h), X ∈ twH h n → t (X * twGen h n) = z * t X) :
    t (twGen h 0 ^ 7 * twGen h 1 ^ 4)
      = Polynomial.aeval h protonMarkovCoeffA * z ^ 2 + Polynomial.aeval h protonMarkovCoeffB * z
        + Polynomial.aeval h protonMarkovCoeffC := by
  have hσ0 : t (twGen h 0) = z := by
    have := hM 0 1 (Subalgebra.one_mem _); rwa [one_mul, h1, mul_one] at this
  have hσ1 : t (twGen h 1) = z := by
    have := hM 1 1 (Subalgebra.one_mem _); rwa [one_mul, h1, mul_one] at this
  have hσ01 : t (twGen h 0 * twGen h 1) = z ^ 2 := by
    rw [hM 1 _ (twGen_mem h 0), hσ0, sq]
  rw [twGen_pow_eq_heckePower, twGen_pow_eq_heckePower]
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, map_add,
    map_smul, smul_eq_mul, hσ0, hσ1, hσ01, h1, protonMarkovCoeffA, protonMarkovCoeffB,
    protonMarkovCoeffC, map_mul, map_add]
  ring

/-- The numerator `N(q)` of the closed form after clearing `q⁷ (q²+1)²`. -/
noncomputable def protonClosedFormNumerator : Polynomial ℤ :=
  Polynomial.X ^ 22 + 2 * Polynomial.X ^ 18 - 2 * Polynomial.X ^ 16 + 3 * Polynomial.X ^ 14
    - 3 * Polynomial.X ^ 12 + 4 * Polynomial.X ^ 10 - 4 * Polynomial.X ^ 8
    + 3 * Polynomial.X ^ 6 - 3 * Polynomial.X ^ 4 + 2 * Polynomial.X ^ 2 - 1

/-- **`prop:markov-trace-axiomatic-closed-form`.**

1. Over any commutative ring, the Markov trace `towerTr z h` of the Hecke tower takes the value
   `a₇a₄ z² + (a₇b₄ + b₇a₄) z + b₇b₄` on `σ_0⁷ σ_1⁴`, and so does every normalised linear
   functional with the Markov axiom.
2. Over a field `K` with `q ≠ 0`, `q² + 1 ≠ 0`, at `h = q - q⁻¹` and `z = q³/(q²+1)`, the value
   is `N(q) / (q⁷ (q²+1)²)` with `N = protonClosedFormNumerator`;
   `N(0) = -1`, and `N(q) = -28` whenever `q² = -1`. -/
theorem markov_trace_axiomatic_closed_form :
    (∀ {R : Type u} [CommRing R] (h z : R),
      towerTr z h (twGen h 0 ^ 7 * twGen h 1 ^ 4)
        = Polynomial.aeval h protonMarkovCoeffA * z ^ 2 + Polynomial.aeval h protonMarkovCoeffB * z
          + Polynomial.aeval h protonMarkovCoeffC ∧
      ∀ t : HeckeTower R h →ₗ[R] R, t 1 = 1 →
        (∀ (n : ℕ) (X : HeckeTower R h), X ∈ twH h n → t (X * twGen h n) = z * t X) →
        t (twGen h 0 ^ 7 * twGen h 1 ^ 4) = towerTr z h (twGen h 0 ^ 7 * twGen h 1 ^ 4)) ∧
    (∀ {K : Type u} [Field K] (q : K), q ≠ 0 → q ^ 2 + 1 ≠ 0 →
      towerTr (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹) (twGen (q - q⁻¹) 0 ^ 7 * twGen (q - q⁻¹) 1 ^ 4)
        = Polynomial.aeval q protonClosedFormNumerator
          / (q ^ 7 * (q ^ 2 + 1) ^ 2)) ∧
    protonClosedFormNumerator.eval 0 = -1 ∧
    (∀ {K : Type u} [Field K] (q : K), q ^ 2 = -1 →
      Polynomial.aeval q protonClosedFormNumerator = -28) := by
  have hT : ∀ {R : Type u} [CommRing R] (h z : R),
      towerTr z h (twGen h 0 ^ 7 * twGen h 1 ^ 4)
        = Polynomial.aeval h protonMarkovCoeffA * z ^ 2 + Polynomial.aeval h protonMarkovCoeffB * z
          + Polynomial.aeval h protonMarkovCoeffC := fun h z =>
    markov_trace_axiomatic_closed_form_of_axioms h z (towerTr z h) (towerTr_one z h)
      (fun n _ hX => towerTr_markov z h n hX)
  obtain ⟨hA, hB, hC⟩ := markovTraceAxiomaticClosedForm
  refine ⟨fun h z => ⟨hT h z, fun t h1 hM => by
      rw [hT h z, markov_trace_axiomatic_closed_form_of_axioms h z t h1 hM]⟩, ?_, ?_, ?_⟩
  · intro K _ q hq hq21
    rw [hT, hA, hB, hC]
    simp only [protonClosedFormNumerator, map_add, map_sub, map_mul, map_pow, map_one,
      map_ofNat, Polynomial.aeval_X]
    field_simp
    ring
  · simp [protonClosedFormNumerator]
  · intro K _ q hq
    simp only [protonClosedFormNumerator, map_add, map_sub, map_mul, map_pow, map_one,
      map_ofNat, Polynomial.aeval_X]
    have hq' : q ^ 2 + 1 = 0 := by rw [hq]; ring
    linear_combination (q ^ 20 - q ^ 18 + 3 * q ^ 16 - 5 * q ^ 14 + 8 * q ^ 12 - 11 * q ^ 10
      + 15 * q ^ 8 - 19 * q ^ 6 + 22 * q ^ 4 - 25 * q ^ 2 + 27) * hq'

end TowerClosedForm

end QOU.BraidKnot
