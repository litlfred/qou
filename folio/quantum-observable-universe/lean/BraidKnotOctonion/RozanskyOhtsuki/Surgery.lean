/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.Comparison

/-!
# The surgery formula over the cyclotomic ring

`IsSurgeryInvariant` is the surgery formula (1.6) for the invariant `Z'(M; k)`, over a domain with a
primitive root of unity `ζ` of odd prime order. The phases and the power of `K` in (1.6) are
replaced by the Gauss sums of the signs of the framings. The form with complex numbers is proved to
be equivalent in `QOU.Transcendental.BraidKnotOctonion.RozanskyOhtsuki.SurgeryFormula`.

Completing the squares in the colours turns the formula into the Gauss sum `arithSum`, with the
factor `|H|` times the Legendre symbol of `|H|`, where `|H|` is the product of the absolute values
of the framings.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset MathlibExt MathlibExt.GaussianComparison

variable {p : ℕ} [hp : Fact p.Prime]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {R : Type*} [CommRing R] [IsDomain R]
variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

/-- The value of the coloured Jones polynomial at the colours `2 b_j + 1`, for residues `b_j`. -/
noncomputable def valueAt (L : ColouredJones ι) (b : ι → ZMod p) : R :=
  atRoot hζ (L.J fun j => (b j).val)

/-- The coloured Jones polynomial at `ζ` depends on the residues of the colours only. -/
theorem atRoot_J (h2 : p ≠ 2) (L : ColouredJones ι) (β : ι → ℤ) :
    atRoot hζ (L.J β) = valueAt hζ L fun j => (β j : ZMod p) := by
  have h1 : ∀ (β : ι → ℤ) i, atRoot hζ (L.J (Function.update β i (β i + p))) =
      atRoot hζ (L.J β) := by
    intro β i
    obtain ⟨g, hg⟩ := L.periodic p hp.out h2 β i
    have h3 : atRoot hζ (Polynomial.toLaurent (Polynomial.cyclotomic p ℤ)) = 0 := by
      rw [atRoot, LaurentPolynomial.eval₂_toLaurent]
      have := hζ.isRoot_cyclotomic hp.out.pos
      rwa [Polynomial.IsRoot.def, ← Polynomial.map_cyclotomic_int, Polynomial.eval_map] at this
    rw [← sub_eq_zero, ← map_sub, hg, map_mul, h3, mul_zero]
  have h4 : ∀ (n : ℤ) (β : ι → ℤ) i, atRoot hζ (L.J (Function.update β i (β i + p * n))) =
      atRoot hζ (L.J β) := by
    intro n β i
    induction n with
    | zero => simp
    | succ n ih =>
      have := h1 (Function.update β i (β i + p * n)) i
      rw [Function.update_idem, Function.update_self, ih] at this
      rw [← this]; congr 3; ring
    | pred n ih =>
      have := h1 (Function.update β i (β i + p * (-n - 1))) i
      rw [Function.update_idem, Function.update_self] at this
      rw [← this, ← ih]; congr 3; ring
  have h5 : ∀ s : Finset ι, atRoot hζ (L.J fun j => if j ∈ s then ((β j : ZMod p).val : ℤ)
      else β j) = atRoot hζ (L.J β) := by
    intro s
    induction s using Finset.cons_induction with
    | empty => simp
    | cons i s hi ih =>
      rw [← ih]
      have hdvd : (p : ℤ) ∣ ((β i : ZMod p).val : ℤ) - β i := by
        rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, Int.cast_sub, Int.cast_natCast,
          ZMod.natCast_zmod_val, sub_self]
      obtain ⟨n, hn⟩ := hdvd
      rw [← h4 n (fun j => if j ∈ s then ((β j : ZMod p).val : ℤ) else β j) i]
      congr 3
      funext j
      by_cases hj : j = i
      · subst hj
        rw [Function.update_self, if_pos (mem_cons_self _ _), if_neg hi]; omega
      · rw [Function.update_of_ne hj]
        simp only [mem_cons, hj, false_or]
  have := h5 univ
  simp only [mem_univ, if_true] at this
  exact this.symm

/-- The value changes sign under `b_i ↦ -1 - b_i`. -/
theorem valueAt_odd (h2 : p ≠ 2) (L : ColouredJones ι) (b : ι → ZMod p) (i : ι) :
    valueAt hζ L (Function.update b i (-1 - b i)) = -valueAt hζ L b := by
  have h1 := congrArg (atRoot hζ) (L.odd (fun j => (b j).val) i)
  rw [map_neg, atRoot_J hζ h2] at h1
  refine Eq.trans ?_ h1
  congr 1
  funext j
  by_cases hj : j = i
  · subst hj
    rw [Function.update_self, Function.update_self]
    push_cast; rw [ZMod.natCast_zmod_val]; ring
  · rw [Function.update_of_ne hj, Function.update_of_ne hj, Int.cast_natCast,
      ZMod.natCast_zmod_val]

/-- **The invariant of the surgered manifold.** The element `z` is the invariant `Z'(M; k)` of
(1.6), for the manifold given by surgery with framings `f` on the link, normalised by the Gauss
sums of the signs of the framings. The sum runs over the residues `b_j` of the colours
`α_j = 2 b_j + 1`. -/
def IsSurgeryInvariant (L : ColouredJones ι) (f : ι → ℤ) (z : R) : Prop :=
  (∏ j, 2 * quad hζ ((f j).sign : ZMod p)) * z =
    ∑ b : ι → ZMod p, (∏ j, ((f j).sign : R) *
      chr hζ (3 * 4⁻¹ * (f j).sign + f j * (b j ^ 2 + b j)) *
        (chr hζ (-(b j + 2⁻¹)) - chr hζ (b j + 2⁻¹))) * valueAt hζ L b

omit [IsDomain R] in
/-- The oddness of the summand removes one factor `2` for every component. -/
theorem sum_antisymm (J : (ι → ZMod p) → R)
    (hJ : ∀ b i, J (Function.update b i (-1 - b i)) = -J b) (g P : ι → ZMod p → R)
    (hg : ∀ j b, g j (-1 - b) = g j b) (s : Finset ι) :
    ∑ b : ι → ZMod p, (∏ j, if j ∈ s then g j (b j) * (P j (b j) - P j (-1 - b j)) else
      g j (b j) * P j (b j)) * J b =
        2 ^ s.card * ∑ b : ι → ZMod p, (∏ j, g j (b j) * P j (b j)) * J b := by
  induction s using Finset.cons_induction with
  | empty => simp
  | cons i s hi ih =>
    let H : (ι → ZMod p) → R := fun b => ∏ j ∈ univ.erase i, if j ∈ s then
      g j (b j) * (P j (b j) - P j (-1 - b j)) else g j (b j) * P j (b j)
    have hH : ∀ b x, H (Function.update b i x) = H b := fun b x =>
      prod_congr rfl fun j hj => by rw [Function.update_of_ne (ne_of_mem_erase hj)]
    have e1 : ∀ b : ι → ZMod p, (∏ j, if j ∈ cons i s hi then
        g j (b j) * (P j (b j) - P j (-1 - b j)) else g j (b j) * P j (b j)) =
          g i (b i) * (P i (b i) - P i (-1 - b i)) * H b := by
      intro b
      rw [← mul_prod_erase univ _ (mem_univ i), if_pos (mem_cons_self _ _)]
      congr 1
      refine prod_congr rfl fun j hj => ?_
      simp only [mem_cons, ne_of_mem_erase hj, false_or]
    have e2 : ∀ b : ι → ZMod p, (∏ j, if j ∈ s then
        g j (b j) * (P j (b j) - P j (-1 - b j)) else g j (b j) * P j (b j)) =
          g i (b i) * P i (b i) * H b := by
      intro b
      rw [← mul_prod_erase univ _ (mem_univ i), if_neg hi]
    simp_rw [e2] at ih
    simp_rw [e1]
    let σ : (ι → ZMod p) → (ι → ZMod p) := fun b => Function.update b i (-1 - b i)
    have hσ : Function.Involutive σ := by
      intro b
      simp only [σ, Function.update_idem, Function.update_self, sub_sub_cancel,
        Function.update_eq_self]
    have e3 : ∑ b : ι → ZMod p, g i (b i) * P i (-1 - b i) * H b * J b =
        -∑ b : ι → ZMod p, g i (b i) * P i (b i) * H b * J b := by
      rw [← Equiv.sum_comp hσ.toPerm, ← sum_neg_distrib]
      refine sum_congr rfl fun b _ => ?_
      simp only [Function.Involutive.coe_toPerm, σ]
      rw [Function.update_self, hH, hJ, hg, sub_sub_cancel]
      ring
    have e4 : ∑ b : ι → ZMod p, g i (b i) * (P i (b i) - P i (-1 - b i)) * H b * J b =
        ∑ b : ι → ZMod p, g i (b i) * P i (b i) * H b * J b -
          ∑ b : ι → ZMod p, g i (b i) * P i (-1 - b i) * H b * J b := by
      rw [← sum_sub_distrib]; exact sum_congr rfl fun b _ => by ring
    rw [card_cons, pow_succ, mul_right_comm, ← ih, e4, e3]
    ring

variable [Algebra ℚ R]

/-- The Gauss sums of `f` and of its sign differ by the Legendre symbol of `|f|`. -/
theorem quadInv_eq (h2 : p ≠ 2) {f : ℤ} (hf : ¬ (p : ℤ) ∣ f) :
    quadInv hζ (f : ZMod p) = (quadraticChar (ZMod p) ((|f| : ℤ) : ZMod p) : R) *
      quadInv hζ (f.sign : ZMod p) := by
  have hf0 : f ≠ 0 := fun h => hf (h ▸ dvd_zero _)
  have hfp : (f : ZMod p) ≠ 0 := intCast_ne_zero' hf
  have hsa : ((f.sign : ℤ) : ZMod p) * ((|f| : ℤ) : ZMod p) = f := by
    rw [← Int.cast_mul, Int.sign_mul_abs]
  have hs : ((f.sign : ℤ) : ZMod p) ≠ 0 := left_ne_zero_of_mul (hsa ▸ hfp)
  have ha : ((|f| : ℤ) : ZMod p) ≠ 0 := right_ne_zero_of_mul (hsa ▸ hfp)
  have h3 := quad_eq hζ h2 hfp
  have h4 := quad_eq hζ h2 hs
  have h5 := quad_mul_quadInv hζ h2 hfp
  have h6 := quad_mul_quadInv hζ h2 hs
  have h7 : (quadraticChar (ZMod p) ((|f| : ℤ) : ZMod p) : R) ^ 2 = 1 := by
    rw [← Int.cast_pow, quadraticChar_sq_one ha, Int.cast_one]
  rw [← hsa, map_mul, Int.cast_mul, hsa] at h3
  set χ := (quadraticChar (ZMod p) ((|f| : ℤ) : ZMod p) : R)
  linear_combination (-quadInv hζ (f : ZMod p)) * h6 + χ * quadInv hζ (f.sign : ZMod p) * h5 -
    χ * quadInv hζ (f.sign : ZMod p) * quadInv hζ (f : ZMod p) * h3 +
    χ ^ 2 * quadInv hζ (f.sign : ZMod p) * quadInv hζ (f : ZMod p) * h4 -
    quadInv hζ (f.sign : ZMod p) * quadInv hζ (f : ZMod p) * quad hζ (f.sign : ZMod p) * h7

omit [IsDomain R] [Algebra ℚ R] in
/-- Completing the square in one variable. -/
theorem phase_eq (h2 : p ≠ 2) {f : ℤ} (hf : ¬ (p : ℤ) ∣ f) (b : ZMod p) :
    chr hζ (3 * 4⁻¹ * (f.sign : ZMod p) + f * (b ^ 2 + b)) * chr hζ (-(b + 2⁻¹)) =
      chr hζ (red p (phaseR h2 hf)) * chr hζ (f * (b + red p (shiftR h2 hf)) ^ 2) := by
  have h3 := red_f_mul h2 hf
  have h4 := red_two_mul h2 hf
  have h20 : (2 : ZMod p) ≠ 0 := two_ne_zero_of h2
  have h5 : (2 : ZMod p)⁻¹ = red p (halfR h2 hf) := inv_eq_of_mul_eq_one_right h4
  have h6 : (4 : ZMod p)⁻¹ = red p (halfR h2 hf) ^ 2 := by
    rw [← h5, show (4 : ZMod p) = 2 ^ 2 by norm_num, inv_pow]
  rw [← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul]
  congr 1
  rw [h5, h6, phaseR, shiftR, map_mul, map_mul, map_pow, map_sub, map_sub, map_sub, map_mul,
    map_one, map_intCast, map_intCast, show red p 3 = 3 from map_ofNat _ 3]
  set H := red p (halfR h2 hf)
  set g := red p (invR h2 hf)
  linear_combination (b + H - f * b) * h4 - (H ^ 2 * g - 2 * b * H - 2 * H ^ 2) * h3

/-- The sum over the residues of the colours, after completing the squares. -/
noncomputable def squareSum (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) : R :=
  ∑ b : ι → ZMod p, (∏ j, chr hζ (f j * (b j + red p (shiftR h2 (hf j))) ^ 2)) * valueAt hζ L b

/-- The surgery formula with completed squares, before the Gauss sums of the framings are
compared with those of their signs. -/
theorem invariant_eq_squareSum (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) {z : R} (hz : IsSurgeryInvariant hζ L f z) :
    (∏ j, quad hζ ((f j).sign : ZMod p)) * z =
      (∏ j, ((f j).sign : R) * chr hζ (red p (phaseR h2 (hf j)))) * squareSum hζ h2 L hf := by
  have h20 : (2 : R) ≠ 0 := by
    have : CharZero R := algebraRat.charZero R
    exact two_ne_zero
  have h3 := sum_antisymm (valueAt hζ L) (valueAt_odd hζ h2 L)
    (fun j b => ((f j).sign : R) * chr hζ (3 * 4⁻¹ * (f j).sign + f j * (b ^ 2 + b)))
    (fun _ b => chr hζ (-(b + 2⁻¹))) (fun j b => by
      beta_reduce; congr 3; ring) univ
  simp only [mem_univ, if_true, card_univ] at h3
  have h5 : ∀ b : ZMod p, -(-1 - b + 2⁻¹) = b + 2⁻¹ := fun b => by
    have := mul_inv_cancel₀ (two_ne_zero_of (p := p) h2)
    linear_combination -this
  simp only [h5] at h3
  unfold IsSurgeryInvariant at hz
  rw [h3, prod_mul_distrib, prod_const, card_univ, mul_assoc] at hz
  have h6 := mul_left_cancel₀ (pow_ne_zero _ h20) hz
  rw [h6, squareSum, mul_sum]
  refine sum_congr rfl fun b _ => ?_
  rw [← mul_assoc, ← prod_mul_distrib]
  congr 1
  refine prod_congr rfl fun j _ => ?_
  rw [mul_assoc, phase_eq hζ h2 (hf j), mul_assoc]

/-- **The surgery formula after completing the squares.** -/
theorem invariant_eq (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) {z : R} (hz : IsSurgeryInvariant hζ L f z) :
    ((∏ j, |f j| : ℤ) : R) * (quadraticChar (ZMod p) ((∏ j, |f j| : ℤ) : ZMod p) : R) * z =
      (∏ j, (f j : R) * chr hζ (red p (phaseR h2 (hf j)))) * arithSum hζ h2 L hf := by
  have h1 := invariant_eq_squareSum hζ h2 L hf hz
  set v : ι → ZMod p := fun j => red p (shiftR h2 (hf j)) with hv
  set A : R := squareSum hζ h2 L hf with hA
  have h7 : arithSum hζ h2 L hf = (∏ j, quadInv hζ (f j : ZMod p)) * A := by
    rw [arithSum, hA, squareSum, ← Equiv.sum_comp (Equiv.addRight v), mul_sum]
    refine sum_congr rfl fun b _ => ?_
    rw [atRoot_J hζ h2, prod_mul_distrib]
    have : (fun j => ((colour h2 hf (Equiv.addRight v b) j : ℤ) : ZMod p)) = b := by
      funext j
      rw [colour]; push_cast
      simp [v]
    rw [this]
    simp only [Equiv.coe_addRight, Pi.add_apply]
    ring
  have h8 : ∏ j, quad hζ ((f j).sign : ZMod p) * quadInv hζ ((f j).sign : ZMod p) = 1 :=
    prod_eq_one fun j _ => quad_mul_quadInv hζ h2 (fun h => intCast_ne_zero' (hf j) (by
      rw [← Int.sign_mul_abs (f j), Int.cast_mul, h, zero_mul]))
  have h9 : ∀ j, (f j : R) = ((f j).sign : R) * ((|f j| : ℤ) : R) := fun j => by
    rw [← Int.cast_mul, Int.sign_mul_abs]
  rw [h7]
  simp_rw [quadInv_eq hζ h2 (hf _), prod_mul_distrib] at h8 h1 ⊢
  rw [Int.cast_prod, Int.cast_prod, map_prod, Int.cast_prod]
  rw [prod_congr rfl fun j _ => h9 j, prod_mul_distrib]
  linear_combination (∏ j, ((|f j| : ℤ) : R)) *
    (∏ j, (quadraticChar (ZMod p) ((|f j| : ℤ) : ZMod p) : R)) *
    ((∏ j, quadInv hζ ((f j).sign : ZMod p)) * h1 - z * h8)

end BraidKnotOctonion.RozanskyOhtsuki
