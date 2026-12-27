import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Star.Unitary
import Mathlib.Data.Complex.BigOperators
import Mathlib.LinearAlgebra.Complex.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Averages over a finite family of unitaries that replaces Haar measure in degree two

`A` is a complex star algebra with a trace `τ`, normalised to `τ 1 = 3`. A `Design` is a finite
family `h i` of unitaries whose averages of `τ (h a)`, `τ (h a) ^ 2`, `τ (h a h a)` and
`|τ (h a)| ^ 2` are those of Haar measure on `SU(3)`: `0`, `0`, `0` and `τ (a* a) / 3`.

* `Design.sum_sq`: the average of `(s Re τ (h N) + c) ^ 2` is `s ^ 2 ‖N‖ ^ 2 / 6 + c ^ 2`.
* `Design.sum_hs_ge`: for a holonomy `P = a h b`, let `skew P` be the traceless part of `P - P*`.
  The average of `‖R + k (u skew P v)‖ ^ 2` is at least `k ^ 2 (16 / 3)`, whatever `R` is.

Here `‖N‖ ^ 2 = Re τ (N* N)`, written `hs N`. Everything is algebra.
-/

namespace UnitaryDesign

open Finset ComplexConjugate

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]

/-- Parseval for the characters of `ZMod 3`, written out. -/
theorem parseval_three {w : ℂ} (h1 : conj w * w = 1) (h3 : w ^ 3 = 1) (h0 : 1 + w + w ^ 2 = 0)
    (a b c : ℂ) : Complex.normSq (a + b + c) + Complex.normSq (a + w * b + w ^ 2 * c) +
      Complex.normSq (a + w ^ 2 * b + w * c) =
        3 * (Complex.normSq a + Complex.normSq b + Complex.normSq c) := by
  have hc : conj w = w ^ 2 := by
    calc conj w = conj w * w ^ 3 := by rw [h3, mul_one]
      _ = conj w * w * w ^ 2 := by ring
      _ = w ^ 2 := by rw [h1, one_mul]
  apply Complex.ofReal_injective
  push_cast
  simp only [Complex.normSq_eq_conj_mul_self, map_add, map_mul, map_pow, hc]
  have h4 : w ^ 4 = w := by linear_combination w * h3
  have h5 : w ^ 5 = w ^ 2 := by linear_combination w ^ 2 * h3
  have h6 : w ^ 6 = 1 := by linear_combination (w ^ 3 + 1) * h3
  linear_combination (conj a * b + conj a * c + conj b * a + conj b * c + conj c * a +
    conj c * b) * h0 + (conj b * a + conj c * a + conj b * c + conj c * b) * h4 +
    (conj b * b + conj c * c) * (h3 + h6) + (conj b * c + conj c * b) * h5

/-- A positive trace with `τ 1 = 3`. -/
structure Trace (A : Type*) [Ring A] [StarRing A] [Algebra ℂ A] where
  τ : A →ₗ[ℂ] ℂ
  comm : ∀ a b, τ (a * b) = τ (b * a)
  star' : ∀ a, τ (star a) = conj (τ a)
  one : τ 1 = 3
  nonneg : ∀ a, 0 ≤ (τ (star a * a)).re

namespace Trace

variable (t : Trace A)

/-- The squared Hilbert–Schmidt norm. -/
def hs (a : A) : ℝ := (t.τ (star a * a)).re

/-- The traceless part of `P - P*`. It is `2i` times the lattice field strength. -/
noncomputable def skew (P : A) : A := P - star P - ((t.τ P - conj (t.τ P)) / 3) • 1

theorem star_skew (P : A) : star (t.skew P) = -t.skew P := by
  simp only [skew, star_sub, star_star, star_smul, star_one]
  have : star ((t.τ P - conj (t.τ P)) / 3) = -((t.τ P - conj (t.τ P)) / 3) := by
    change conj _ = _
    rw [map_div₀, map_sub, Complex.conj_conj, map_ofNat]; ring
  rw [this, neg_smul]; abel

theorem τ_skew (P : A) : t.τ (t.skew P) = 0 := by
  rw [skew, map_sub, map_sub, map_smul, t.one, t.star', smul_eq_mul]; ring

/-- The pairing of two field strengths is linear in the first holonomy. -/
theorem re_skew_mul (P B : A) (hB : star B = -B) (h0 : t.τ B = 0) :
    (t.τ (t.skew P * B)).re = 2 * (t.τ (P * B)).re := by
  have h1 : t.τ (star P * B) = -conj (t.τ (P * B)) := by
    rw [← t.star', star_mul, hB, neg_mul, map_neg, neg_neg, t.comm]
  rw [skew, sub_mul, sub_mul, smul_mul_assoc, one_mul, map_sub, map_sub, map_smul, h0, h1]
  simp [two_mul]

theorem hs_unitary_mul {u : A} (hu : star u * u = 1) (a : A) : t.hs (u * a) = t.hs a := by
  rw [hs, hs, star_mul, mul_assoc, ← mul_assoc (star u), hu, one_mul]

theorem hs_mul_unitary {v : A} (hv : v * star v = 1) (a : A) : t.hs (a * v) = t.hs a := by
  rw [hs, hs, star_mul, mul_assoc, t.comm, mul_assoc, mul_assoc, hv, mul_one]

/-- `‖skew P‖²` for a unitary `P`. -/
theorem hs_skew {P : A} (h' : P * star P = 1) :
    t.hs (t.skew P) = 6 - 2 * (t.τ (P * P)).re - (2 * (t.τ P).im) ^ 2 / 3 := by
  have h1 : t.hs (t.skew P) = -(t.τ (t.skew P * t.skew P)).re := by
    rw [hs, star_skew, neg_mul, map_neg, Complex.neg_re]
  rw [h1, re_skew_mul _ _ _ (t.star_skew P) (t.τ_skew P), skew, mul_sub, mul_sub, h',
    mul_smul_comm, mul_one, map_sub, map_sub, map_smul, t.one]
  simp only [Complex.sub_re, smul_eq_mul, Complex.mul_re, Complex.sub_im, Complex.conj_re,
    Complex.conj_im, Complex.re_ofNat, Complex.div_ofNat_re, Complex.div_ofNat_im]
  ring

end Trace

/-- A finite family of unitaries with the Haar averages of degree at most two. -/
structure Design (t : Trace A) (ι : Type*) [Fintype ι] where
  h : ι → A
  left : ∀ i, star (h i) * h i = 1
  right : ∀ i, h i * star (h i) = 1
  sum_τ : ∀ a, ∑ i, t.τ (h i * a) = 0
  sum_sq' : ∀ a, ∑ i, t.τ (h i * a) ^ 2 = 0
  sum_two : ∀ a, ∑ i, t.τ (h i * a * (h i * a)) = 0
  sum_normSq : ∀ a, ∑ i, Complex.normSq (t.τ (h i * a)) = Fintype.card ι * (t.hs a / 3)

namespace Design

variable {t : Trace A} {ι : Type*} [Fintype ι] (d : Design t ι)

theorem sum_re (a : A) : ∑ i, (t.τ (d.h i * a)).re = 0 := by
  rw [← Complex.re_sum, d.sum_τ, Complex.zero_re]

theorem sum_im (a : A) : ∑ i, (t.τ (d.h i * a)).im = 0 := by
  rw [← Complex.im_sum, d.sum_τ, Complex.zero_im]

theorem sum_re_sq (a : A) : ∑ i, (t.τ (d.h i * a)).re ^ 2 = Fintype.card ι * (t.hs a / 6) := by
  have h1 : ∑ i, ((t.τ (d.h i * a)).re ^ 2 - (t.τ (d.h i * a)).im ^ 2) = 0 := by
    have := congrArg Complex.re (d.sum_sq' a)
    rw [Complex.re_sum, Complex.zero_re] at this
    rw [← this]; exact sum_congr rfl fun i _ => by
      rw [sq (t.τ (d.h i * a)), Complex.mul_re]; ring
  have h2 := d.sum_normSq a
  simp only [Complex.normSq_apply] at h2
  rw [sum_sub_distrib] at h1; rw [sum_add_distrib] at h2
  simp only [← sq] at h2
  linarith

theorem sum_im_sq (a : A) : ∑ i, (t.τ (d.h i * a)).im ^ 2 = Fintype.card ι * (t.hs a / 6) := by
  have h2 := d.sum_normSq a
  simp only [Complex.normSq_apply, ← sq] at h2
  rw [sum_add_distrib, d.sum_re_sq] at h2
  linarith

theorem sum_sq (N : A) (s c : ℝ) : ∑ i, (s * (t.τ (d.h i * N)).re + c) ^ 2 =
    Fintype.card ι * (t.hs N / 6 * s ^ 2 + c ^ 2) := by
  have : ∀ i, (s * (t.τ (d.h i * N)).re + c) ^ 2 = s ^ 2 * (t.τ (d.h i * N)).re ^ 2 +
      2 * s * c * (t.τ (d.h i * N)).re + c ^ 2 := fun i => by ring
  rw [sum_congr rfl fun i _ => this i, sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum,
    d.sum_re_sq, d.sum_re, sum_const, card_univ, nsmul_eq_mul]
  ring

/-- **The average of `‖skew(a h b)‖²` is `16 / 3`.** -/
theorem sum_hs_skew {a b : A} (ha : star a * a = 1) (ha' : a * star a = 1) (hb : star b * b = 1)
    (hb' : b * star b = 1) : ∑ i, t.hs (t.skew (a * d.h i * b)) = Fintype.card ι * (16 / 3) := by
  have h1 : ∀ i, t.hs (t.skew (a * d.h i * b)) = 6 -
      2 * (t.τ (d.h i * (b * a) * (d.h i * (b * a)))).re -
      4 / 3 * (t.τ (d.h i * (b * a))).im ^ 2 := by
    intro i
    have r : a * d.h i * b * star (a * d.h i * b) = 1 := by
      rw [star_mul, star_mul, show a * d.h i * b * (star b * (star (d.h i) * star a)) =
        a * (d.h i * (b * star b) * star (d.h i)) * star a by noncomm_ring, hb', mul_one, d.right,
        mul_one, ha']
    have e2 : t.τ (a * d.h i * b) = t.τ (d.h i * (b * a)) := by
      rw [mul_assoc, t.comm, mul_assoc]
    have e3 : t.τ (a * d.h i * b * (a * d.h i * b)) =
        t.τ (d.h i * (b * a) * (d.h i * (b * a))) := by
      rw [show a * d.h i * b * (a * d.h i * b) = a * (d.h i * b * a * d.h i * b) by noncomm_ring,
        t.comm]
      congr 1; noncomm_ring
    rw [t.hs_skew r, e2, e3]; ring
  have hone : t.hs (b * a) = 3 := by
    rw [t.hs_unitary_mul hb, Trace.hs, ha, t.one]; rfl
  have h2 : ∑ i, (t.τ (d.h i * (b * a) * (d.h i * (b * a)))).re = 0 := by
    rw [← Complex.re_sum, d.sum_two, Complex.zero_re]
  rw [sum_congr rfl fun i _ => h1 i, sum_sub_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, h2,
    d.sum_im_sq, hone, sum_const, card_univ, nsmul_eq_mul]
  ring

/-- **The average of `‖R + k u skew(a h b) v‖²` is at least `16 k² / 3`.** -/
theorem sum_hs_ge (R u v a b : A) (k : ℝ) (hu : star u * u = 1) (hv : v * star v = 1)
    (ha : star a * a = 1) (ha' : a * star a = 1) (hb : star b * b = 1) (hb' : b * star b = 1) :
    Fintype.card ι * (k ^ 2 * (16 / 3)) ≤
      ∑ i, t.hs (R + (k : ℂ) • (u * t.skew (a * d.h i * b) * v)) := by
  have hR : 0 ≤ t.hs R := t.nonneg R
  -- expand the square
  have hexp : ∀ X : A, t.hs (R + (k : ℂ) • X) =
      t.hs R + k ^ 2 * t.hs X + 2 * k * (t.τ (star R * X)).re := by
    intro X
    have h1 : t.τ (star X * R) = conj (t.τ (star R * X)) := by
      rw [← t.star', star_mul, star_star]
    rw [Trace.hs, Trace.hs, Trace.hs, star_add, star_smul, add_mul, mul_add, mul_add,
      smul_mul_assoc, smul_mul_assoc, mul_smul_comm, mul_smul_comm, map_add, map_add, map_add,
      map_smul, map_smul, map_smul, map_smul, h1]
    simp; ring
  -- the cross term averages to zero
  have hP : ∀ i c, t.τ (c * (a * d.h i * b)) = t.τ (d.h i * (b * c * a)) := fun i c => by
    rw [show c * (a * d.h i * b) = c * a * (d.h i * b) by noncomm_ring, t.comm]
    congr 1; noncomm_ring
  have hcross : ∑ i, (t.τ (star R * (u * t.skew (a * d.h i * b) * v))).re = 0 := by
    have h1 : ∀ i, (t.τ (star R * (u * t.skew (a * d.h i * b) * v))).re =
        (t.τ (d.h i * (b * (v * star R * u) * a))).re -
          (t.τ (d.h i * (b * star (v * star R * u) * a))).re +
          (t.τ (d.h i * (b * 1 * a))).im * (2 * (t.τ (v * star R * u)).im / 3) := by
      intro i
      set c := v * star R * u with hc
      have e0 : t.τ (star R * (u * t.skew (a * d.h i * b) * v)) =
          t.τ (c * t.skew (a * d.h i * b)) := by
        rw [show star R * (u * t.skew (a * d.h i * b) * v) =
          (star R * u * t.skew (a * d.h i * b)) * v by noncomm_ring, t.comm]
        congr 1; rw [hc]; noncomm_ring
      have e1 : t.τ (c * star (a * d.h i * b)) = conj (t.τ (d.h i * (b * star c * a))) := by
        rw [← hP, ← t.star', star_mul (star c), star_star, t.comm]
      have e2 : t.τ (a * d.h i * b) = t.τ (d.h i * (b * 1 * a)) := by rw [← hP, one_mul]
      rw [e0, Trace.skew, mul_sub, mul_sub, mul_smul_comm, mul_one, map_sub, map_sub, map_smul,
        hP, e1, e2]
      simp only [Complex.sub_re, smul_eq_mul, Complex.mul_re, Complex.sub_im, Complex.conj_re,
        Complex.conj_im, Complex.div_ofNat_re, Complex.div_ofNat_im]
      ring
    rw [sum_congr rfl fun i _ => h1 i, sum_add_distrib, sum_sub_distrib, d.sum_re, d.sum_re,
      ← sum_mul, d.sum_im]
    ring
  have hsq := d.sum_hs_skew ha ha' hb hb'
  have h3 : ∀ i, t.hs (u * t.skew (a * d.h i * b) * v) = t.hs (t.skew (a * d.h i * b)) := fun i => by
    rw [t.hs_mul_unitary hv, t.hs_unitary_mul hu]
  rw [sum_congr rfl fun i _ => hexp _, sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum,
    hcross, sum_congr rfl fun i _ => h3 i, hsq, sum_const, card_univ, nsmul_eq_mul]
  have := mul_nonneg (Nat.cast_nonneg (α := ℝ) (Fintype.card ι)) hR
  linarith

end Design

end UnitaryDesign
