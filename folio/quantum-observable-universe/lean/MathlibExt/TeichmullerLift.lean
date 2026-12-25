import Mathlib.Algebra.Ring.GeomSum
import Mathlib.RingTheory.Ideal.Quotient.Defs
import Mathlib.RingTheory.Ideal.Span
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.NumberTheory.MulChar.Basic

/-!
# The Teichmüller character of `𝔽_p` with values in `ℤ/p^(k+1)`

For a prime `p`, the map `ω(x) = x̃^(p^k)` (any lift `x̃` of `x`) from `ℤ/p` to `ℤ/p^(k+1)` is
well defined, multiplicative, reduces to `x` modulo `p`, and has `ω(x)^(p-1) = 1` for `x ≠ 0`.
The one input is `a ≡ b (mod p) ⇒ a^(p^k) ≡ b^(p^k) (mod p^(k+1))`
(Mathlib's `dvd_sub_pow_of_dvd_sub`, restated here as `dvd_sub_pow` because its module
is not in this build's Mathlib cache). So `ω` is a multiplicative character (`teichmuller`) whose
values are the `(p-1)`-th roots of unity of `ℤ/p^(k+1)` lifting `𝔽_p^×`.
-/

namespace TeichmullerLift

open Ideal Ideal.Quotient in
/-- `p ∣ a - b ⇒ p^(k+1) ∣ a^(p^k) - b^(p^k)` (Mathlib's `dvd_sub_pow_of_dvd_sub`). -/
theorem dvd_sub_pow {R : Type*} [CommRing R] {p : ℕ} {a b : R} (h : (p : R) ∣ a - b)
    (k : ℕ) : (p ^ (k + 1) : R) ∣ a ^ p ^ k - b ^ p ^ k := by
  induction k with
  | zero => rwa [pow_one, pow_zero, pow_one, pow_one]
  | succ k ih =>
    rw [pow_succ p k, pow_mul, pow_mul, ← geom_sum₂_mul, pow_succ']
    refine mul_dvd_mul ?_ ih
    let f : R →+* R ⧸ span {(p : R)} := mk (span {(p : R)})
    have hf : ∀ r : R, (p : R) ∣ r ↔ f r = 0 := fun r ↦ by rw [eq_zero_iff_mem, mem_span_singleton]
    rw [hf, map_sub, sub_eq_zero] at h
    rw [hf, RingHom.map_geom_sum₂, map_pow, map_pow, h, geom_sum₂_self, mul_eq_zero_of_left]
    rw [← map_natCast f, eq_zero_iff_mem, mem_span_singleton]

variable (p : ℕ) [hp : Fact p.Prime] (k : ℕ)

/-- Raising to the `p^k`-th power in `ℤ/p^(k+1)` only sees a residue modulo `p`. -/
lemma pow_eq_of_cast_eq {a b : ℕ} (h : (a : ZMod p) = b) :
    ((a : ZMod (p ^ (k + 1))) ^ p ^ k) = (b : ZMod (p ^ (k + 1))) ^ p ^ k := by
  have hd : ((p : ℤ) : ℤ) ∣ (a : ℤ) - b := by
    rw [← ZMod.intCast_eq_intCast_iff_dvd_sub] at *
    · exact_mod_cast h.symm
  have := dvd_sub_pow hd k
  have h0 : (p : ZMod (p ^ (k + 1))) ^ (k + 1) = 0 := by
    rw [← Nat.cast_pow, ZMod.natCast_self]
  obtain ⟨c, hc⟩ := this
  have := congrArg (Int.cast : ℤ → ZMod (p ^ (k + 1))) hc
  push_cast at this
  rw [h0, zero_mul, sub_eq_zero] at this
  exact_mod_cast this

/-- The Teichmüller lift `ω(x) = x̃^(p^k)`. -/
def lift (x : ZMod p) : ZMod (p ^ (k + 1)) := (x.val : ZMod (p ^ (k + 1))) ^ p ^ k

lemma lift_mul (x y : ZMod p) : lift p k (x * y) = lift p k x * lift p k y := by
  unfold lift
  rw [← mul_pow, ← Nat.cast_mul]
  exact pow_eq_of_cast_eq p k (by simp)

lemma lift_one : lift p k 1 = 1 := by
  unfold lift
  rw [show ((1 : ZMod p).val : ZMod (p ^ (k + 1))) ^ p ^ k = ((1 : ℕ) : ZMod (p ^ (k + 1))) ^ p ^ k
    from pow_eq_of_cast_eq p k (by simp), Nat.cast_one, one_pow]

lemma lift_zero : lift p k 0 = 0 := by
  simp [lift, ZMod.val_zero, hp.out.pos.ne']

/-- `ω(x) ≡ x (mod p)`. -/
lemma castHom_lift (x : ZMod p) :
    ZMod.castHom (dvd_pow_self p (Nat.succ_ne_zero k)) (ZMod p) (lift p k x) = x := by
  unfold lift
  rw [map_pow, map_natCast, ZMod.natCast_zmod_val, ZMod.pow_card_pow]

/-- `ω(x)^(p-1) = 1` for `x ≠ 0`. -/
lemma lift_pow_card_sub_one {x : ZMod p} (hx : x ≠ 0) : lift p k x ^ (p - 1) = 1 := by
  unfold lift
  rw [← pow_mul, mul_comm, pow_mul, ← Nat.cast_pow]
  have h1 : (((x.val ^ (p - 1) : ℕ)) : ZMod p) = ((1 : ℕ) : ZMod p) := by
    rw [Nat.cast_pow, ZMod.natCast_zmod_val, Nat.cast_one]
    exact ZMod.pow_card_sub_one_eq_one hx
  rw [pow_eq_of_cast_eq p k h1, Nat.cast_one, one_pow]

/-- The Teichmüller character `𝔽_p → ℤ/p^(k+1)`. -/
def teichmuller : MulChar (ZMod p) (ZMod (p ^ (k + 1))) where
  toFun := lift p k
  map_one' := lift_one p k
  map_mul' := lift_mul p k
  map_nonunit' a ha := by
    have : a = 0 := by
      by_contra h
      exact ha (Ne.isUnit h)
    rw [this, lift_zero]

lemma teichmuller_apply (x : ZMod p) : teichmuller p k x = lift p k x := rfl

/-- The Teichmüller character is injective: it reduces to the identity modulo `p`. -/
lemma teichmuller_injective : Function.Injective (teichmuller p k) := fun x y h => by
  rw [← castHom_lift p k x, ← castHom_lift p k y]
  exact congrArg _ h

end TeichmullerLift
