import QOU.Nuclear.GibbsVertexState
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The vertex factor is not the Hilbert series of `Sym(V₂)`

Bean `qou-a026`, on `conj:hilbert-series-vertex-weight`: the one-sided weak-vertex weight, as a
series in the hyperbolic coordinate `o`, has the coefficients `(-1)ⁿ [n+1]_q`, that is, it is
`1/(1 + h + o²)` with `h = q - q⁻¹`.

The paper defines the weight in `def:vertex-factor`: on each leg the uniform weight `1/2` divided
by the Gibbs weight. For `u` legs up and `d` legs down it is `((1+o)^u (1-o)^d)⁻¹`.

* `coeff_one_vertexFactor`: as a series in `o`, the coefficient of `o` is the integer `d - u`.
* `coeff_vertexFactor_pair`: for the one-sided pair the coefficients are `(-1)ⁿ (n+1)`.
* `conjecture_forces_integer`, `conjecture_forces_one`: the conjectured first coefficient `-[2]`
  makes `[2]` an integer, and `(q-1)² = 0` for the pair.
* `values_agree_only_at_one`: the values, with `o = h/[2]` inserted, agree for the pair only if
  `q² = 1`.
* `den_factor`, `no_value_at_root`: `1 + h + o²` vanishes at the roots of `q³ + q² + q = 1`, where
  the vertex factor is defined.
* `not_finite_expression`: no polynomial in `q`, divided by powers of `2`, `q`, `[2]`, `[3]`, `[4]`
  and `[5]`, equals the conjectured weight. So no finite sum of traces with these denominators does.
* `quantum_integer_pos`: at a positive root all quantum integers are invertible, so further
  quantum-integer denominators do not help.

Everything is over a commutative ring, without fractions; inverses enter as elements with their
defining equation.

Ref: [leitner2026] docs/audits/2026-12-27-vertex-factor-hilbert-series.md
-/

set_option autoImplicit false

namespace QOU.Nuclear.VertexFactorNotHilbertSeries

open PowerSeries QOU.Nuclear.GibbsVertexState

section Series

variable {R : Type*} [CommRing R]

/-- The first two coefficients of `(1 + X)^u`. -/
theorem coeff_one_add_pow (a : R) (u : ℕ) :
    coeff 0 ((1 + C a * X : PowerSeries R) ^ u) = 1 ∧
      coeff 1 ((1 + C a * X : PowerSeries R) ^ u) = u * a := by
  induction u with
  | zero => simp [coeff_one]
  | succ u ih =>
    have e : (1 + C a * X : PowerSeries R) ^ (u + 1)
        = (1 + C a * X) ^ u + C a * ((1 + C a * X) ^ u * X) := by ring
    refine ⟨?_, ?_⟩
    · rw [e]; simp
    · rw [e, map_add, ih.2, coeff_C_mul, show (1 : ℕ) = 0 + 1 from rfl, coeff_succ_mul_X, ih.1]
      push_cast; ring

/-- The coefficient of `o` in the vertex factor with `u` legs up and `d` legs down is `d - u`. -/
theorem coeff_one_vertexFactor (u d : ℕ) (w : PowerSeries R)
    (hw : w * ((1 + C 1 * X) ^ u * (1 + C (-1) * X) ^ d) = 1) :
    coeff 1 w = (d : R) - u := by
  obtain ⟨a0, a1⟩ := coeff_one_add_pow (1 : R) u
  obtain ⟨b0, b1⟩ := coeff_one_add_pow (-1 : R) d
  have h0 := congrArg (coeff 0) hw
  have h1 := congrArg (coeff 1) hw
  rw [coeff_mul, Finset.HasAntidiagonal.antidiagonal_zero, Finset.sum_singleton] at h0
  have p0 : coeff 0 ((1 + C (1 : R) * X) ^ u * (1 + C (-1) * X) ^ d) = 1 := by
    rw [coeff_mul, Finset.HasAntidiagonal.antidiagonal_zero, Finset.sum_singleton, a0, b0, one_mul]
  have hs : Finset.antidiagonal 1 = {((0 : ℕ), 1), (1, 0)} := rfl
  have p1 : coeff 1 ((1 + C (1 : R) * X) ^ u * (1 + C (-1) * X) ^ d) = (u : R) - d := by
    rw [coeff_mul, hs, Finset.sum_pair (by simp), a0, a1, b0, b1]; ring
  rw [p0, mul_one, coeff_one, if_pos rfl] at h0
  rw [coeff_mul, hs, Finset.sum_pair (by simp), p0, p1, h0, coeff_one, if_neg one_ne_zero] at h1
  linear_combination h1

/-- For the one-sided pair (both legs up) all coefficients are `(-1)ⁿ (n+1)`. -/
theorem coeff_vertexFactor_pair (w : PowerSeries R) (hw : w * (1 + X) ^ 2 = 1) (n : ℕ) :
    coeff n w = (-1) ^ n * (n + 1) := by
  have e : w + (2 : PowerSeries R) * (w * X) + w * X * X = 1 := by linear_combination hw
  have two : ∀ (f : PowerSeries R) (k : ℕ), coeff k (2 * f) = 2 * coeff k f := by
    intro f k; rw [two_mul, map_add, two_mul]
  have h0 : coeff 0 w = 1 := by
    have := congrArg (coeff 0) e
    simpa [two] using this
  have h1 : coeff 1 w = -2 := by
    have := congrArg (coeff 1) e
    rw [map_add, map_add, two, coeff_succ_mul_X 0, coeff_succ_mul_X 0, coeff_zero_mul_X, h0,
      coeff_one, if_neg one_ne_zero] at this
    linear_combination this
  have step : ∀ k, coeff (k + 2) w = -2 * coeff (k + 1) w - coeff k w := by
    intro k
    have := congrArg (coeff (k + 2)) e
    rw [map_add, map_add, two, show k + 2 = (k + 1) + 1 from rfl, coeff_succ_mul_X,
      coeff_succ_mul_X, coeff_succ_mul_X, coeff_one, if_neg (Nat.succ_ne_zero _)] at this
    linear_combination this
  induction n using Nat.twoStepInduction with
  | zero => simpa using h0
  | one => rw [h1]; push_cast; ring
  | more k ih1 ih2 => rw [step, ih1, ih2]; push_cast; ring

/-- If the conjectured first coefficient `-[2]_q` is that of the vertex factor, then `[2]_q` is the
integer `u - d`. -/
theorem conjecture_forces_integer (q qi : R) (u d : ℕ) (w : PowerSeries R)
    (hw : w * ((1 + C 1 * X) ^ u * (1 + C (-1) * X) ^ d) = 1)
    (hc : coeff 1 w = -(q + qi)) : q + qi = (u : R) - d := by
  rw [coeff_one_vertexFactor u d w hw] at hc
  linear_combination hc

/-- For the one-sided pair the conjecture forces `(q - 1)² = 0`. -/
theorem conjecture_forces_one (q qi : R) (hq : q * qi = 1) (w : PowerSeries R)
    (hw : w * (1 + X) ^ 2 = 1) (hc : coeff 1 w = -(q + qi)) : (q - 1) ^ 2 = 0 := by
  rw [coeff_vertexFactor_pair w hw 1] at hc
  push_cast at hc
  linear_combination q * hc - hq

end Series

section Values

variable {R : Type*} [CommRing R]

/-- The denominator `1 + h + o²` of the conjectured weight. -/
def den (q qi o : R) : R := 1 + (q - qi) + o ^ 2

/-- **The values.** Let `w` be the vertex factor of the one-sided pair: `w` times the Gibbs weight of
two legs up is the uniform weight `t2²`. If `w` is also `1/(1 + h + o²)`, then `q² = 1`. -/
theorem values_agree_only_at_one [IsDomain R] (q qi si o t2 w : R) (hq : q * qi = 1)
    (h2 : 2 * t2 = 1) (hsi : (q + qi) * si = 1) (ho : o * (q + qi) = q - qi)
    (hw : w * gibbsUp q qi si ^ 2 = t2 ^ 2) (hc : w * den q qi o = 1) : q ^ 2 = 1 := by
  have g := two_gibbsUp q qi si o hsi ho
  have hw' : w * (1 + o) ^ 2 = 1 := by
    rw [← g]; linear_combination 4 * hw + (2 * t2 + 1) * h2
  have d : den q qi o = (1 + o) ^ 2 := by
    linear_combination (-(den q qi o)) * hw' + (1 + o) ^ 2 * hc
  unfold den at d
  have e : (q - 1) ^ 2 * (q ^ 2 - 1) = 0 := by
    linear_combination q ^ 2 * (q + qi) * d + 2 * q ^ 2 * ho + (q * qi + 1 - 2 * q) * hq
  rcases mul_eq_zero.mp e with h | h
  · have : q - 1 = 0 := (pow_eq_zero_iff two_ne_zero).mp h
    linear_combination (q + 1) * this
  · linear_combination h

/-- The denominator, cleared: `q (q²+1)² (1 + h + o²)` is a product of two cubics. -/
theorem den_factor (q qi o : R) (hq : q * qi = 1) (ho : o * (q ^ 2 + 1) = q ^ 2 - 1) :
    q * (q ^ 2 + 1) ^ 2 * den q qi o
      = (q ^ 3 + q ^ 2 - q + 1) * (q ^ 3 + q ^ 2 + q - 1) := by
  unfold den
  linear_combination q * (o * (q ^ 2 + 1) + (q ^ 2 - 1)) * ho - (q ^ 2 + 1) ^ 2 * hq

/-- **No value.** At a root of `q³ + q² + q = 1` with `q` and `q² + 1` invertible, no `w` satisfies
`w (1 + h + o²) = 1`. The vertex factor is defined there as soon as `2` is invertible. -/
theorem no_value_at_root [Nontrivial R] (q qi ui o w : R) (hq : q * qi = 1)
    (hu : (q ^ 2 + 1) * ui = 1) (ho : o * (q ^ 2 + 1) = q ^ 2 - 1)
    (root : q ^ 3 + q ^ 2 + q = 1) : w * den q qi o ≠ 1 := by
  intro hc
  have f := den_factor q qi o hq ho
  have z : q * (q ^ 2 + 1) ^ 2 * den q qi o = 0 := by
    rw [f]; linear_combination (q ^ 3 + q ^ 2 - q + 1) * root
  have k : q * (q ^ 2 + 1) ^ 2 * (qi * ui ^ 2) = 1 := by
    calc _ = (q * qi) * ((q ^ 2 + 1) * ui) ^ 2 := by ring
      _ = 1 := by rw [hq, hu]; ring
  apply one_ne_zero (α := R)
  linear_combination (-1) * hc + w * (qi * ui ^ 2) * z - w * den q qi o * k

/-- **No finite expression.** Suppose the conjectured weight were a polynomial in `q` over a
product of powers of `2`, `q`, `q² + 1` and the polynomials of `[3]`, `[4]/[2]` and `[5]`. Clearing
denominators with `den_factor` would give the identity below, and there is none. -/
theorem not_finite_expression (a b c d e f : ℕ) (P : Polynomial ℤ) :
    P * ((Polynomial.X ^ 3 + Polynomial.X ^ 2 - Polynomial.X + 1)
        * (Polynomial.X ^ 3 + Polynomial.X ^ 2 + Polynomial.X - 1))
      ≠ 2 ^ a * Polynomial.X ^ b * (Polynomial.X ^ 2 + 1) ^ c
        * (Polynomial.X ^ 4 + Polynomial.X ^ 2 + 1) ^ d * (Polynomial.X ^ 4 + 1) ^ e
        * (Polynomial.X ^ 8 + Polynomial.X ^ 6 + Polynomial.X ^ 4 + Polynomial.X ^ 2 + 1) ^ f := by
  intro h
  have h' := congrArg (Polynomial.eval₂RingHom (Int.castRingHom (ZMod 13)) 2) h
  simp only [map_mul, map_add, map_sub, map_pow, map_one, map_ofNat,
    Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X] at h'
  have z : ((2 : ZMod 13) ^ 3 + 2 ^ 2 + 2 - 1) = 0 := by decide
  rw [z, mul_zero, mul_zero] at h'
  have n1 : IsUnit (2 : ZMod 13) := isUnit_iff_exists_inv.mpr ⟨7, by decide⟩
  have n2 : IsUnit ((2 : ZMod 13) ^ 2 + 1) := isUnit_iff_exists_inv.mpr ⟨8, by decide⟩
  have n3 : IsUnit ((2 : ZMod 13) ^ 4 + 2 ^ 2 + 1) := isUnit_iff_exists_inv.mpr ⟨5, by decide⟩
  have n4 : IsUnit ((2 : ZMod 13) ^ 4 + 1) := isUnit_iff_exists_inv.mpr ⟨10, by decide⟩
  have n5 : IsUnit ((2 : ZMod 13) ^ 8 + 2 ^ 6 + 2 ^ 4 + 2 ^ 2 + 1) :=
    isUnit_iff_exists_inv.mpr ⟨9, by decide⟩
  obtain ⟨v, hv⟩ := isUnit_iff_exists_inv.mp
    (((((n1.pow a).mul (n1.pow b)).mul (n2.pow c)).mul (n3.pow d)).mul (n4.pow e) |>.mul
      (n5.pow f))
  rw [← h', zero_mul] at hv
  exact absurd hv (by decide)

/-- The hypotheses of `no_value_at_root` hold in `ℤ/13` at `q = 2`, `o = 11`, where `2` and `1 + o`
are invertible, so the vertex factor of the pair exists there. -/
example : (2 : ZMod 13) * 7 = 1 ∧ ((2 : ZMod 13) ^ 2 + 1) * 8 = 1 ∧
    (11 : ZMod 13) * (2 ^ 2 + 1) = 2 ^ 2 - 1 ∧ (2 : ZMod 13) ^ 3 + 2 ^ 2 + 2 = 1 ∧
    (1 + 11 : ZMod 13) * 12 = 1 := by decide

end Values

/-- At a positive `q`, in particular at the positive root of `q³ + q² + q = 1`, every quantum integer
`q^(n-1) [n]_q = 1 + q² + … + q^(2(n-1))`, `n ≥ 1`, is positive. -/
theorem quantum_integer_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : K) (hq : 0 < q) (n : ℕ) : 0 < ∑ i ∈ Finset.range (n + 1), q ^ (2 * i) :=
  Finset.sum_pos (fun i _ => pow_pos hq _) ⟨0, by simp⟩

end QOU.Nuclear.VertexFactorNotHilbertSeries
