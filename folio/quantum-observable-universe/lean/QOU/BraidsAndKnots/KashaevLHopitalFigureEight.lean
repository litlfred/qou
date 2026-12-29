import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# The Kashaev invariant of `4₁` as an L'Hôpital value at a zero of the quantum dimension

Owner, 2026-12-07: "Murakami–Murakami show that the Kashaev invariant is exactly that limit,
which is L'Hôpital in q. --> lean prove".

Write `q = s²`. The unknot's unnormalised `N`-coloured invariant is, up to the unit `s^{N−1}`,
`D(s) = Σ_{j<N} s^{2j} = s^{N−1}[N]_q`. At `s^N = −1` (so `q^N = 1`, `q ≠ 1`, e.g.
`s = e^{πi/N}`, `q = e^{2πi/N}`) it vanishes, so the unnormalised invariant `P = D·J` of any knot
vanishes there too, and the normalised value `J` is a `0/0` quotient.

1. **L'Hôpital at the zero** (`lhopital_at_quantum_dimension_zero`, any commutative ring, formal
   derivative): for every polynomial `J`, `P(s) = 0`, `D'(s)` is a unit (a simple zero:
   `D'(s)(s² − 1) = 2N s^{2N−1}`), and `J(s) = P'(s)/D'(s)`. This is the algebraic content of the
   Murakami–Murakami normalisation (Acta Math. 186 (2001)): the Kashaev invariant is the
   normalised coloured Jones value at the root of unity, i.e. the L'Hôpital ratio of the
   unnormalised invariants of the knot and of the unknot.
2. **The `4₁` value** (`figureEight_cyclotomic_eq_kashaev`, any commutative ring, `q⁻¹` a
   witness): on the cyclotomic form of the coloured Jones polynomial of `4₁`,
   `J_N(4₁) = Σ_{k<N} Π_{j=1}^{k} {N+j}{N−j}`, `{m} = s^m − s^{−m}` (Habiro; Masbaum,
   Algebr. Geom. Topol. 3 (2003); proved from the diagram as `eval_cj_figureEight` in
   `QOU/MassTheory/TwistKnotColouredJonesExamples.lean`, in another normal form), the condition `s^N = −1` turns each
   factor into `(1 − q^j)(1 − q^{−j})`, which is Kashaev's state sum
   `⟨4₁⟩_N = Σ_{k<N} Π_{j=1}^{k} |1 − ω^j|²` (`one_sub_mul_one_sub_inv_eq_normSq` on the unit
   circle).

The Murakami–Murakami theorem is proved for every braid in
`MathlibExt/KashaevJones/KashaevInvariant.lean` (`openInv_kashaev_eq_jones`), and the quotient of
derivatives for every braid in `MathlibExt/KashaevJones/LHopital.lean` (`kashaev_lhopital`). No
measured value appears.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.KashaevLHopitalFigureEight

open Finset

/-! ## 1. L'Hôpital at a zero of the quantum dimension (formal derivative, any commutative ring) -/

section LHopital

open Polynomial

variable {R : Type*} [CommRing R]

/-- `D = Σ_{j<N} X^{2j} = s^{N−1}[N]_{s²}` (as a polynomial in `s`), the unknot's unnormalised
invariant up to a unit. -/
noncomputable def qdim (N : ℕ) : R[X] := ∑ j ∈ range N, X ^ (2 * j)

theorem qdim_mul (N : ℕ) : (qdim N : R[X]) * (X ^ 2 - 1) = X ^ (2 * N) - 1 := by
  unfold qdim
  have := geom_sum_mul ((X : R[X]) ^ 2) N
  simp only [← pow_mul] at this
  exact this

theorem qdim_eval_mul (N : ℕ) (s : R) : (qdim N).eval s * (s ^ 2 - 1) = s ^ (2 * N) - 1 := by
  have h := congrArg (eval s) (qdim_mul (R := R) N)
  simpa using h

theorem qdim_eval_eq_zero {N : ℕ} {s : R} (hsN : s ^ N = -1) (hs1 : IsUnit (s ^ 2 - 1)) :
    (qdim N).eval s = 0 := by
  have h := qdim_eval_mul N s
  rw [pow_mul', hsN] at h
  norm_num at h
  exact (hs1.mul_left_eq_zero).mp h

/-- **Simple zero:** `D'(s)(s² − 1) = 2N s^{2N−1}` at `s^N = −1`. -/
theorem deriv_qdim_mul {N : ℕ} {s : R} (hsN : s ^ N = -1) (hs1 : IsUnit (s ^ 2 - 1)) :
    (derivative (qdim N)).eval s * (s ^ 2 - 1) = (2 * N : R) * s ^ (2 * N - 1) := by
  have h := congrArg (fun p => (derivative p).eval s) (qdim_mul (R := R) N)
  simp only [derivative_mul, derivative_sub, derivative_X_pow, derivative_one, eval_add,
    eval_mul, eval_sub, eval_pow, eval_X, eval_C, eval_one, sub_zero] at h
  rw [qdim_eval_eq_zero hsN hs1] at h
  push_cast at h
  linear_combination h

/-- `D'(s)` is a unit when `2N` is (so in characteristic zero, or prime to `2N`). -/
theorem deriv_qdim_isUnit {N : ℕ} (hN : 0 < N) {s : R} (hsN : s ^ N = -1)
    (hs1 : IsUnit (s ^ 2 - 1)) (h2N : IsUnit (2 * N : R)) :
    IsUnit ((derivative (qdim N)).eval s) := by
  have hs : IsUnit s := by
    refine IsUnit.of_mul_eq_one (a := s) (-s ^ (N - 1)) ?_
    rw [mul_neg, ← pow_succ', Nat.sub_add_cancel hN, hsN, neg_neg]
  have h : IsUnit ((derivative (qdim N)).eval s * (s ^ 2 - 1)) := by
    rw [deriv_qdim_mul hsN hs1]; exact h2N.mul (hs.pow _)
  exact isUnit_of_mul_isUnit_left h

/-- **L'Hôpital at the zero of the quantum dimension.** For any polynomial `J` and a point `s`
with `s^N = −1` and `s² − 1`, `2N` units: the unnormalised invariant `P = D·J` vanishes at `s`,
`P'(s) = D'(s)·J(s)`, `D'(s)` is a unit, and the normalised value is the derivative ratio
`J(s) = P'(s)/D'(s)`. A Laurent `J` is reduced to this case by a unit power of `s`. -/
theorem lhopital_at_quantum_dimension_zero {N : ℕ} (hN : 0 < N) {s : R} (hsN : s ^ N = -1)
    (hs1 : IsUnit (s ^ 2 - 1)) (h2N : IsUnit (2 * N : R)) (J : R[X]) :
    (qdim N * J).eval s = 0 ∧ IsUnit ((derivative (qdim N)).eval s) ∧
      J.eval s = (derivative (qdim N * J)).eval s * Ring.inverse ((derivative (qdim N)).eval s) := by
  have hD0 := qdim_eval_eq_zero hsN hs1
  have hD' := deriv_qdim_isUnit hN hsN hs1 h2N
  refine ⟨by rw [eval_mul, hD0, zero_mul], hD', ?_⟩
  rw [derivative_mul, eval_add, eval_mul, eval_mul, hD0, zero_mul, add_zero, mul_comm,
    ← mul_assoc, Ring.inverse_mul_cancel _ hD', one_mul]

end LHopital

/-! ## 2. The `4₁` value: the cyclotomic form at `s^N = −1` is Kashaev's state sum -/

section Ring

variable {R : Type*} [CommRing R]

/-- `{m} = s^m − s^{−m}`, with `s⁻¹` carried as `si`. -/
def br (s si : R) (m : ℕ) : R := s ^ m - si ^ m

/-- The cyclotomic form of the `N`-coloured Jones polynomial of `4₁` (Habiro; Masbaum 2003;
cited): `Σ_{k<N} Π_{j=1}^{k} {N + j}{N − j}`. -/
def figureEightCyclotomic (s si : R) (N : ℕ) : R :=
  ∑ k ∈ range N, ∏ j ∈ range k, br s si (N + (j + 1)) * br s si (N - (j + 1))

/-- Kashaev's state sum in `q`, `q⁻¹`: `Σ_{k<N} Π_{j=1}^{k} (1 − q^j)(1 − q^{−j})`. -/
def kashaevFigureEight (q qi : R) (N : ℕ) : R :=
  ∑ k ∈ range N, ∏ j ∈ range k, (1 - q ^ (j + 1)) * (1 - qi ^ (j + 1))

/-- One factor: at `s^N = −1`, `{N + m}{N − m} = (1 − q^m)(1 − q^{−m})` for `m ≤ N`. -/
theorem factor_eq {s si : R} (hs : s * si = 1) {N m : ℕ} (hm : m ≤ N) (hsN : s ^ N = -1) :
    br s si (N + m) * br s si (N - m) = (1 - (s ^ 2) ^ m) * (1 - (si ^ 2) ^ m) := by
  have hsiN : si ^ N = -1 := by
    have h : s ^ N * si ^ N = 1 := by rw [← mul_pow, hs, one_pow]
    rw [hsN] at h; linear_combination -h
  have hm1 : s ^ m * si ^ m = 1 := by rw [← mul_pow, hs, one_pow]
  have ha : s ^ (N - m) * s ^ m = -1 := by rw [← pow_add, Nat.sub_add_cancel hm, hsN]
  have hb : si ^ (N - m) * si ^ m = -1 := by rw [← pow_add, Nat.sub_add_cancel hm, hsiN]
  have ha' : s ^ (N - m) = -si ^ m := by linear_combination si ^ m * ha - s ^ (N - m) * hm1
  have hb' : si ^ (N - m) = -s ^ m := by linear_combination s ^ m * hb - si ^ (N - m) * hm1
  unfold br
  rw [pow_add, pow_add, hsN, hsiN, ha', hb', ← pow_mul, ← pow_mul, mul_comm 2 m, pow_mul, pow_mul]
  linear_combination (1 - s ^ m * si ^ m) * hm1

/-- **The `4₁` value.** At `s^N = −1` the cyclotomic form equals Kashaev's state sum in `q = s²`. -/
theorem figureEight_cyclotomic_eq_kashaev {s si : R} (hs : s * si = 1) (N : ℕ) (hsN : s ^ N = -1) :
    figureEightCyclotomic s si N = kashaevFigureEight (s ^ 2) (si ^ 2) N := by
  unfold figureEightCyclotomic kashaevFigureEight
  refine sum_congr rfl fun k hk => prod_congr rfl fun j hj => ?_
  have hjN : j + 1 ≤ N := by
    have := mem_range.mp hk; have := mem_range.mp hj; omega
  exact factor_eq hs hjN hsN

end Ring

/-- On the unit circle, `(1 − ω^j)(1 − ω^{−j}) = |1 − ω^j|²`. -/
theorem one_sub_mul_one_sub_inv_eq_normSq {ω : ℂ} (hω : Complex.normSq ω = 1) (j : ℕ) :
    (1 - ω ^ j) * (1 - ω⁻¹ ^ j) = (Complex.normSq (1 - ω ^ j) : ℂ) := by
  have hconj : (starRingEnd ℂ) ω = ω⁻¹ := by
    rw [Complex.inv_def, hω]; simp
  have h : (1 : ℂ) - ω⁻¹ ^ j = (starRingEnd ℂ) (1 - ω ^ j) := by
    rw [← hconj, map_sub, map_one, map_pow]
  rw [h, Complex.mul_conj]

end QOU.BraidsAndKnots.KashaevLHopitalFigureEight
