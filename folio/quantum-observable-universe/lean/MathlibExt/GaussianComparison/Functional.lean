/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.GaussMoments
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Polynomial.Pochhammer
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.NumberTheory.Wilson

/-!
# Functionals given by moments

`lin m` is the linear functional on polynomials with moments `m`. The file compares two such
functionals on the binomial polynomials `binP k v = (X - v choose k)`, whose coefficients are
`p`-integral for `k < p`. The case `k = p` needs the coefficient of degree `p - 1`.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial

variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [CommRing E] [Algebra ℚ E]

/-- The linear functional on polynomials with the moments `m`. -/
noncomputable def lin (m : ℕ → E) (f : ℚ[X]) : E := f.sum fun l a => algebraMap ℚ E a * m l

theorem lin_eq (m : ℕ → E) {f : ℚ[X]} {n : ℕ} (hn : f.natDegree < n) :
    lin m f = ∑ l ∈ range n, algebraMap ℚ E (f.coeff l) * m l :=
  sum_over_range' _ (by simp) n hn

theorem lin_add (m : ℕ → E) (f g : ℚ[X]) : lin m (f + g) = lin m f + lin m g :=
  sum_add_index _ _ _ (by simp) (fun _ _ _ => by rw [map_add, add_mul])

theorem lin_zero (m : ℕ → E) : lin m 0 = 0 := sum_zero_index _

theorem lin_sum (m : ℕ → E) {ι : Type*} (s : Finset ι) (f : ι → ℚ[X]) :
    lin m (∑ i ∈ s, f i) = ∑ i ∈ s, lin m (f i) := by
  induction s using Finset.cons_induction with
  | empty => simp [lin_zero]
  | cons a s ha ih => rw [sum_cons, sum_cons, lin_add, ih]

theorem lin_C_mul (m : ℕ → E) (r : ℚ) (f : ℚ[X]) :
    lin m (C r * f) = algebraMap ℚ E r * lin m f := by
  rw [lin_eq m (Nat.lt_succ_of_le (natDegree_C_mul_le r f)), lin_eq m (Nat.lt_succ_self _), mul_sum]
  exact sum_congr rfl fun _ _ => by rw [coeff_C_mul, map_mul, mul_assoc]

omit [Algebra ℚ E] in
/-- A sum over an initial segment in which the odd terms vanish. -/
theorem sum_range_even (g : ℕ → E) (hg : ∀ l, Odd l → g l = 0) (k : ℕ) :
    ∑ l ∈ range (k + 1), g l = ∑ j ∈ range (k / 2 + 1), g (2 * j) := by
  have h1 : ∑ l ∈ range (k + 1), g l = ∑ l ∈ (range (k + 1)).filter Even, g l := by
    rw [sum_filter]
    refine sum_congr rfl fun l _ => ?_
    split_ifs with h
    · rfl
    · exact hg l (Nat.not_even_iff_odd.1 h)
  rw [h1]
  refine sum_nbij' (fun l => l / 2) (fun j => 2 * j) ?_ ?_ ?_ ?_ ?_
  · intro l hl; have := mem_range.1 (mem_filter.1 hl).1; simp only [mem_range]; omega
  · intro j hj
    have := mem_range.1 hj
    exact mem_filter.2 ⟨mem_range.2 (show 2 * j < k + 1 by omega), even_two_mul j⟩
  · intro l hl; exact Nat.two_mul_div_two_of_even (mem_filter.1 hl).2
  · intro j _; simp
  · intro l hl; rw [Nat.two_mul_div_two_of_even (mem_filter.1 hl).2]

variable (p) in
/-- The polynomial to which `t ^ j` times the moment of order `2 j` is congruent. -/
noncomputable def momP (ρ : ratAt p) (j : ℕ) : (ratAt p)[X] :=
  C (((2 * j).factorial : ratAt p) * invF p j * ρ ^ j) * lgi p ^ j

variable {V : Subring E} {t : E}

theorem Near.C_mul (hV : ∀ f, ev p t f ∈ V) {c : ℕ} {f : (ratAt p)[X]} {b : E}
    (h : Near V t c f b) (r : ratAt p) : Near V t c (C r * f) (algebraMap ℚ E r * b) := by
  have := (near_self (V := V) (t := t) c (C r)).mul hV h
  rwa [ev_C] at this

/-- The comparison for a polynomial with `p`-integral coefficients. -/
theorem near_lin (hV : ∀ f, ev p t f ∈ V) {m : ℕ → E} (hodd : ∀ l, Odd l → m l = 0) {h : ℕ}
    {ρ : ratAt p} (hm : ∀ j ≤ h, Near V t (h + 1 - j) (momP p ρ j) (t ^ j * m (2 * j)))
    {k : ℕ} (hk : k / 2 ≤ h) {f : (ratAt p)[X]} (hf : f.natDegree ≤ k) :
    Near V t (h + 1 - k / 2)
      (∑ j ∈ range (k / 2 + 1), C (f.coeff (2 * j)) * (X ^ (k / 2 - j) * momP p ρ j))
      (t ^ (k / 2) * lin m (f.map (ratAt p).subtype)) := by
  have ht : t ∈ V := by simpa using hV X
  have hd : (f.map (ratAt p).subtype).natDegree < k + 1 :=
    Nat.lt_succ_of_le (natDegree_map_le.trans hf)
  rw [lin_eq m hd, sum_range_even
    (fun l => algebraMap ℚ E ((f.map (ratAt p).subtype).coeff l) * m l)
    (fun l hl => by simp only [hodd l hl, mul_zero]), mul_sum]
  refine near_sum _ fun j hj => ?_
  have hj := mem_range.1 hj
  have h1 := (((hm j (by omega)).shift (k / 2 - j)).C_mul hV (f.coeff (2 * j))).mono ht
    (show h + 1 - k / 2 ≤ k / 2 - j + (h + 1 - j) by omega)
  convert h1 using 1
  rw [coeff_map, ← mul_assoc (t ^ (k / 2 - j)), ← pow_add, Nat.sub_add_cancel (by omega)]
  simp only [Subring.subtype_apply]
  ring

/-- The binomial polynomial `(X - v choose k)`, in the binomial ring `ℚ[X]`. -/
noncomputable def binP (k : ℕ) (v : ℚ) : ℚ[X] := Ring.choose (X - C v) k

theorem C_factorial_ne_zero (k : ℕ) : (C (k.factorial : ℚ) : ℚ[X]) ≠ 0 :=
  C_ne_zero.2 (by exact_mod_cast k.factorial_ne_zero)

/-- The defining property of the binomial polynomial, without denominators. -/
theorem factorial_mul_binP (k : ℕ) (v : ℚ) :
    C (k.factorial : ℚ) * binP k v = ∏ i ∈ range k, (X - C (v + i)) := by
  have h1 := Ring.descPochhammer_eq_factorial_smul_choose (X - C v : ℚ[X]) k
  rw [← aeval_eq_smeval, aeval_def, eval₂_eq_eval_map, algebraMap_int_eq, descPochhammer_map,
    descPochhammer_eval_eq_prod_range, nsmul_eq_mul] at h1
  rw [binP, C_eq_natCast, ← h1]
  exact prod_congr rfl fun i _ => by rw [C_add, C_eq_natCast, sub_sub]

theorem natDegree_binP_le (k : ℕ) (v : ℚ) : (binP k v).natDegree ≤ k := by
  rw [← natDegree_C_mul (p := binP k v) (C_ne_zero.1 (C_factorial_ne_zero k)), factorial_mul_binP]
  refine (natDegree_prod_le _ _).trans ?_
  simp only [natDegree_X_sub_C, sum_const, card_range, smul_eq_mul, mul_one, le_refl]

theorem eval_binP (k : ℕ) (a v : ℤ) :
    (binP k v).eval (a : ℚ) = ((Ring.choose (a - v) k : ℤ) : ℚ) := by
  have h1 := Ring.descPochhammer_eq_factorial_smul_choose (a - v) k
  rw [← eval_eq_smeval, descPochhammer_eval_eq_prod_range, nsmul_eq_mul] at h1
  have h2 := congrArg (Int.cast (R := ℚ)) h1
  push_cast at h2
  have h3 : (k.factorial : ℚ) ≠ 0 := by exact_mod_cast k.factorial_ne_zero
  refine mul_left_cancel₀ h3 ?_
  rw [← eval_C_mul, factorial_mul_binP, eval_prod, ← h2]
  exact prod_congr rfl fun i _ => by simp [sub_sub]

/-- For `k < p` the binomial polynomial has `p`-integral coefficients. -/
noncomputable def binO (p : ℕ) [Fact p.Prime] (k : ℕ) (v : ratAt p) : (ratAt p)[X] :=
  C (invF p k) * ∏ i ∈ range k, (X - C (v + i))

theorem map_binO {k : ℕ} (hk : k < p) (v : ratAt p) :
    (binO p k v).map (ratAt p).subtype = binP k v := by
  have h1 : (k.factorial : ℚ) * (ratAt p).subtype (invF p k) = 1 := by
    have := congrArg (ratAt p).subtype (factorial_mul_invF hk)
    rwa [map_mul, map_natCast, map_one] at this
  refine mul_left_cancel₀ (C_factorial_ne_zero k) ?_
  rw [factorial_mul_binP, binO, Polynomial.map_mul, map_C, Polynomial.map_prod, ← mul_assoc, ← C_mul,
    h1, C_1, one_mul]
  exact prod_congr rfl fun i _ => by
    rw [Polynomial.map_sub, map_X, map_C]; simp

theorem natDegree_binO_le (k : ℕ) (v : ratAt p) : (binO p k v).natDegree ≤ k := by
  refine (natDegree_C_mul_le _ _).trans ((natDegree_prod_le _ _).trans ?_)
  simp only [natDegree_X_sub_C, sum_const, card_range, smul_eq_mul, mul_one, le_refl]

theorem map_red_binO (k : ℕ) {v w : ratAt p} (h : red p v = red p w) :
    (binO p k v).map (red p) = (binO p k w).map (red p) := by
  rw [binO, binO, Polynomial.map_mul, Polynomial.map_mul, Polynomial.map_prod, Polynomial.map_prod]
  congr 1
  exact prod_congr rfl fun i _ => by simp [h]

/-- The coefficient of degree `p - 1` of `(X - v choose p)`. -/
theorem coeff_binP_prime {h : ℕ} (hh : p = 2 * h + 1) (v : ratAt p) :
    (binP p v).coeff (2 * h) = ((-(v + h) * invF p (2 * h) : ratAt p) : ℚ) := by
  have h1 : (∏ i ∈ range p, (X - C ((v : ℚ) + i))).natDegree = p := by
    rw [natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _]
    simp only [natDegree_X_sub_C, sum_const, card_range, smul_eq_mul, mul_one]
  have h2 := prod_X_sub_C_nextCoeff (s := range p) (fun i : ℕ => (v : ℚ) + i)
  rw [nextCoeff_of_natDegree_pos (by rw [h1]; exact hp.out.pos), h1,
    show p - 1 = 2 * h by omega] at h2
  have h3 : ∑ i ∈ range p, ((v : ℚ) + i) = p * (v + h) := by
    have h4 : (∑ i ∈ range p, (i : ℚ)) = p * h := by
      have := Finset.sum_range_id_mul_two p
      rw [show p - 1 = 2 * h by omega] at this
      have h5 : ((∑ i ∈ range p, i : ℕ) : ℚ) * 2 = p * (2 * h) := by exact_mod_cast this
      push_cast at h5
      linear_combination h5 / 2
    rw [sum_add_distrib, h4]; simp; ring
  have h8 : ((2 * h).factorial : ℚ) * (invF p (2 * h) : ratAt p) = 1 := by
    have := congrArg (ratAt p).subtype (factorial_mul_invF (p := p) (n := 2 * h) (by omega))
    rwa [map_mul, map_natCast, map_one] at this
  refine mul_left_cancel₀ (a := (p.factorial : ℚ)) (by exact_mod_cast p.factorial_ne_zero) ?_
  rw [← coeff_C_mul, factorial_mul_binP, h2, h3]
  push_cast
  have h6 : (p.factorial : ℚ) = p * (2 * h).factorial := by
    conv_lhs => rw [hh, Nat.factorial_succ, ← hh]
    push_cast; ring
  rw [h6]
  linear_combination p * ((v : ℚ) + h) * h8

/-- `∑ (a - v choose p)` over the residues `a` of least absolute value. -/
theorem sum_choose_prime {h : ℕ} (hh : p = 2 * h + 1) (v : ℤ) :
    ((∑ a : ZMod p, Ring.choose (a.valMinAbs - v) p : ℤ) : ZMod p) = -(v + h) := by
  have h1 : ∑ a : ZMod p, Ring.choose (a.valMinAbs - v) p =
      ∑ i ∈ range p, Ring.choose (-(h : ℤ) - v + i) p := by
    symm
    refine sum_bij (fun i _ => ((i : ℤ) - h : ZMod p)) (fun _ _ => mem_univ _) ?_ ?_ ?_
    · intro i hi j hj hij
      have hi := mem_range.1 hi
      have hj := mem_range.1 hj
      have : ((i : ℕ) : ZMod p) = j := by
        have := sub_left_injective hij
        exact_mod_cast this
      rw [ZMod.natCast_eq_natCast_iff'] at this
      rwa [Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hj] at this
    · intro a _
      refine ⟨(a + h).val, mem_range.2 (ZMod.val_lt _), ?_⟩
      push_cast
      rw [ZMod.natCast_zmod_val, add_sub_cancel_right]
    · intro i hi
      have hi := mem_range.1 hi
      congr 1
      have : (((i : ℤ) - h : ZMod p)).valMinAbs = (i : ℤ) - h := by
        rw [ZMod.valMinAbs_spec]
        refine ⟨by push_cast; rfl, ?_⟩
        rw [hh]; push_cast; constructor <;> omega
      rw [this]; ring
  have h2 : ∀ (b : ℤ) (n : ℕ), ∑ i ∈ range n, Ring.choose (b + i) p =
      Ring.choose (b + n) (p + 1) - Ring.choose b (p + 1) := by
    intro b n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [sum_range_succ, ih]
      have := Ring.choose_succ_succ (b + n) p
      push_cast
      rw [← add_assoc, this]; ring
  rw [h1, h2, Ring.add_choose_eq _ (Commute.all _ _), Nat.sum_antidiagonal_eq_sum_range_succ_mk,
    sum_range_succ, sum_range_succ, Nat.sub_self, Ring.choose_zero_right, mul_one,
    add_sub_cancel_right]
  have h3 : ∀ i ∈ range p, ((Ring.choose (-(h : ℤ) - v) i * Ring.choose (p : ℤ) (p + 1 - i) : ℤ) :
      ZMod p) = if i = 1 then ((-(h : ℤ) - v : ℤ) : ZMod p) else 0 := by
    intro i hi
    have hi := mem_range.1 hi
    rw [Ring.choose_natCast]
    split_ifs with h0
    · subst h0; simp
    · rcases Nat.eq_zero_or_pos i with rfl | hpos
      · simp
      · have := CyclotomicUniformizer.prime_dvd_choose hp.out (k := p + 1 - i) (by omega) (by omega)
        rw [Int.cast_mul, Int.cast_natCast, (ZMod.natCast_eq_zero_iff _ _).2 this, mul_zero]
  rw [Int.cast_add, Int.cast_sum, sum_congr rfl h3, sum_ite_eq' (range p) 1,
    if_pos (mem_range.2 hp.out.one_lt),
    show p + 1 - p = 1 by omega, Ring.choose_one_right, Int.cast_mul]
  push_cast
  rw [ZMod.natCast_self]; ring

end MathlibExt.GaussianComparison
