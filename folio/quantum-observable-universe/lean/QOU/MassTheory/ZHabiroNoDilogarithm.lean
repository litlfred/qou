import QOU.MassTheory.ZHabiroCauchy

/-!
# The quantum dilogarithm is not an element of the `z`-Habiro ring

The `z`-Habiro ring is the limit of `R[z]/(P_n)`, `P_n = ∏_{k=1}^n (1 - q^{-k} z)`, and
`Φ_q(z) = ∏_{k ≥ 1} (1 - q^{-k} z)^{-1}`.

* `evalAt`: for every `k ≥ 1` the substitution `z = q^k` is a ring homomorphism from the `z`-Habiro
  ring to `R`, because it sends `P_k` to `0`.
* `evalAt_factor`: it sends `1 - q^{-k} z` to `0`.
* `not_isUnit_factor`: so `1 - q^{-k} z` is not a unit, over any nontrivial commutative ring `R` in
  which `q` is a unit.
* `no_quantum_dilogarithm`: no elements `E`, `F` have `E · P_n(z) · F = 1`, `n ≥ 1`, because
  `E · P_n(z)` has the value `0` at `z = q^n`.  For a number `q` with `|q| > 1` the function
  `Φ_q(z) · P_n(z)` has the value `∏_{j ≥ 1} (1 - q^{-j})^{-1}`, not `0`, there, so no element of
  the `z`-Habiro ring has the values of `Φ_q`, whatever coefficients are taken.

## Base ring (§7c)

Any nontrivial commutative ring with a unit `q`.
-/

namespace QOU.MassTheory.ZHabiroNoDilogarithm

open Polynomial QOU.MassEndomorphism.ZHabiroCauchy

variable {R : Type*} [CommRing R] {q qinv : R}

/-- `P_k` vanishes at `z = q^k`, `k ≥ 1`. -/
theorem eval_branePoly (h : q * qinv = 1) {k : ℕ} (hk : 0 < k) :
    (branePoly qinv k).eval (q ^ k) = 0 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  rw [Nat.succ_eq_add_one, branePoly_succ, eval_mul, eval_sub, eval_one, eval_mul, eval_C, eval_X,
    ← mul_pow, mul_comm qinv q, h, one_pow, sub_self, mul_zero]

/-- **The substitution `z = q^k`**, `k ≥ 1`, on the `z`-Habiro ring. -/
noncomputable def evalAt (h : q * qinv = 1) {k : ℕ} (hk : 0 < k) :
    ZHabiroCompletion qinv →+* R :=
  ((Ideal.Quotient.lift (braneIdeal qinv k) (evalRingHom (q ^ k)) fun a ha => by
      obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton.1 ha
      rw [coe_evalRingHom, eval_mul, eval_branePoly h hk, zero_mul]).comp
    (Pi.evalRingHom _ k)).comp (ZHabiroCompletion qinv).subtype

/-- The constant thread of a polynomial in `z`. -/
noncomputable def ofPoly (qinv : R) : R[X] →+* ZHabiroCompletion qinv :=
  (RingHom.pi fun n => Ideal.Quotient.mk (braneIdeal qinv n)).codRestrict _ fun p _ =>
    Ideal.Quotient.factor_mk _ p

theorem evalAt_ofPoly (h : q * qinv = 1) {k : ℕ} (hk : 0 < k) (p : R[X]) :
    evalAt h hk (ofPoly qinv p) = p.eval (q ^ k) := rfl

theorem evalAt_factor (h : q * qinv = 1) {k : ℕ} (hk : 0 < k) :
    evalAt h hk (ofPoly qinv (1 - C (qinv ^ k) * X)) = 0 := by
  rw [evalAt_ofPoly, eval_sub, eval_one, eval_mul, eval_C, eval_X, ← mul_pow, mul_comm qinv q, h,
    one_pow, sub_self]

/-- **No factor of the quantum dilogarithm is a unit of the `z`-Habiro ring.** -/
theorem not_isUnit_factor [Nontrivial R] (h : q * qinv = 1) {k : ℕ} (hk : 0 < k) :
    ¬ IsUnit (ofPoly qinv (1 - C (qinv ^ k) * X)) := fun hu => by
  have := hu.map (evalAt h hk)
  rw [evalAt_factor] at this
  exact not_isUnit_zero this

/-- **No element of the `z`-Habiro ring is the quantum dilogarithm.** -/
theorem no_quantum_dilogarithm [Nontrivial R] (h : q * qinv = 1) {n : ℕ} (hn : 0 < n) :
    ¬ ∃ E F : ZHabiroCompletion qinv, E * ofPoly qinv (branePoly qinv n) * F = 1 := by
  rintro ⟨E, F, hE⟩
  have h1 := congrArg (evalAt h hn) hE
  rw [map_mul, map_mul, evalAt_ofPoly, eval_branePoly h hn, mul_zero, zero_mul, map_one] at h1
  exact zero_ne_one h1

end QOU.MassTheory.ZHabiroNoDilogarithm
