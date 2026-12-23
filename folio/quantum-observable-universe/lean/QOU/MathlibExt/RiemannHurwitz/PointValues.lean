import QOU.MathlibExt.RiemannHurwitz.TransitiveCases

/-!
# Values of a coordinate at the points of a curve

`E` is the function field of a curve over an algebraically closed field `k`, `x ∈ E` is
transcendental over `k`, and `ν` a point of the curve.

* `ord_aeval`: if `x` has the value `c` at `ν`, then `ν (q(x)) = mult_c(q) · ν (x - c)`.
* `exists_point_value`: every `c ∈ k` is the value of `x` at some point.
* `exists_value_of_nonneg`: a function without a pole at `ν` has a value there.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

section local_ring

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E] {ν : E → ℤ}
  (h : IsNormVal ν) (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k E c) = 0)
include h hk

theorem near_aeval {x : E} (hx : Near ν 0 x) (q : k[X]) : Near ν 0 (aeval x q) := by
  induction q using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add]; exact Near.add h hp hq
  | monomial n a =>
    rw [aeval_monomial]
    refine Near.mul_left h (Near.const h hk a) ?_
    induction n with
    | zero => rw [pow_zero]; simpa using Near.const h hk 1
    | succ n ih => rw [pow_succ]; exact Near.mul_left h ih hx

/-- The value of `q(x)` is `q` of the value of `x`. -/
theorem near_aeval_sub {x : E} {c : k} (hx : Near ν 1 (x - algebraMap k E c)) (q : k[X]) :
    Near ν 1 (aeval x q - algebraMap k E (q.eval c)) := by
  have hx0 : Near ν 0 x := by
    have := Near.add h (hx.mono (by norm_num)) (Near.const h hk c)
    rwa [sub_add_cancel] at this
  obtain ⟨r, hr⟩ := X_sub_C_dvd_sub_C_eval (p := q) (a := c)
  have e : aeval x q - algebraMap k E (q.eval c) = aeval x r * (x - algebraMap k E c) := by
    have := congrArg (aeval x) hr
    rw [map_sub, aeval_C, map_mul, map_sub, aeval_X, aeval_C] at this
    rw [this, mul_comm]
  rw [e]
  exact Near.mul_left h (near_aeval h hk hx0 r) hx

/-- **The order of a polynomial in `x`.** -/
theorem ord_aeval {x : E} (hx : Transcendental k x) {c : k}
    (hc : Near ν 1 (x - algebraMap k E c)) {q : k[X]} (hq : q ≠ 0) :
    ν (aeval x q) = q.rootMultiplicity c * ν (x - algebraMap k E c) := by
  obtain ⟨r, hr, hdvd⟩ := exists_eq_pow_rootMultiplicity_mul_and_not_dvd q hq c
  have hr0 : r.eval c ≠ 0 := fun h0 => hdvd (dvd_iff_isRoot.2 h0)
  obtain ⟨h1, h2⟩ := Near.ord_eq_zero h hk hr0 (near_aeval_sub h hk hc r)
  have h3 : x - algebraMap k E c ≠ 0 := fun h0 =>
    hx (by rw [sub_eq_zero.1 h0]; exact isAlgebraic_algebraMap c)
  conv_lhs => rw [hr]
  rw [map_mul, map_pow, map_sub, aeval_X, aeval_C, h.mul _ _ (pow_ne_zero _ h3) h1, h.pow h3, h2,
    add_zero]

end local_ring

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

theorem exists_value_of_nonneg (ν : curvePoints k E) : HasValues k ν.1 := by
  obtain ⟨P, hP⟩ := mem_curvePoints_iff.1 ν.2
  intro f hf
  rw [hP] at hf ⊢
  exact exists_value P (placeDeg_eq_one (k := k) P) hf

/-- A nonconstant function has a pole. -/
theorem exists_pole {f : E} (hf : Transcendental k f) : ∃ ν : curvePoints k E, ν.1 f < 0 := by
  by_contra hc
  push_neg at hc
  have hf0 : f ≠ 0 := fun h => hf (h ▸ isAlgebraic_zero)
  apply hf
  rw [← mem_L_zero_iff k E f, mem_L_iff_pord hf0]
  intro Q
  have : dcoeff (0 : Divisor (chart₁ k E) (chart₂ k E)) Q = 0 := by rcases Q with v | v <;> rfl
  rw [this, neg_zero]
  exact hc (toPoint Q)

/-- A nonconstant function takes every value. -/
theorem exists_point_value {x : E} (hx : Transcendental k x) (c : k) :
    ∃ ν : curvePoints k E, Near ν.1 1 (x - algebraMap k E c) := by
  have h1 : Transcendental k (x - algebraMap k E c) := fun h => hx (by
    have := h.add (isAlgebraic_algebraMap c)
    rwa [sub_add_cancel] at this)
  have h0 : x - algebraMap k E c ≠ 0 := fun h => h1 (h ▸ isAlgebraic_zero)
  obtain ⟨ν, hν⟩ := exists_pole (k := k) (f := (x - algebraMap k E c)⁻¹) fun h =>
    h1 (IsAlgebraic.inv_iff.1 h)
  rw [ν.2.1.inv h0] at hν
  exact ⟨ν, .inr (by omega)⟩

end RiemannRoch
