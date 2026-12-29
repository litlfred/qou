/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Data.Rat.Cast.Lemmas
import Mathlib.Data.Rat.Lemmas
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Data.Rat.Cast.CharZero
import Mathlib.Tactic.LinearCombination

/-!
# Approximation by polynomials with `p`-integral coefficients

`ratAt p` is the ring of rational numbers with denominator prime to `p`. For a ring `E` over the
rational numbers, a subring `V`, an element `t` and a number `c`, the relation `Near V t c f b`
says that `b - f(t)` lies in `t ^ c V`, for a polynomial `f` with coefficients in `ratAt p`.

The relation is used twice with the same `f`: with `t = ζ - 1` for a root of unity `ζ` of order `p`,
and with `t = x` in the ring of power series.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial

/-- The rational numbers with denominator prime to `p`. -/
def ratAt (p : ℕ) [hp : Fact p.Prime] : Subring ℚ where
  carrier := {r | ¬ p ∣ r.den}
  mul_mem' {a b} ha hb h := by
    rcases (Nat.Prime.dvd_mul hp.out).1 (h.trans (Rat.mul_den_dvd a b)) with h | h
    exacts [ha h, hb h]
  one_mem' h := hp.out.one_lt.ne' (Nat.dvd_one.1 h)
  add_mem' {a b} ha hb h := by
    rcases (Nat.Prime.dvd_mul hp.out).1 (h.trans (Rat.add_den_dvd a b)) with h | h
    exacts [ha h, hb h]
  zero_mem' h := hp.out.one_lt.ne' (Nat.dvd_one.1 h)
  neg_mem' {a} ha h := ha (by simpa using h)

variable {p : ℕ} [hp : Fact p.Prime]

theorem mem_ratAt {r : ℚ} : r ∈ ratAt p ↔ ¬ p ∣ r.den := Iff.rfl

theorem int_mem_ratAt (n : ℤ) : (n : ℚ) ∈ ratAt p := intCast_mem _ n

theorem inv_intCast_mem {n : ℤ} (h : ¬ (p : ℤ) ∣ n) : (n : ℚ)⁻¹ ∈ ratAt p := by
  have hn : n ≠ 0 := fun h0 => h (h0 ▸ dvd_zero _)
  rw [mem_ratAt]
  intro h1
  apply h
  have : (((n : ℚ)⁻¹).den : ℤ) ∣ n := by
    rw [Rat.inv_intCast_den]
    simp only [hn, if_false]
    exact Int.natAbs_dvd.2 dvd_rfl
  exact (Int.natCast_dvd_natCast.2 h1).trans this

theorem inv_natCast_mem {n : ℕ} (h : ¬ p ∣ n) : (n : ℚ)⁻¹ ∈ ratAt p := by
  have := inv_intCast_mem (p := p) (n := n) (by exact_mod_cast h)
  simpa using this

theorem inv_factorial_mem {n : ℕ} (h : n < p) : ((n.factorial : ℕ) : ℚ)⁻¹ ∈ ratAt p :=
  inv_natCast_mem fun h1 => by
    have := (Nat.Prime.dvd_factorial hp.out).1 h1
    omega

/-- Reduction modulo `p` of a rational number whose denominator is prime to `p`. -/
theorem cast_eq_zero_iff {r : ℚ} (hr : r ∈ ratAt p) :
    (r : ZMod p) = 0 ↔ ∃ s ∈ ratAt p, r = p * s := by
  have hd : ((r.den : ℕ) : ZMod p) ≠ 0 := fun h => hr ((ZMod.natCast_eq_zero_iff _ _).1 h)
  rw [Rat.cast_def, div_eq_zero_iff, or_iff_left hd]
  constructor
  · intro h
    obtain ⟨m, hm⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 h
    refine ⟨m * ((r.den : ℕ) : ℚ)⁻¹, mul_mem (int_mem_ratAt m) (inv_natCast_mem hr), ?_⟩
    conv_lhs => rw [← Rat.num_div_den r, hm]
    push_cast; rw [div_eq_mul_inv]; ring
  · rintro ⟨s, hs, h⟩
    have hsd : ((s.den : ℕ) : ℚ) ≠ 0 := by exact_mod_cast s.den_nz
    have hrd : ((r.den : ℕ) : ℚ) ≠ 0 := by exact_mod_cast r.den_nz
    have e : r.num * (s.den : ℤ) = p * s.num * r.den := by
      have h1 := h
      rw [← Rat.num_div_den r, ← Rat.num_div_den s] at h1
      rw [← mul_div_assoc, div_eq_div_iff hrd hsd] at h1
      exact_mod_cast h1
    have e' := congrArg (Int.cast (R := ZMod p)) e
    push_cast at e'
    rw [ZMod.natCast_self, zero_mul, zero_mul] at e'
    have hsd' : ((s.den : ℕ) : ZMod p) ≠ 0 := fun h => hs ((ZMod.natCast_eq_zero_iff _ _).1 h)
    exact (mul_eq_zero.1 e').resolve_right hsd'

theorem cast_add {r s : ℚ} (hr : r ∈ ratAt p) (hs : s ∈ ratAt p) :
    ((r + s : ℚ) : ZMod p) = r + s :=
  Rat.cast_add_of_ne_zero (fun h => hr ((ZMod.natCast_eq_zero_iff _ _).1 h))
    (fun h => hs ((ZMod.natCast_eq_zero_iff _ _).1 h))

theorem cast_mul {r s : ℚ} (hr : r ∈ ratAt p) (hs : s ∈ ratAt p) :
    ((r * s : ℚ) : ZMod p) = r * s :=
  Rat.cast_mul_of_ne_zero (fun h => hr ((ZMod.natCast_eq_zero_iff _ _).1 h))
    (fun h => hs ((ZMod.natCast_eq_zero_iff _ _).1 h))

variable (p) in
/-- Reduction modulo `p` as a ring homomorphism. -/
def red : ratAt p →+* ZMod p where
  toFun r := ((r : ℚ) : ZMod p)
  map_one' := by simp
  map_mul' r s := by simpa using cast_mul r.2 s.2
  map_zero' := by simp
  map_add' r s := by simpa using cast_add r.2 s.2

theorem red_apply (r : ratAt p) : red p r = ((r : ℚ) : ZMod p) := rfl

theorem red_eq_zero_iff {r : ratAt p} : red p r = 0 ↔ (p : ratAt p) ∣ r := by
  rw [red_apply, cast_eq_zero_iff r.2]
  constructor
  · rintro ⟨s, hs, h⟩
    exact ⟨⟨s, hs⟩, Subtype.ext (by simpa using h)⟩
  · rintro ⟨s, rfl⟩
    exact ⟨s, s.2, by simp⟩

section Near

variable {E : Type*} [CommRing E] [Algebra ℚ E]

variable (p) in
/-- Evaluation at `t` of polynomials with coefficients of denominator prime to `p`. -/
noncomputable def ev (t : E) : (ratAt p)[X] →+* E :=
  eval₂RingHom ((algebraMap ℚ E).comp (ratAt p).subtype) t

@[simp] theorem ev_X (t : E) : ev p t X = t := by simp [ev]

@[simp] theorem ev_C (t : E) (r : ratAt p) : ev p t (C r) = algebraMap ℚ E r := by simp [ev]

/-- `b` is congruent to `f(t)` modulo `t ^ c` with quotient in the subring `V`. -/
def Near (V : Subring E) (t : E) (c : ℕ) (f : (ratAt p)[X]) (b : E) : Prop :=
  ∃ d ∈ V, b - ev p t f = t ^ c * d

variable {V : Subring E} {t : E}

theorem near_self (c : ℕ) (f : (ratAt p)[X]) : Near V t c f (ev p t f) :=
  ⟨0, V.zero_mem, by simp⟩

theorem Near.add {c : ℕ} {f f' : (ratAt p)[X]} {b b' : E} (h : Near V t c f b)
    (h' : Near V t c f' b') : Near V t c (f + f') (b + b') := by
  obtain ⟨d, hd, e⟩ := h
  obtain ⟨d', hd', e'⟩ := h'
  exact ⟨d + d', V.add_mem hd hd', by rw [map_add]; linear_combination e + e'⟩

theorem Near.mono (ht : t ∈ V) {c c' : ℕ} (hc : c' ≤ c) {f : (ratAt p)[X]} {b : E}
    (h : Near V t c f b) : Near V t c' f b := by
  obtain ⟨d, hd, e⟩ := h
  refine ⟨t ^ (c - c') * d, V.mul_mem (V.pow_mem ht _) hd, ?_⟩
  rw [e, ← mul_assoc, ← pow_add, Nat.add_sub_cancel' hc]

theorem Near.mul (hV : ∀ f, ev p t f ∈ V) {c : ℕ} {f f' : (ratAt p)[X]} {b b' : E}
    (h : Near V t c f b) (h' : Near V t c f' b') : Near V t c (f * f') (b * b') := by
  obtain ⟨d, hd, e⟩ := h
  obtain ⟨d', hd', e'⟩ := h'
  have ht : t ∈ V := by simpa using hV X
  refine ⟨d * ev p t f' + ev p t f * d' + t ^ c * (d * d'), ?_, ?_⟩
  · exact V.add_mem (V.add_mem (V.mul_mem hd (hV _)) (V.mul_mem (hV _) hd'))
      (V.mul_mem (V.pow_mem ht _) (V.mul_mem hd hd'))
  · rw [map_mul]
    linear_combination e * b' + ev p t f * e' + t ^ c * d * e'

theorem Near.shift {c : ℕ} {f : (ratAt p)[X]} {b : E} (h : Near V t c f b) (n : ℕ) :
    Near V t (n + c) (X ^ n * f) (t ^ n * b) := by
  obtain ⟨d, hd, e⟩ := h
  refine ⟨d, hd, ?_⟩
  rw [map_mul, map_pow, ev_X]
  linear_combination t ^ n * e

theorem Near.mem (hV : ∀ f, ev p t f ∈ V) {c : ℕ} {f : (ratAt p)[X]} {b : E}
    (h : Near V t c f b) : b ∈ V := by
  obtain ⟨d, hd, e⟩ := h
  have ht : t ∈ V := by simpa using hV X
  rw [sub_eq_iff_eq_add] at e
  rw [e]
  exact V.add_mem (V.mul_mem (V.pow_mem ht _) hd) (hV _)

theorem near_sum {ι : Type*} (s : Finset ι) {c : ℕ} {f : ι → (ratAt p)[X]} {b : ι → E}
    (h : ∀ i ∈ s, Near V t c (f i) (b i)) : Near V t c (∑ i ∈ s, f i) (∑ i ∈ s, b i) := by
  choose! d hd e using h
  refine ⟨∑ i ∈ s, d i, V.sum_mem hd, ?_⟩
  rw [map_sum, ← sum_sub_distrib, mul_sum]
  exact sum_congr rfl e

theorem near_prod (hV : ∀ f, ev p t f ∈ V) {ι : Type*} (s : Finset ι) {c : ℕ}
    {f : ι → (ratAt p)[X]} {b : ι → E}
    (h : ∀ i ∈ s, Near V t c (f i) (b i)) : Near V t c (∏ i ∈ s, f i) (∏ i ∈ s, b i) := by
  induction s using Finset.cons_induction with
  | empty => simpa using near_self (V := V) (t := t) (p := p) c 1
  | cons a s ha ih =>
    rw [prod_cons, prod_cons]
    exact (h a (mem_cons_self a s)).mul hV (ih fun i hi => h i (mem_cons_of_mem hi))

theorem near_zero {c : ℕ} {b d : E} (hd : d ∈ V) (h : b = t ^ c * d) :
    Near V t c (0 : (ratAt p)[X]) b := ⟨d, hd, by simp [h]⟩

end Near

end MathlibExt.GaussianComparison
