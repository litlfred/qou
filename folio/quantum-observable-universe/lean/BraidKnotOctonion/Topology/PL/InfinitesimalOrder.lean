/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.EraseLead
import BraidKnotOctonion.Topology.PL.SignedIntersection
import BraidKnotOctonion.Topology.PL.GeneralPosition

set_option autoImplicit false

/-!
# Points in general position, infinitely near to given points

Let `𝕜` be a linearly ordered commutative ring. Order the polynomials `𝕜[X]` by the sign of their
lowest nonzero coefficient. This is a linearly ordered commutative ring again (`linearOrder`,
`isStrictOrderedRing`), and in it the variable `X` is a positive infinitesimal: it is smaller than
every positive constant.

For a point `x` of `𝕜³` and a tag `t` in `ℕ`, let `near x t` be the point `x + X (t, t², t³)` of
`𝕜[X]³`. It has two properties, and these replace the topology in the definition of the linking
number of two polygons.

* `generalPosition_near` : points with distinct tags are in general position, whatever the points
  `x` are. The coefficient of `X³` in the determinant of four of them is the Vandermonde
  determinant of the four tags.
* `Crosses.of_near` : when a segment and a triangle over `𝕜[X]` cross, the segment and the triangle
  of the constant terms cross already. Compare the coefficients in the lowest degree of the total
  weight.

No division, no density of the order, no limit. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Infinitesimal

open Polynomial

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-! ## The order -/

omit [IsStrictOrderedRing 𝕜] in
/-- The first coefficient that can be nonzero has the sign of the lowest nonzero coefficient. -/
lemma coeff_nonneg {p : 𝕜[X]} (hp : 0 ≤ p.trailingCoeff) {k : ℕ} (h : ∀ j < k, p.coeff j = 0) :
    0 ≤ p.coeff k := by
  by_cases hk : p.coeff k = 0
  · exact hk.ge
  · have h1 : p.natTrailingDegree = k := by
      refine le_antisymm (natTrailingDegree_le_of_ne_zero hk) (not_lt.1 fun h2 => ?_)
      have h3 := h _ h2
      rw [← trailingCoeff, trailingCoeff_eq_zero] at h3
      exact hk (by rw [h3, coeff_zero])
    rwa [trailingCoeff, h1] at hp

/-- Below the lowest degree of a sum of two nonnegative polynomials both of them vanish. -/
lemma coeff_eq_zero_of_add {p q : 𝕜[X]} (hp : 0 ≤ p.trailingCoeff) (hq : 0 ≤ q.trailingCoeff)
    {n : ℕ} (h : ∀ j < n, (p + q).coeff j = 0) :
    (∀ j < n, p.coeff j = 0) ∧ ∀ j < n, q.coeff j = 0 := by
  have key : ∀ j < n, p.coeff j = 0 ∧ q.coeff j = 0 := by
    intro j
    induction j using Nat.strong_induction_on with
    | _ j ih =>
      intro hj
      have h1 := coeff_nonneg hp fun i hi => (ih i hi (hi.trans hj)).1
      have h2 := coeff_nonneg hq fun i hi => (ih i hi (hi.trans hj)).2
      have h3 := h j hj
      rw [coeff_add] at h3
      exact (add_eq_zero_iff_of_nonneg h1 h2).1 h3
  exact ⟨fun j hj => (key j hj).1, fun j hj => (key j hj).2⟩

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma trailingCoeff_neg' (p : 𝕜[X]) : (-p).trailingCoeff = -p.trailingCoeff := by
  rw [trailingCoeff, natTrailingDegree_neg, coeff_neg, ← trailingCoeff]

lemma trailingCoeff_add_nonneg {p q : 𝕜[X]} (hp : 0 ≤ p.trailingCoeff)
    (hq : 0 ≤ q.trailingCoeff) : 0 ≤ (p + q).trailingCoeff := by
  obtain ⟨h1, h2⟩ := coeff_eq_zero_of_add hp hq fun j hj => coeff_eq_zero_of_lt_natTrailingDegree hj
  rw [trailingCoeff, coeff_add]
  exact add_nonneg (coeff_nonneg hp h1) (coeff_nonneg hq h2)

/-- **Polynomials ordered by the sign of the lowest nonzero coefficient.** -/
noncomputable scoped instance linearOrder : LinearOrder 𝕜[X] where
  le p q := 0 ≤ (q - p).trailingCoeff
  le_refl p := by rw [sub_self, trailingCoeff_zero]
  le_trans p q r h h' := by
    have := trailingCoeff_add_nonneg h' h
    rwa [sub_add_sub_cancel] at this
  le_antisymm p q h h' := by
    rw [← neg_sub, trailingCoeff_neg', neg_nonneg] at h'
    exact (sub_eq_zero.1 (trailingCoeff_eq_zero.1 (le_antisymm h' h))).symm
  le_total p q := by
    rw [← neg_sub q p, trailingCoeff_neg', neg_nonneg]; exact le_total _ _
  toDecidableLE p q := inferInstanceAs (Decidable (0 ≤ (q - p).trailingCoeff))

lemma nonneg_iff {p : 𝕜[X]} : 0 ≤ p ↔ 0 ≤ p.trailingCoeff := by
  show 0 ≤ (p - 0).trailingCoeff ↔ _
  rw [sub_zero]

scoped instance isStrictOrderedRing : IsStrictOrderedRing 𝕜[X] :=
  haveI : IsOrderedAddMonoid 𝕜[X] :=
    { add_le_add_left := fun p q h r => by
        show 0 ≤ (q + r - (p + r)).trailingCoeff
        rwa [add_sub_add_right_eq_sub] }
  haveI : ZeroLEOneClass 𝕜[X] := ⟨by
    rw [nonneg_iff, ← C_1, trailingCoeff, natTrailingDegree_C, coeff_C_zero]; exact zero_le_one⟩
  haveI : IsOrderedRing 𝕜[X] := .of_mul_nonneg fun p q hp hq => by
    rw [nonneg_iff] at hp hq ⊢
    rw [trailingCoeff_mul]; exact mul_nonneg hp hq
  IsOrderedRing.toIsStrictOrderedRing _

/-- The lowest coefficient decides the sign, here the constant term. -/
lemma posB_eq {p : 𝕜[X]} (h : p.coeff 0 ≠ 0) : posB p = posB (p.coeff 0) := by
  have h1 : p.trailingCoeff = p.coeff 0 := by
    rw [trailingCoeff, Nat.le_zero.1 (natTrailingDegree_le_of_ne_zero h)]
  have hp : p ≠ 0 := fun e => h (by rw [e, coeff_zero])
  unfold posB
  congr 1
  rw [eq_iff_iff, lt_iff_le_and_ne, lt_iff_le_and_ne, nonneg_iff, h1]
  exact and_congr Iff.rfl ⟨fun _ => h.symm, fun _ => hp.symm⟩

/-! ## Crossings pass to the constant terms -/

/-- The point of the constant terms. -/
def st (x : Fin 3 → 𝕜[X]) : Fin 3 → 𝕜 := fun i => (x i).coeff 0

/-- **A crossing over `𝕜[X]` gives a crossing of the constant terms.** -/
theorem _root_.QOU.MathlibExt.PL.Crosses.of_near {p q a b c : Fin 3 → 𝕜[X]}
    (h : Crosses p q a b c) : Crosses (st p) (st q) (st a) (st b) (st c) := by
  obtain ⟨s, t, u, v, w, hs, ht, hu, hv, hw, h0, h1, e⟩ := h
  have hN : s + t ≠ 0 := h0.ne'
  set n := (s + t).natTrailingDegree with hn
  have low : ∀ j < n, (s + t).coeff j = 0 := fun j hj => coeff_eq_zero_of_lt_natTrailingDegree hj
  have huv := add_nonneg hu hv
  rw [nonneg_iff] at hs ht hu hv hw huv
  obtain ⟨ls, lt⟩ := coeff_eq_zero_of_add hs ht low
  obtain ⟨luv, lw⟩ := coeff_eq_zero_of_add huv hw (by rwa [h1])
  obtain ⟨lu, lv⟩ := coeff_eq_zero_of_add hu hv luv
  have ex : ∀ {r : 𝕜[X]}, (∀ j < n, r.coeff j = 0) → ∀ x : 𝕜[X],
      (r * x).coeff n = r.coeff n * x.coeff 0 := by
    intro r hr x
    rw [coeff_mul, Finset.sum_eq_single (n, 0)]
    · rintro ⟨i, j⟩ hij hne
      rw [Finset.mem_antidiagonal] at hij
      dsimp only at hij ⊢
      have : i < n := by
        rcases Nat.eq_zero_or_pos j with rfl | hj
        · rw [add_zero] at hij; exact absurd (by rw [hij]) hne
        · omega
      rw [hr i this, zero_mul]
    · intro h; exact absurd (Finset.mem_antidiagonal.2 (by simp)) h
  refine ⟨s.coeff n, t.coeff n, u.coeff n, v.coeff n, w.coeff n, coeff_nonneg hs ls,
    coeff_nonneg ht lt, coeff_nonneg hu lu, coeff_nonneg hv lv, coeff_nonneg hw lw, ?_, ?_, ?_⟩
  · refine lt_of_le_of_ne (add_nonneg (coeff_nonneg hs ls) (coeff_nonneg ht lt)) fun h => hN ?_
    rw [← coeff_add] at h
    exact trailingCoeff_eq_zero.1 h.symm
  · rw [← coeff_add, ← coeff_add, ← coeff_add, h1]
  · funext i
    have := congrArg (fun x : Fin 3 → 𝕜[X] => (x i).coeff n) e
    simpa only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, coeff_add, ex ls, ex lt, ex lu, ex lv,
      ex lw, st] using this

/-! ## General position -/

/-- **The point `x + X (t, t², t³)`.** -/
noncomputable def near (x : Fin 3 → 𝕜) (t : ℕ) : Fin 3 → 𝕜[X] := fun i =>
  C (x i) + X * C ((t : 𝕜) ^ (i.val + 1))

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
@[simp] lemma st_near (x : Fin 3 → 𝕜) (t : ℕ) : st (near x t) = x := by
  funext i; simp [st, near]

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- The coefficient of `X³` in a product of three linear polynomials. -/
lemma coeff_three (a b c d e f : 𝕜) :
    ((C a + X * C b) * ((C c + X * C d) * (C e + X * C f))).coeff 3 = b * (d * f) := by
  have : (C a + X * C b) * ((C c + X * C d) * (C e + X * C f)) =
      C (a * (c * e)) + X * C (a * (c * f + d * e) + b * (c * e)) +
        X ^ 2 * C (a * (d * f) + b * (c * f + d * e)) + X ^ 3 * C (b * (d * f)) := by
    simp only [C_add, C_mul]; ring
  rw [this]
  simp only [coeff_add, coeff_X_pow_mul', coeff_X_mul, coeff_C]
  norm_num

/-- **Points with distinct tags are in general position.** -/
theorem generalPosition_near {ι : Type*} (x : ι → Fin 3 → 𝕜) {t : ι → ℕ}
    (ht : Function.Injective t) : GeneralPosition fun a => near (x a) (t a) := by
  rintro i j k l ⟨h1, h2, h3, h4, h5, h6⟩ h
  have ne : ∀ {a b}, a ≠ b → (t b : 𝕜) - t a ≠ 0 := fun hab e =>
    hab (ht (Nat.cast_injective (sub_eq_zero.1 e))).symm
  have sb : ∀ (a b : ι) (m : Fin 3), near (x a) (t a) m - near (x b) (t b) m =
      C (x a m - x b m) + X * C ((t a : 𝕜) ^ (m.val + 1) - (t b : 𝕜) ^ (m.val + 1)) := by
    intro a b m
    simp only [near, C_sub]; ring
  have h7 := congrArg (fun p : 𝕜[X] => p.coeff 3) h
  simp only [det4R, sb, mul_sub, coeff_sub, coeff_add, coeff_three, coeff_zero] at h7
  have h8 : ((t j : 𝕜) - t i) * (t k - t i) * (t l - t i) * (t k - t j) * (t l - t j) *
      (t l - t k) = 0 := by
    rw [← h7]; simp only [Fin.val_zero, Fin.val_one, Fin.val_two]; ring
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (ne h1) (ne h2)) (ne h3))
    (ne h4)) (ne h5)) (ne h6) h8

end QOU.MathlibExt.PL.Infinitesimal
