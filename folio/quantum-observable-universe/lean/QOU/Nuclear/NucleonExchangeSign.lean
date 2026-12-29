/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Does the exchange of strands fix the sign of the exchange of nucleons?

A pair of doublets with an isospin leg and a label leg is an element `a` of an algebra `E`, in use
`End (V ⊗ V)`, with complementary idempotents `e` (channel 1) and `f` (channel 0).  The braiding is
`σ = q e - p f`, with inverse `τ = p e - q f` and `p = q⁻¹`.  The exchange that fixes the three
strands of a nucleon crosses the two legs inversely: `a ↦ σ a τ`.

* `cross_*`: that exchange is `1` on `e a e` and `f a f`, `-q²` on `e a f` and `-p²` on `f a e`.
* `eq_zero_of_exchange`: if `κ σ a τ = μ a`, and `μ` is none of the three values times `κ`, up to
  units, then `a = 0`.
* `no_pair`: the values for two nucleons.  Nine strand crossings give `μ = -p⁹`, and the colour
  part gives `κ = q³`; the factors `q⁴` and `p⁴` of the two legs cancel.  Then `a = 0` when
  `q¹² + 1`, `q¹⁴ - 1` and `q¹⁰ - 1` are units.
* `pair_at_one`: for `q = 1` the same condition holds exactly for the two mixed parts.

That nine crossings of the strands act by these scalars is an input here.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NucleonExchangeSign

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- `σ = q e - p f`; its inverse is `braid p q e f`. -/
def braid (q p : R) (e f : E) : E := q • e - p • f

/-- Complementary idempotents. -/
structure Split (e f : E) : Prop where
  ee : e * e = e
  ff : f * f = f
  ef : e * f = 0
  fe : f * e = 0
  add : e + f = 1

variable {q p : R} {e f : E}

theorem Split.expand (h : Split e f) (a : E) :
    a = e * a * e + e * a * f + f * a * e + f * a * f := by
  calc a = (e + f) * a * (e + f) := by rw [h.add, one_mul, mul_one]
    _ = _ := by noncomm_ring

theorem e_braid (h : Split e f) (q p : R) : e * braid q p e f = q • e := by
  simp [braid, mul_sub, h.ee, h.ef]

theorem f_braid (h : Split e f) (q p : R) : f * braid q p e f = -(p • f) := by
  simp [braid, mul_sub, h.ff, h.fe]

theorem braid_e (h : Split e f) (q p : R) : braid q p e f * e = q • e := by
  simp [braid, sub_mul, h.ee, h.fe]

theorem braid_f (h : Split e f) (q p : R) : braid q p e f * f = -(p • f) := by
  simp [braid, sub_mul, h.ff, h.ef]

theorem braid_mul_inv (h : Split e f) (hqp : q * p = 1) :
    braid q p e f * braid p q e f = 1 := by
  have hpq : p * q = 1 := by rw [mul_comm]; exact hqp
  calc _ = braid q p e f * (p • e) - braid q p e f * (q • f) := by
        rw [show braid p q e f = p • e - q • f from rfl, mul_sub]
    _ = e + f := by
        rw [mul_smul_comm, mul_smul_comm, braid_e h, braid_f h, smul_smul, smul_neg, smul_smul,
          hpq, hqp, one_smul, one_smul, sub_neg_eq_add]
    _ = 1 := h.add

theorem cross_ee (h : Split e f) (hqp : q * p = 1) (a : E) :
    e * (braid q p e f * a * braid p q e f) * e = e * a * e := by
  calc _ = (e * braid q p e f) * a * (braid p q e f * e) := by simp only [mul_assoc]
    _ = _ := by
      rw [e_braid h, braid_e h, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, smul_smul, hqp,
        one_smul]

theorem cross_ff (h : Split e f) (hqp : q * p = 1) (a : E) :
    f * (braid q p e f * a * braid p q e f) * f = f * a * f := by
  calc _ = (f * braid q p e f) * a * (braid p q e f * f) := by simp only [mul_assoc]
    _ = _ := by
      rw [f_braid h, braid_f h]
      simp only [neg_mul, mul_neg, neg_neg, smul_neg, smul_mul_assoc, mul_smul_comm, smul_smul]
      rw [hqp, one_smul]

theorem cross_ef (h : Split e f) (a : E) :
    e * (braid q p e f * a * braid p q e f) * f = -((q * q) • (e * a * f)) := by
  calc _ = (e * braid q p e f) * a * (braid p q e f * f) := by simp only [mul_assoc]
    _ = _ := by
      rw [e_braid h, braid_f h]
      simp only [mul_neg, smul_mul_assoc, mul_smul_comm, smul_smul]

theorem cross_fe (h : Split e f) (a : E) :
    f * (braid q p e f * a * braid p q e f) * e = -((p * p) • (f * a * e)) := by
  calc _ = (f * braid q p e f) * a * (braid p q e f * e) := by simp only [mul_assoc]
    _ = _ := by
      rw [f_braid h, braid_e h]
      simp only [neg_mul, smul_neg, smul_mul_assoc, mul_smul_comm, smul_smul]

/-- A condition `κ σ a τ = μ a` leaves nothing when `μ` avoids the values of the exchange. -/
theorem eq_zero_of_exchange (h : Split e f) (hqp : q * p = 1) {κ μ : R} {a : E}
    (H : κ • (braid q p e f * a * braid p q e f) = μ • a)
    (h0 : IsUnit (κ - μ)) (h1 : IsUnit (κ * (q * q) + μ)) (h2 : IsUnit (κ * (p * p) + μ)) :
    a = 0 := by
  have key : ∀ x y : E, κ • (x * (braid q p e f * a * braid p q e f) * y) = μ • (x * a * y) := by
    intro x y
    rw [← smul_mul_assoc, ← mul_smul_comm, H, mul_smul_comm, smul_mul_assoc]
  have k1 : e * a * e = 0 := by
    have := key e e
    rw [cross_ee h hqp] at this
    exact h0.smul_eq_zero.1 (by rw [sub_smul, this, sub_self])
  have k2 : f * a * f = 0 := by
    have := key f f
    rw [cross_ff h hqp] at this
    exact h0.smul_eq_zero.1 (by rw [sub_smul, this, sub_self])
  have k3 : e * a * f = 0 := by
    have := key e f
    rw [cross_ef h, smul_neg, smul_smul] at this
    exact h1.smul_eq_zero.1 (by rw [add_smul, ← this, add_neg_cancel])
  have k4 : f * a * e = 0 := by
    have := key f e
    rw [cross_fe h, smul_neg, smul_smul] at this
    exact h2.smul_eq_zero.1 (by rw [add_smul, ← this, add_neg_cancel])
  rw [h.expand a, k1, k2, k3, k4]; simp

/-- **Strand exclusion leaves no pair of nucleons**, for general `q`. -/
theorem no_pair (h : Split e f) (hqp : q * p = 1) {a : E}
    (H : q ^ 3 • (braid q p e f * a * braid p q e f) = (-p ^ 9) • a)
    (h0 : IsUnit (q ^ 12 + 1)) (h1 : IsUnit (q ^ 14 - 1)) (h2 : IsUnit (q ^ 10 - 1)) :
    a = 0 := by
  have hp : IsUnit (p ^ 9) := (show IsUnit p from ⟨⟨p, q, by rw [mul_comm]; exact hqp, hqp⟩, rfl⟩).pow 9
  have h9 : q ^ 9 * p ^ 9 = 1 := by rw [← mul_pow, hqp, one_pow]
  refine eq_zero_of_exchange h hqp H ?_ ?_ ?_
  · rw [show q ^ 3 - -p ^ 9 = p ^ 9 * (q ^ 12 + 1) by linear_combination -q ^ 3 * h9]
    exact hp.mul h0
  · rw [show q ^ 3 * (q * q) + -p ^ 9 = p ^ 9 * (q ^ 14 - 1) by linear_combination -q ^ 5 * h9]
    exact hp.mul h1
  · rw [show q ^ 3 * (p * p) + -p ^ 9 = p ^ 9 * (q ^ 10 - 1) by
      linear_combination -q * h9 + q * (q * p + 1) * hqp]
    exact hp.mul h2

/-- **At `q = 1` strand exclusion gives the change of sign**, and it leaves the two mixed parts. -/
theorem pair_at_one (h : Split e f) (h2 : IsUnit (2 : R)) (a : E) :
    braid (1 : R) 1 e f * a * braid (1 : R) 1 e f = -a ↔ e * a * e = 0 ∧ f * a * f = 0 := by
  have hqp : (1 : R) * 1 = 1 := one_mul 1
  constructor
  · intro H
    have two : ∀ x : E, x = -x → x = 0 := fun x hx =>
      h2.smul_eq_zero.1 (by rw [two_smul]; nth_rewrite 1 [hx]; exact neg_add_cancel x)
    refine ⟨two _ ?_, two _ ?_⟩
    · have := cross_ee h hqp a
      rw [H, mul_neg, neg_mul] at this
      exact this.symm
    · have := cross_ff h hqp a
      rw [H, mul_neg, neg_mul] at this
      exact this.symm
  · rintro ⟨k1, k2⟩
    set b := braid (1 : R) 1 e f * a * braid (1 : R) 1 e f with hb
    have c1 := cross_ee h hqp a
    have c2 := cross_ff h hqp a
    have c3 := cross_ef (q := (1 : R)) (p := 1) h a
    have c4 := cross_fe (q := (1 : R)) (p := 1) h a
    rw [← hb] at c1 c2 c3 c4
    rw [h.expand b, c1, c2, c3, c4, k1, k2]
    conv_rhs => rw [h.expand a, k1, k2]
    simp only [mul_one, one_smul]
    abel

end QOU.Nuclear.NucleonExchangeSign
