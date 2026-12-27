import Mathlib.Tactic

/-!
# QOU.Nuclear.PairClosure27 — the 27-channel pair-closure strength as a hypothesis class

Beans `qou-r6r0` (pairing). Reading, not derived. Generic commutative ring with an invertible
parameter `q : Rˣ`, no measured value.

In flavour SU(3) the NN spin-singlet channel lies in the `27` of `8 ⊗ 8`. Its quantum dimension
(Weyl formula) is `[3]²[6]/[2]`, classically `27`. Over a commutative ring the quantum integer is
the Laurent polynomial `[n] = Σ_{i<n} qⁱ q⁻⁽ⁿ⁻¹⁻ⁱ⁾`, and the division by `[2]` is cleared.

* `qInt_mul_sub` (proved): `[n]·(q − q⁻¹) = qⁿ − q⁻ⁿ`, the usual definition with the denominator cleared.
* `dimq27_eq` (proved): `[2]·dimq27 = [3]²[6]`, where `dimq27 = (q² + 1 + q⁻²)²(q⁴ + 1 + q⁻⁴)`
  is the closed Laurent form; so `dimq27 = [3]²[6]/[2]` wherever `[2]` is invertible.
* `dimq27_one` (proved): at `q = 1` the closed form is `27`.
* `PairClosure27` (hypothesis class, **no instance**): the pair strength `G` over `A` nucleons equals
  `dimq27 · ε / A` (stated as `G·A = dimq27·ε`). This is the conjectural content; nothing in the corpus
  proves it, and the probe (`computations/probes/pairing_strand_scale/`) shows it matches the needed level
  only, not the A-dependence.
* `pair_gap_of_closure` (proved, conditional): seniority gap with the denominators cleared,
  `2A·(G·Ω/2) = dimq27·ε·Ω`, i.e. `A·(G·Ω) = dimq27·ε·Ω`.
The class carries the hypothesis `G·A = dimq27·ε`, not the gap; the gap is derived from it.
-/

namespace QOU.Nuclear.PairClosure27

variable {R : Type*} [CommRing R]

/-- quantum integer `[n]_q = Σ_{i<n} qⁱ (q⁻¹)^(n-1-i)` (the Laurent form of `(qⁿ − q⁻ⁿ)/(q − q⁻¹)`). -/
def qInt (q : Rˣ) (n : ℕ) : R :=
  ∑ i ∈ Finset.range n, (q : R) ^ i * ((q⁻¹ : Rˣ) : R) ^ (n - 1 - i)

/-- the cleared-denominator definition: `[n]·(q − q⁻¹) = qⁿ − q⁻ⁿ`. -/
theorem qInt_mul_sub (q : Rˣ) (n : ℕ) :
    qInt q n * ((q : R) - ((q⁻¹ : Rˣ) : R)) = (q : R) ^ n - ((q⁻¹ : Rˣ) : R) ^ n := by
  unfold qInt
  exact geom_sum₂_mul _ _ n

/-- closed Laurent form of the quantum dimension of the `27`. -/
def dimq27 (q : Rˣ) : R :=
  ((q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2) ^ 2 * ((q : R) ^ 4 + 1 + ((q⁻¹ : Rˣ) : R) ^ 4)

/-- `[2]·dimq27 = [3]²[6]`: the Weyl formula `[3]²[6]/[2]` with the division cleared. -/
theorem dimq27_eq (q : Rˣ) : qInt q 2 * dimq27 q = qInt q 3 ^ 2 * qInt q 6 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  set u : R := ((q⁻¹ : Rˣ) : R) with hu
  set x : R := (q : R) with hx
  unfold qInt dimq27
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, ← hu, ← hx]
  norm_num
  linear_combination
    (-2 * x ^ 7 - 4 * x ^ 6 * u - 6 * x ^ 5 * u ^ 2 - 2 * x ^ 5 - 7 * x ^ 4 * u ^ 3 - 4 * x ^ 4 * u
      - 7 * x ^ 3 * u ^ 4 - 5 * x ^ 3 * u ^ 2 - 2 * x ^ 3 - 6 * x ^ 2 * u ^ 5 - 5 * x ^ 2 * u ^ 3
      - 3 * x ^ 2 * u - 4 * x * u ^ 6 - 4 * x * u ^ 4 - 3 * x * u ^ 2 - x - 2 * u ^ 7 - 2 * u ^ 5
      - 2 * u ^ 3 - u) * hq

theorem dimq27_one : dimq27 (1 : Rˣ) = 27 := by
  unfold dimq27; norm_num

/-- Hypothesis class (the Reading), no instance: the pair strength `G` times `A` equals
`dimq27 · ε`. -/
class PairClosure27 (q : Rˣ) (ε G A : R) : Prop where
  strength : G * A = dimq27 q * ε

/-- seniority gap derived from the hypothesis (not assumed), denominators cleared:
`A·(G·Ω) = dimq27·ε·Ω`. -/
theorem pair_gap_of_closure {q : Rˣ} {ε G A Ω : R} [PairClosure27 q ε G A] :
    A * (G * Ω) = dimq27 q * ε * Ω := by
  have h := PairClosure27.strength (q := q) (ε := ε) (G := G) (A := A)
  linear_combination Ω * h

end QOU.Nuclear.PairClosure27
