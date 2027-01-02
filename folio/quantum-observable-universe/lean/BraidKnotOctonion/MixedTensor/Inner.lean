import BraidKnotOctonion.MixedTensor.Frobenius

/-!
# The two-sided Hecke algebra with one pair of strands less

`TwoHecke.inner : H^r_{m,n}(t) → H^r_{m+1,n+1}(t)` maps `g_i` to `g_i`, `g*_j` to `g*_{j+1}` and `e` to the conjugate
`e_{m,2} = (g_m g*_1⁻¹) e (g_m g*_1⁻¹)⁻¹` of `e` (numbered from `1` as in the paper). Its image commutes with `e`
(`TwoHecke.e_mul_inner`), and it maps `T_ζ` to an element with `e · inner T_ζ = T_ζ'`, where `ζ'` has one more pair
contracted (`TwoHecke.e_mul_inner_std`).

The base ring is any commutative ring, `t` a unit, `r` any natural number.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.SchurWeyl QOU.SchurWeyl.HeckeFrobenius

/-! ## Words -/

section Words

variable {A : Type*} [Monoid A] {p P p' P' s S s' S' e : A}

/-- Two commuting pairs of generators with braid relations, their inverses, and `e` with the relation (K4). -/
structure Slides (p P p' P' s S s' S' e : A) : Prop where
  pP : p * P = 1
  Pp : P * p = 1
  pP' : p' * P' = 1
  Pp' : P' * p' = 1
  sS : s * S = 1
  Ss : S * s = 1
  sS' : s' * S' = 1
  Ss' : S' * s' = 1
  brp : p * p' * p = p' * p * p'
  brs : s * s' * s = s' * s * s'
  c1 : Commute p s
  c2 : Commute p s'
  c3 : Commute p' s
  c4 : Commute p' s'
  c5 : Commute e p'
  c6 : Commute e s'
  right : e * P * s * e * p = e * P * s * e * s
  left : p * (e * P * s * e) = s * (e * P * s * e)

theorem commute_inv {x : A} (h : Commute x p) (h1 : p * P = 1) (h2 : P * p = 1) : Commute x P := by
  change x * P = P * x
  calc x * P = P * p * (x * P) := by rw [h2, one_mul]
    _ = P * (x * p) * P := by rw [h.eq]; simp only [mul_assoc]
    _ = P * x := by simp only [mul_assoc]; rw [h1, mul_one]

theorem conj_braid (h2 : P * p = 1) (h3 : p' * P' = 1) (h : p * p' * p = p' * p * p') :
    P * p' * p = p' * p * P' := by
  calc P * p' * p = P * (p' * p * p') * P' := by simp only [mul_assoc]; rw [h3, mul_one]
    _ = P * p * (p' * p * P') := by rw [← h]; simp only [mul_assoc]
    _ = _ := by rw [h2, one_mul]

variable (H : Slides p P p' P' s S s' S' e)

include H

theorem Slides.conj1 : P * p' * p = p' * p * P' := conj_braid H.Pp H.pP' H.brp

theorem Slides.conj2 : s * s' * S = S' * s * s' := by
  calc s * s' * S = S' * (s' * s * s') * S := by simp only [← mul_assoc]; rw [H.Ss', one_mul]
    _ = S' * s * s' * (s * S) := by rw [← H.brs]; simp only [mul_assoc]
    _ = _ := by rw [H.sS, mul_one]

theorem Slides.conj3 : P * P' * p = p' * P * P' := by
  calc P * P' * p = P * P' * (p * p' * p) * P * P' := by
        simp only [mul_assoc]
        rw [← mul_assoc p P, H.pP, one_mul, H.pP', mul_one]
    _ = P * (P' * p') * p * p' * P * P' := by rw [H.brp]; simp only [mul_assoc]
    _ = _ := by rw [H.Pp', mul_one, H.Pp, one_mul]

theorem Slides.conj4 : P' * P * p' = p * P' * P := by
  calc P' * P * p' = P' * P * (p' * p * p') * P' * P := by
        simp only [mul_assoc]
        rw [← mul_assoc p' P', H.pP', one_mul, H.pP, mul_one]
    _ = P' * (P * p) * p' * p * P' * P := by rw [← H.brp]; simp only [mul_assoc]
    _ = _ := by rw [H.Pp, mul_one, H.Pp', one_mul]

theorem Slides.conj5 : s' * S * S' = S * S' * s := by
  calc s' * S * S' = S * (s * s' * S) * S' := by simp only [← mul_assoc]; rw [H.Ss, one_mul]
    _ = S * S' * s * (s' * S') := by rw [H.conj2]; simp only [mul_assoc]
    _ = _ := by rw [H.sS', mul_one]

/-- `c x c` for `c = p s⁻¹ e s p⁻¹` and `x = p'⁻¹ s'`. -/
theorem Slides.mid : (p * S * e * s * P) * P' * s' * (p * S * e * s * P) =
    (p * S * p' * S') * (e * P * s * e) * (P' * s' * s * P) := by
  have c7 := (commute_inv H.c3.symm H.pP' H.Pp').symm  -- P' s
  have c8 := (commute_inv H.c1.symm H.pP H.Pp).symm   -- P s
  have c9 := (commute_inv H.c2.symm H.pP H.Pp).symm   -- P s'
  have c10 := (commute_inv H.c4.symm H.pP' H.Pp').symm   -- P' s'
  have c11 := commute_inv H.c1 H.sS H.Ss -- p S
  have c12 := commute_inv H.c4 H.sS' H.Ss' -- p' S'
  have c13 := (commute_inv c8 H.sS H.Ss) -- P S
  have c14 := commute_inv c9 H.sS' H.Ss' -- P S'
  have c15 := commute_inv H.c5 H.pP' H.Pp'
  have c16 := commute_inv H.c6 H.sS' H.Ss'
  have h1 : s * P * P' * s' * p * S = p' * S' * (P * s) * (P' * s') := by
    calc s * P * P' * s' * p * S = s * (P * P') * (s' * p) * S := by simp only [mul_assoc]
      _ = s * (P * P' * p) * (s' * S) := by rw [← H.c2.eq]; simp only [mul_assoc]
      _ = (s * p') * P * (P' * s') * S := by rw [H.conj3]; simp only [mul_assoc]
      _ = p' * (s * P) * s' * (P' * S) := by rw [← H.c3.eq, c10.eq]; simp only [mul_assoc]
      _ = p' * P * (s * s' * S) * P' := by
        rw [← c8.eq, (commute_inv c7 H.sS H.Ss).eq]; simp only [mul_assoc]
      _ = p' * (P * S') * s * (s' * P') := by rw [H.conj2]; simp only [mul_assoc]
      _ = _ := by rw [c14.eq, ← c10.eq]; simp only [mul_assoc]
  calc _ = p * S * e * (s * P * P' * s' * p * S) * e * s * P := by simp only [mul_assoc]
    _ = p * S * (e * p') * S' * P * s * P' * (s' * e) * s * P := by rw [h1]; simp only [mul_assoc]
    _ = p * S * p' * (e * S') * P * s * (P' * e) * s' * s * P := by rw [H.c5.eq, ← H.c6.eq]; simp only [mul_assoc]
    _ = _ := by rw [c16.eq, ← c15.eq]; simp only [mul_assoc]

theorem Slides.slide_right : (p * S * e * s * P) * P' * s' * (p * S * e * s * P) * p' =
    (p * S * e * s * P) * P' * s' * (p * S * e * s * P) * s' := by
  have c9 := (commute_inv H.c2.symm H.pP H.Pp).symm   -- P s'
  have c10 := (commute_inv H.c4.symm H.pP' H.Pp').symm   -- P' s'
  have c7 := (commute_inv H.c3.symm H.pP' H.Pp').symm  -- P' s
  have h1 : (e * P * s * e) * (P' * s' * s * P) * p' = (e * P * s * e) * (P' * s' * s * P) * s' := by
    calc _ = (e * P * s * e) * (P' * s' * s) * (P * p') := by simp only [mul_assoc]
      _ = (e * P * s * e) * (s' * (s * P')) * (P * p') := by rw [c10.eq, mul_assoc s', c7.eq]
      _ = (e * P * s * e) * s' * s * (P' * P * p') := by simp only [mul_assoc]
      _ = (e * P * s * e) * s' * (s * p) * P' * P := by rw [H.conj4]; simp only [mul_assoc]
      _ = (e * P * s * e) * (s' * p) * s * P' * P := by rw [← H.c1.eq]; simp only [mul_assoc]
      _ = (e * P * s * e * p) * s' * s * P' * P := by rw [← H.c2.eq]; simp only [mul_assoc]
      _ = (e * P * s * e) * (s * s' * s) * P' * P := by rw [H.right]; simp only [mul_assoc]
      _ = (e * P * s * e) * s' * s * (s' * P') * P := by rw [H.brs]; simp only [mul_assoc]
      _ = (e * P * s * e) * s' * (s * P') * (s' * P) := by rw [← c10.eq]; simp only [mul_assoc]
      _ = (e * P * s * e) * (s' * P') * s * P * s' := by rw [← c7.eq, ← c9.eq]; simp only [mul_assoc]
      _ = _ := by rw [← c10.eq]; simp only [mul_assoc]
  rw [H.mid]
  calc _ = (p * S * p' * S') * ((e * P * s * e) * (P' * s' * s * P) * p') := by simp only [mul_assoc]
    _ = _ := by rw [h1]; simp only [mul_assoc]

theorem Slides.slide_left : p' * ((p * S * e * s * P) * P' * s' * (p * S * e * s * P)) =
    s' * ((p * S * e * s * P) * P' * s' * (p * S * e * s * P)) := by
  have c11 := commute_inv H.c1 H.sS H.Ss -- p S
  have c12 := commute_inv H.c4 H.sS' H.Ss' -- p' S'
  have c17 := commute_inv H.c3 H.sS H.Ss -- p' S
  have c18 := commute_inv H.c2 H.sS' H.Ss' -- p S'
  have h1 : p' * (p * S * p' * S') * (e * P * s * e) = s' * (p * S * p' * S') * (e * P * s * e) := by
    calc _ = p' * p * (S * p') * S' * (e * P * s * e) := by simp only [mul_assoc]
      _ = (p' * p * p') * S * S' * (e * P * s * e) := by rw [← c17.eq]; simp only [mul_assoc]
      _ = p * p' * (p * S) * S' * (e * P * s * e) := by rw [← H.brp]; simp only [mul_assoc]
      _ = p * p' * S * (p * S') * (e * P * s * e) := by rw [c11.eq]; simp only [mul_assoc]
      _ = p * p' * S * S' * (p * (e * P * s * e)) := by rw [c18.eq]; simp only [mul_assoc]
      _ = p * p' * (S * S' * s) * (e * P * s * e) := by rw [H.left]; simp only [mul_assoc]
      _ = p * (p' * s') * S * S' * (e * P * s * e) := by rw [← H.conj5]; simp only [mul_assoc]
      _ = (p * s') * (p' * S) * S' * (e * P * s * e) := by rw [H.c4.eq]; simp only [mul_assoc]
      _ = _ := by rw [H.c2.eq, c17.eq]; simp only [mul_assoc]
  rw [H.mid]
  calc _ = p' * (p * S * p' * S') * (e * P * s * e) * (P' * s' * s * P) := by simp only [mul_assoc]
    _ = _ := by rw [h1]; simp only [mul_assoc]

omit H in
/-- `e c = c e = e p⁻¹ s e`. -/
theorem e_mul_conj (pP : p * P = 1) (sS : s * S = 1) (Ss : S * s = 1) (c1 : Commute p s)
    (right : e * P * s * e * p = e * P * s * e * s) (left : p * (e * P * s * e) = s * (e * P * s * e))
    (hK : e * p * S * e = e * P * s * e) (hK' : e * s * P * e = e * P * s * e) :
    e * (p * S * e * s * P) = e * P * s * e ∧ (p * S * e * s * P) * e = e * P * s * e := by
  constructor
  · calc _ = (e * p * S * e) * s * P := by simp only [mul_assoc]
      _ = (e * P * s * e * p) * P := by rw [hK, right]
      _ = _ := by rw [mul_assoc, pP, mul_one]
  · calc _ = (p * S) * (e * s * P * e) := by simp only [mul_assoc]
      _ = S * (p * (e * P * s * e)) := by rw [hK', (commute_inv c1 sS Ss).eq]; simp only [mul_assoc]
      _ = _ := by rw [left, ← mul_assoc, Ss, one_mul]

end Words

/-! ## The homomorphism -/

namespace TwoHecke

variable {R : Type*} [CommRing R] (t : Rˣ) (r m n : ℕ)

theorem gi_mul_g {i : ℕ} (hi : i + 1 < m) : gi t r m n i * g t r m n i = 1 := by
  rw [gi, smul_mul_assoc, sub_mul, smul_mul_assoc, one_mul, (rels t r m n).quad i hi, add_sub_cancel_left, smul_smul,
    t.inv_mul, one_smul]

theorem gsi_mul_gs {j : ℕ} (hj : j + 1 < n) : gsi t r m n j * gs t r m n j = 1 := by
  rw [gsi, smul_mul_assoc, sub_mul, smul_mul_assoc, one_mul, (rels t r m n).quads j hj, add_sub_cancel_left, smul_smul,
    t.inv_mul, one_smul]

theorem ctr_one : ctr t r (m + 1) (n + 1) 1 =
    g t r (m + 1) (n + 1) (m - 1) * gsi t r (m + 1) (n + 1) 0 * e t r (m + 1) (n + 1) * gs t r (m + 1) (n + 1) 0 *
      gi t r (m + 1) (n + 1) (m - 1) := rfl

/-- `[r] (t − 1) = t^r − 1`. -/
theorem geom (r : ℕ) : (∑ k ∈ range r, (t : R) ^ k) * ((t : R) - 1) = (t : R) ^ r - 1 := geom_sum_mul _ _

variable {t r m n}

/-- `e g e* ` for `g⁻¹`: `e g_{m}⁻¹ e = t⁻¹ e`. -/
theorem e_gi_e (hm : 0 < m) : e t r (m + 1) (n + 1) * gi t r (m + 1) (n + 1) (m - 1) * e t r (m + 1) (n + 1) =
    ((t⁻¹ : Rˣ) : R) • e t r (m + 1) (n + 1) := by
  have H := rels t r (m + 1) (n + 1)
  have h1 := H.e_g_e (by omega) (by omega)
  rw [show m + 1 - 2 = m - 1 by omega] at h1
  rw [gi, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, h1, mul_smul_comm, mul_one, smul_mul_assoc,
    H.e_e (by omega) (by omega), smul_smul, mul_comm ((t : R) - 1) (∑ k ∈ range r, _), geom]
  module

theorem e_gsi_e (hn : 0 < n) : e t r (m + 1) (n + 1) * gsi t r (m + 1) (n + 1) 0 * e t r (m + 1) (n + 1) =
    ((t⁻¹ : Rˣ) : R) • e t r (m + 1) (n + 1) := by
  have H := rels t r (m + 1) (n + 1)
  have h1 := H.e_gs_e (by omega) (by omega)
  rw [gsi, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, h1, mul_smul_comm, mul_one, smul_mul_assoc,
    H.e_e (by omega) (by omega), smul_smul, mul_comm ((t : R) - 1) (∑ k ∈ range r, _), geom]
  module

theorem e_g_gsi_e (hm : 0 < m) (hn : 0 < n) :
    e t r (m + 1) (n + 1) * g t r (m + 1) (n + 1) (m - 1) * gsi t r (m + 1) (n + 1) 0 * e t r (m + 1) (n + 1) =
      e t r (m + 1) (n + 1) * gi t r (m + 1) (n + 1) (m - 1) * gs t r (m + 1) (n + 1) 0 * e t r (m + 1) (n + 1) := by
  have H := rels t r (m + 1) (n + 1)
  have h1 := H.e_g_e (by omega) (by omega)
  rw [show m + 1 - 2 = m - 1 by omega] at h1
  have h2 := H.e_gs_e (by omega) (by omega)
  rw [gsi, gi]
  generalize e t r (m + 1) (n + 1) = E at *
  generalize g t r (m + 1) (n + 1) (m - 1) = P at *
  generalize gs t r (m + 1) (n + 1) 0 = S at *
  simp only [mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_one, h1, h2]

/-! ### The relations for the conjugate of `e` -/

theorem gi_g_comm {i j : ℕ} (hij : j + 1 < i) (hi : i + 1 < m) :
    Commute (gi t r m n i) (g t r m n j) := by
  have h : Commute (g t r m n i) (g t r m n j) := ((rels t r m n).comm j i hij hi).symm
  exact ((h.sub_left ((Commute.one_left _).smul_left _)).smul_left _)

theorem gs_gsi_comm {i j : ℕ} (hij : i + 1 < j) (hj : j + 1 < n) : Commute (gs t r m n j) (gsi t r m n i) := by
  have h : Commute (gs t r m n j) (gs t r m n i) := ((rels t r m n).comms i j hij hj).symm
  exact ((h.sub_right ((Commute.one_right _).smul_right _)).smul_right _)

theorem gi_gs_comm {i j : ℕ} (hi : i + 1 < m) (hj : j + 1 < n) : Commute (gi t r m n i) (gs t r m n j) := by
  have h : Commute (g t r m n i) (gs t r m n j) := (rels t r m n).mixed i j hi hj
  exact ((h.sub_left ((Commute.one_left _).smul_left _)).smul_left _)

theorem g_gsi_comm {i j : ℕ} (hi : i + 1 < m) (hj : j + 1 < n) : Commute (g t r m n i) (gsi t r m n j) := by
  have h : Commute (g t r m n i) (gs t r m n j) := (rels t r m n).mixed i j hi hj
  exact ((h.sub_right ((Commute.one_right _).smul_right _)).smul_right _)

theorem slides (hm : 1 < m) (hn : 1 < n) :
    Slides (g t r (m + 1) (n + 1) (m - 1)) (gi t r (m + 1) (n + 1) (m - 1)) (g t r (m + 1) (n + 1) (m - 2))
      (gi t r (m + 1) (n + 1) (m - 2)) (gs t r (m + 1) (n + 1) 0) (gsi t r (m + 1) (n + 1) 0) (gs t r (m + 1) (n + 1) 1)
      (gsi t r (m + 1) (n + 1) 1) (e t r (m + 1) (n + 1)) := by
  have H := rels t r (m + 1) (n + 1)
  have h1 := H.braid (m - 2) (by omega)
  have h2 := H.slide_right (by omega) (by omega)
  have h3 := H.slide_left (by omega) (by omega)
  rw [show m - 2 + 1 = m - 1 by omega] at h1
  rw [show m + 1 - 2 = m - 1 by omega] at h2 h3
  exact
  { pP := g_mul_gi t r _ _ (by omega)
    Pp := gi_mul_g t r _ _ (by omega)
    pP' := g_mul_gi t r _ _ (by omega)
    Pp' := gi_mul_g t r _ _ (by omega)
    sS := gs_mul_gsi t r _ _ (by omega)
    Ss := gsi_mul_gs t r _ _ (by omega)
    sS' := gs_mul_gsi t r _ _ (by omega)
    Ss' := gsi_mul_gs t r _ _ (by omega)
    brp := h1
    brs := (H.braids 0 (by omega)).symm
    c1 := H.mixed _ _ (by omega) (by omega)
    c2 := H.mixed _ _ (by omega) (by omega)
    c3 := H.mixed _ _ (by omega) (by omega)
    c4 := H.mixed _ _ (by omega) (by omega)
    c5 := H.e_comm _ (by omega) (by omega)
    c6 := H.e_comms _ (by omega) (by omega) (by omega)
    right := h2
    left := by simpa only [gi, mul_assoc] using h3 }

/-- `c p' c` for `c = p s⁻¹ x s p⁻¹`. -/
theorem conj_g_conj {A : Type*} [Ring A] [Algebra R A] {p P p' P' s S x : A} {c : R} (Pp : P * p = 1)
    (pP' : p' * P' = 1) (Pp' : P' * p' = 1) (sS : s * S = 1) (Ss : S * s = 1) (brp : p * p' * p = p' * p * p')
    (c1 : Commute p s) (c3 : Commute p' s) (c5 : Commute x p') (h : x * p * x = c • x) :
    (p * S * x * s * P) * p' * (p * S * x * s * P) = c • (p * S * x * s * P) := by
  have c17 := (commute_inv c3 sS Ss)
  have c18 := (commute_inv c17.symm pP' Pp').symm
  have c5' := commute_inv c5 pP' Pp'
  have h1 : s * P * p' * p * S = p' * p * P' := by
    calc _ = s * (P * p' * p) * S := by simp only [mul_assoc]
      _ = (s * p') * p * (P' * S) := by rw [conj_braid Pp pP' brp]; simp only [mul_assoc]
      _ = p' * (s * p) * S * P' := by rw [← c3.eq, c18.eq]; simp only [mul_assoc]
      _ = p' * p * (s * S) * P' := by rw [← c1.eq]; simp only [mul_assoc]
      _ = _ := by rw [sS, mul_one]
  have h2 : x * (p' * p * P') * x = c • x := by
    calc _ = (x * p') * p * (P' * x) := by simp only [mul_assoc]
      _ = p' * (x * p * x) * P' := by rw [c5.eq, ← c5'.eq]; simp only [mul_assoc]
      _ = c • (p' * x * P') := by rw [h, mul_smul_comm, smul_mul_assoc]
      _ = _ := by rw [← c5.eq, mul_assoc, pP', mul_one]
  calc _ = p * S * (x * (s * P * p' * p * S) * x) * s * P := by simp only [mul_assoc]
    _ = _ := by rw [h1, h2]; simp only [mul_smul_comm, smul_mul_assoc]

/-- `c² = [r] c`. -/
theorem conj_mul_conj {A : Type*} [Ring A] [Algebra R A] {p P s S x : A} {c : R} (Pp : P * p = 1) (sS : s * S = 1)
    (h : x * x = c • x) : (p * S * x * s * P) * (p * S * x * s * P) = c • (p * S * x * s * P) := by
  calc _ = p * S * (x * (s * (P * p) * S) * x) * s * P := by simp only [mul_assoc]
    _ = _ := by rw [Pp, mul_one, sS, mul_one, h]; simp only [mul_smul_comm, smul_mul_assoc]

/-- `c s' c` for `c = p s⁻¹ x s p⁻¹`. -/
theorem conj_gs_conj {A : Type*} [Ring A] [Algebra R A] {p P s S s' S' x : A} {c : R} (pP : p * P = 1) (Pp : P * p = 1)
    (sS : s * S = 1) (sS' : s' * S' = 1) (Ss' : S' * s' = 1) (brs : s * s' * s = s' * s * s') (c2 : Commute p s')
    (c6 : Commute x s') (h : x * s * x = c • x) :
    (p * S * x * s * P) * s' * (p * S * x * s * P) = c • (p * S * x * s * P) := by
  have c9 := (commute_inv c2.symm pP Pp).symm
  have c6' := commute_inv c6 sS' Ss'
  have h1 : s * P * s' * p * S = S' * s * s' := by
    calc _ = s * (P * s') * p * S := by simp only [mul_assoc]
      _ = s * s' * (P * p) * S := by rw [c9.eq]; simp only [mul_assoc]
      _ = S' * (s' * s * s') * S := by rw [Pp, mul_one]; simp only [← mul_assoc]; rw [Ss', one_mul]
      _ = S' * s * s' * (s * S) := by rw [← brs]; simp only [mul_assoc]
      _ = _ := by rw [sS, mul_one]
  have h2 : x * (S' * s * s') * x = c • x := by
    calc _ = (x * S') * s * (s' * x) := by simp only [mul_assoc]
      _ = S' * (x * s * x) * s' := by rw [c6'.eq, ← c6.eq]; simp only [mul_assoc]
      _ = c • (S' * x * s') := by rw [h, mul_smul_comm, smul_mul_assoc]
      _ = _ := by rw [← c6'.eq, mul_assoc, Ss', mul_one]
  calc _ = p * S * (x * (s * P * s' * p * S) * x) * s * P := by simp only [mul_assoc]
    _ = _ := by rw [h1, h2]; simp only [mul_smul_comm, smul_mul_assoc]

/-- An element that commutes with `p, s, x` and the inverses commutes with the conjugate. -/
theorem commute_conj {A : Type*} [Monoid A] {p P s S x y : A} (h1 : Commute y p) (h2 : Commute y S) (h3 : Commute y x)
    (h4 : Commute y s) (h5 : Commute y P) : Commute (p * S * x * s * P) y :=
  ((((h1.mul_right h2).mul_right h3).mul_right h4).mul_right h5).symm

/-- **The relations for `g_i`, `g*_{j+1}` and the conjugate of `e`.** -/
theorem inner_rels : Rels t r m n (g t r (m + 1) (n + 1)) (fun j => gs t r (m + 1) (n + 1) (j + 1)) (ctr t r (m + 1) (n + 1) 1) := by
  have H := rels t r (m + 1) (n + 1)
  rw [ctr_one]
  constructor
  · exact fun i j h1 h2 => H.comm i j h1 (by omega)
  · exact fun i j h1 h2 => H.comms _ _ (by omega) (by omega)
  · exact fun i h => H.braid i (by omega)
  · exact fun i h => H.braids _ (by omega)
  · exact fun i h => H.quad i (by omega)
  · exact fun i h => H.quads _ (by omega)
  · exact fun i j h1 h2 => H.mixed _ _ (by omega) (by omega)
  · intro i h1 h2
    have c1 : Commute (g t r (m + 1) (n + 1) i) (g t r (m + 1) (n + 1) (m - 1)) := H.comm _ _ (by omega) (by omega)
    exact commute_conj c1 (g_gsi_comm (by omega) (by omega)) (H.e_comm _ (by omega) (by omega)).symm
      (H.mixed _ _ (by omega) (by omega)) (gi_g_comm (by omega) (by omega)).symm
  · intro j h0 h1 h2
    exact commute_conj (H.mixed _ _ (by omega) (by omega)).symm
      (gs_gsi_comm (by omega) (by omega))
      (H.e_comms _ (by omega) (by omega) (by omega)).symm (H.comms 0 (j + 1) (by omega) (by omega)).symm
      (gi_gs_comm (by omega) (by omega)).symm
  · intro h1 h2
    have h3 := H.e_g_e (by omega) (by omega)
    have h4 := H.braid (m - 2) (by omega)
    rw [show m + 1 - 2 = m - 1 by omega] at h3
    rw [show m - 2 + 1 = m - 1 by omega] at h4
    exact conj_g_conj (gi_mul_g t r _ _ (by omega)) (g_mul_gi t r _ _ (by omega)) (gi_mul_g t r _ _ (by omega))
      (gs_mul_gsi t r _ _ (by omega)) (gsi_mul_gs t r _ _ (by omega)) h4 (H.mixed _ _ (by omega) (by omega))
      (H.mixed _ _ (by omega) (by omega)) (H.e_comm _ (by omega) (by omega)) h3
  · intro h1 h2
    have h3 := H.e_gs_e (by omega) (by omega)
    exact conj_gs_conj (g_mul_gi t r _ _ (by omega)) (gi_mul_g t r _ _ (by omega)) (gs_mul_gsi t r _ _ (by omega))
      (gs_mul_gsi t r _ _ (by omega)) (gsi_mul_gs t r _ _ (by omega)) (H.braids 0 (by omega)).symm
      (H.mixed _ _ (by omega) (by omega)) (H.e_comms _ (by omega) (by omega) (by omega)) h3
  · intro h1 h2
    exact conj_mul_conj (gi_mul_g t r _ _ (by omega)) (gs_mul_gsi t r _ _ (by omega)) (H.e_e (by omega) (by omega))
  · intro h1 h2
    have h := (slides (t := t) (r := r) h1 h2).slide_right
    rw [mul_assoc _ _ (gs t r (m + 1) (n + 1) 1)] at h
    simpa only [mul_assoc, gi] using h
  · intro h1 h2
    have h := (slides (t := t) (r := r) h1 h2).slide_left
    simpa only [mul_assoc, gi] using h

/-- **The homomorphism `H^r_{m,n}(t) → H^r_{m+1,n+1}(t)`.** -/
noncomputable def inner (t : Rˣ) (r m n : ℕ) : TwoHecke t r m n →ₐ[R] TwoHecke t r (m + 1) (n + 1) := ofRels inner_rels

theorem inner_g {i : ℕ} (hi : i + 1 < m) : inner t r m n (g t r m n i) = g t r (m + 1) (n + 1) i := ofRels_g _ hi

theorem inner_gs {j : ℕ} (hj : j + 1 < n) : inner t r m n (gs t r m n j) = gs t r (m + 1) (n + 1) (j + 1) := ofRels_gs _ hj

theorem inner_e (hm : 0 < m) (hn : 0 < n) : inner t r m n (e t r m n) = ctr t r (m + 1) (n + 1) 1 := ofRels_e _ hm hn

theorem inner_gi {i : ℕ} (hi : i + 1 < m) : inner t r m n (gi t r m n i) = gi t r (m + 1) (n + 1) i := by
  rw [gi, map_smul, map_sub, map_smul, map_one, inner_g hi, gi]

theorem inner_gsi {j : ℕ} (hj : j + 1 < n) : inner t r m n (gsi t r m n j) = gsi t r (m + 1) (n + 1) (j + 1) := by
  rw [gsi, map_smul, map_sub, map_smul, map_one, inner_gs hj, gsi]

theorem inner_ctr : ∀ {k : ℕ}, k < m → k < n → inner t r m n (ctr t r m n k) = ctr t r (m + 1) (n + 1) (k + 1)
  | 0, hm, hn => inner_e hm hn
  | k + 1, hm, hn => by
    rw [ctr, map_mul, map_mul, map_mul, map_mul, inner_g (by omega), inner_gsi hn, inner_ctr (by omega) (by omega),
      inner_gs hn, inner_gi (by omega), ctr.eq_2 t r (m + 1) (n + 1) (k + 1), show m + 1 - 2 - (k + 1) = m - 2 - k by omega]

/-- `e` times the conjugate of `e`. -/
theorem e_mul_ctr_one (hm : 0 < m) (hn : 0 < n) :
    e t r (m + 1) (n + 1) * ctr t r (m + 1) (n + 1) 1 = e t r (m + 1) (n + 1) * gi t r (m + 1) (n + 1) (m - 1) *
        gs t r (m + 1) (n + 1) 0 * e t r (m + 1) (n + 1) ∧
      ctr t r (m + 1) (n + 1) 1 * e t r (m + 1) (n + 1) = e t r (m + 1) (n + 1) * gi t r (m + 1) (n + 1) (m - 1) *
        gs t r (m + 1) (n + 1) 0 * e t r (m + 1) (n + 1) := by
  have H := rels t r (m + 1) (n + 1)
  have h2 := H.slide_right (by omega) (by omega)
  have h3 := H.slide_left (by omega) (by omega)
  rw [show m + 1 - 2 = m - 1 by omega] at h2 h3
  rw [ctr_one]
  refine e_mul_conj (g_mul_gi t r _ _ (by omega)) (gs_mul_gsi t r _ _ (by omega)) (gsi_mul_gs t r _ _ (by omega))
    (H.mixed _ _ (by omega) (by omega)) h2 (by simpa only [gi, mul_assoc] using h3) (e_g_gsi_e hm hn) ?_
  rw [mul_assoc _ (gs _ _ _ _ _), ← (gi_gs_comm (by omega) (by omega)).eq, ← mul_assoc]

/-- **`e` commutes with the image.** -/
theorem e_mul_inner (x : TwoHecke t r m n) : Commute (e t r (m + 1) (n + 1)) (inner t r m n x) := by
  have H := rels t r (m + 1) (n + 1)
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective R (TwoRel t r m n) x
  induction x using FreeAlgebra.induction with
  | grade0 c => rw [AlgHom.commutes, AlgHom.commutes]; exact (Algebra.commutes c _).symm
  | grade1 x =>
    cases x with
    | g i h =>
      have h1 : RingQuot.mkAlgHom R (TwoRel t r m n) (FreeAlgebra.ι R (.g i h)) = g t r m n i := by rw [g, fG, dif_pos h]; rfl
      rw [h1, inner_g h]; exact H.e_comm i (by omega) (by omega)
    | gs j h =>
      have h1 : RingQuot.mkAlgHom R (TwoRel t r m n) (FreeAlgebra.ι R (.gs j h)) = gs t r m n j := by rw [gs, fGs, dif_pos h]; rfl
      rw [h1, inner_gs h]; exact H.e_comms _ (by omega) (by omega) (by omega)
    | e h =>
      have h1 : RingQuot.mkAlgHom R (TwoRel t r m n) (FreeAlgebra.ι R (.e h)) = e t r m n := by rw [e, fE, dif_pos h]; rfl
      rw [h1, inner_e h.1 h.2]
      exact (e_mul_ctr_one h.1 h.2).1.trans (e_mul_ctr_one h.1 h.2).2.symm
  | mul a b ha hb => rw [map_mul, map_mul]; exact ha.mul_right hb
  | add a b ha hb => rw [map_add, map_add]; exact ha.add_right hb

/-- **`e · inner T_ζ` is the standard element with one more pair contracted.** -/
theorem e_mul_inner_std {h : ℕ} {l l' : List ℕ} (hm : size l + h = m) (hn : size l' + h = n) :
    e t r (m + 1) (n + 1) * inner t r m n (std t r m n h l l') = std t r (m + 1) (n + 1) (h + 1) l l' := by
  have h1 : inner t r m n (cycles (g t r m n) l) = cycles (g t r (m + 1) (n + 1)) l := by
    rw [map_cycles]; exact cycles_congr fun i hi => inner_g (by omega)
  have h2 : inner t r m n (run (ctr t r m n) h) = run (fun k => ctr t r (m + 1) (n + 1) (k + 1)) h := by
    rw [map_run]; exact run_congr fun k hk => inner_ctr (by omega) (by omega)
  have h3 : inner t r m n (cycles (fun j => gsi t r m n (h + j)) l') =
      cycles (fun j => gsi t r (m + 1) (n + 1) (h + 1 + j)) l' := by
    rw [map_cycles]
    refine cycles_congr fun j hj => ?_
    rw [inner_gsi (by omega), show h + j + 1 = h + 1 + j by omega]
  have h4 := (e_mul_inner (t := t) (r := r) (n := n) (cycles (g t r m n) l)).eq
  rw [h1] at h4
  rw [std, std, map_mul, map_mul, h1, h2, h3, run_succ', ← mul_assoc, ← mul_assoc, h4]
  simp only [mul_assoc]
  rfl

end TwoHecke

end QOU.SchurWeyl.MixedTensor
