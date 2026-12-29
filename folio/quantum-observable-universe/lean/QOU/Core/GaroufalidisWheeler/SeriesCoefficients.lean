/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.NodeDuality
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.ComputeDegree

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: coefficients of the series and of the difference equation

The coefficients of the `q`-difference equation satisfied by the series at every node, the terms of the
series and of the dual series, and `antitriangular_ker`: a square array that is antitriangular with
units on the second antidiagonal and in the corner has trivial kernel, over any commutative ring.

-- Ref: [garoufalidis-wheeler-modular] §3, Theorem 1.4.
-/
open Finset Polynomial

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

section Ring

variable {R ι : Type*} [CommRing R] [Fintype ι]

/-- `∏ (1 - b_i X)` -/
noncomputable def prodPoly (b : ι → R) : R[X] := ∏ i, (1 - Polynomial.C (b i) * Polynomial.X)

theorem prodPoly_eval (b : ι → R) (x : R) : (prodPoly b).eval x = ∏ i, (1 - b i * x) := by simp [prodPoly, Polynomial.eval_prod]

theorem prodPoly_eval_sum (b : ι → R) (x : R) : ∏ i, (1 - b i * x) = ∑ s ∈ Finset.range (Fintype.card ι + 1), (prodPoly b).coeff s * x ^ s := by
  rw [← prodPoly_eval, Polynomial.eval_eq_sum_range' (n := Fintype.card ι + 1)]
  refine Nat.lt_succ_of_le ((Polynomial.natDegree_prod_le _ _).trans ?_)
  refine (Finset.sum_le_card_nsmul _ _ 1 fun i _ => ?_).trans (by simp)
  compute_degree

theorem prodPoly_zero (b : ι → R) : (prodPoly b).coeff 0 = 1 := by simp [prodPoly, Polynomial.coeff_zero_prod]

theorem prodPoly_smul (c : R) (b : ι → R) (s : ℕ) : (prodPoly fun i => c * b i).coeff s = c ^ s * (prodPoly b).coeff s := by
  have : prodPoly (fun i => c * b i) = (prodPoly b).comp (Polynomial.C c * Polynomial.X) := by
    simp only [prodPoly, Polynomial.prod_comp, Polynomial.sub_comp, Polynomial.mul_comp, Polynomial.one_comp, Polynomial.C_comp, Polynomial.X_comp, map_mul]
    exact Finset.prod_congr rfl fun i _ => by ring
  rw [this, Polynomial.comp_C_mul_X_coeff, mul_comm]

theorem prodPoly_top (b : ι → R) : (prodPoly b).coeff (Fintype.card ι) = ∏ i, -b i := by
  unfold prodPoly
  have := Polynomial.coeff_prod_of_natDegree_le (s := Finset.univ) (f := fun i => 1 - Polynomial.C (b i) * Polynomial.X) (n := 1) fun i _ => show (1 - Polynomial.C (b i) * Polynomial.X).natDegree ≤ 1 by compute_degree
  rw [Finset.card_univ, mul_one] at this
  rw [this]
  exact Finset.prod_congr rfl fun i _ => by simp [Polynomial.coeff_one]

/-- The coefficients of the difference equation, with `qi` the inverse of `q`. -/
theorem diffCoef_top_ring {a b c : ι → R} {qi : R} (h : ∀ i, b i * qi * c i = a i) (t : R) :
    (prodPoly b).coeff (Fintype.card ι) * qi ^ Fintype.card ι - t * (prodPoly a).coeff (Fintype.card ι) = (∏ i, -(b i * qi)) * (1 - t * ∏ i, c i) := by
  have e1 : (∏ i, -(b i * qi)) = (∏ i, -b i) * qi ^ Fintype.card ι := by
    rw [← Finset.card_univ, ← Finset.prod_const, ← Finset.prod_mul_distrib]; exact Finset.prod_congr rfl fun i _ => by ring
  have e2 : (∏ i, -(b i * qi)) * ∏ i, c i = ∏ i, -a i := by
    rw [← Finset.prod_mul_distrib]; exact Finset.prod_congr rfl fun i _ => by rw [← h i]; ring
  rw [prodPoly_top, prodPoly_top, mul_sub, mul_one, mul_left_comm, e2, e1]

/-- A square array `N` with a unit in the corner `(0, 0)`, zeros at the other places `i + l ≤ n`,
and units at the places `i + l = n + 1`, has trivial kernel. -/
theorem antitriangular_ker {n : ℕ} {N : Fin (n + 1) → Fin (n + 1) → R} (h0 : IsUnit (N 0 0)) (h1 : ∀ i l : Fin (n + 1), (i : ℕ) + l < n + 1 → (i : ℕ) + l ≠ 0 → N i l = 0)
    (h2 : ∀ i l : Fin (n + 1), (i : ℕ) + l = n + 1 → IsUnit (N i l)) {v : Fin (n + 1) → R} (hv : ∀ i, ∑ l, N i l * v l = 0) : v = 0 := by
  have v0 : v 0 = 0 := by
    have h3 := hv 0
    rw [Finset.sum_eq_single 0 (fun l _ hl => ?_) (by simp)] at h3
    · exact (h0.mul_right_eq_zero).1 h3
    · have : (l : ℕ) ≠ 0 := fun h => hl (Fin.ext h)
      rw [h1 0 l (by have := l.isLt; simp; omega) (by simpa using this), zero_mul]
  have key : ∀ k : ℕ, ∀ l : Fin (n + 1), (l : ℕ) + k = n → v l = 0 := fun k => by
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      intro l hl
      rcases Nat.eq_zero_or_pos (l : ℕ) with h3 | h3
      · rw [show l = 0 from Fin.ext h3]; exact v0
      have h4 := hv ⟨k + 1, by omega⟩
      rw [Finset.sum_eq_single l (fun l' _ hl' => ?_) (by simp)] at h4
      · exact ((h2 ⟨k + 1, by omega⟩ l (by simp only; omega)).mul_right_eq_zero).1 h4
      · have h5 : (l' : ℕ) ≠ l := fun h => hl' (Fin.ext h)
        rcases lt_or_gt_of_ne h5 with h6 | h6
        · rw [h1 _ l' (by simp only; omega) (by simp only; omega), zero_mul]
        · rw [ih (n - l') (by omega) l' (by omega), mul_zero]
  exact funext fun l => key (n - l) l (by have := l.2; omega)

end Ring

variable {ι : Type*} [Fintype ι]

/-- parameters `(t, a, b, q)` of the `q`-hypergeometric series -/
abbrev SeriesParam (ι : Type*) := ℂ × (ι → ℂ) × (ι → ℂ) × ℂ

/-- the factor of the general term -/
noncomputable def termFactor (w : SeriesParam ι) (l : ℕ) : ℂ := w.1 * ∏ i, (1 - w.2.1 i * w.2.2.2 ^ l) / (1 - w.2.2.1 i * w.2.2.2 ^ l)

/-- the parameter `t` multiplied by `q^s` -/
def shiftParam (w : SeriesParam ι) (s : ℕ) : SeriesParam ι := (w.2.2.2 ^ s * w.1, w.2)

theorem termFactor_shiftParam (w : SeriesParam ι) (s l : ℕ) : termFactor (shiftParam w s) l = w.2.2.2 ^ s * termFactor w l := by simp only [termFactor, shiftParam]; ring

theorem prod_termFactor_shiftParam (w : SeriesParam ι) (s k : ℕ) : ∏ l ∈ Finset.range k, termFactor (shiftParam w s) l = (w.2.2.2 ^ k) ^ s * ∏ l ∈ Finset.range k, termFactor w l := by
  simp only [termFactor_shiftParam, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]
  rw [← pow_mul, ← pow_mul, mul_comm s k]

/-- off the poles of the continued series -/
def ArgOK (w : SeriesParam ι) : Prop := ∀ n : ℕ, w.1 * w.2.2.2 ^ n ≠ 1

theorem ArgOK.sh {w : SeriesParam ι} (h : ArgOK w) (s : ℕ) : ArgOK (shiftParam w s) := fun n hn => h (n + s) (by
  simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.shiftParam] at hn; rw [← hn]; ring)

/-- coefficients of the difference equation -/
noncomputable def diffCoef (a b : ι → ℂ) (q : ℂ) (s : ℕ) (t : ℂ) : ℂ := (prodPoly b).coeff s * q⁻¹ ^ s - t * (prodPoly a).coeff s

theorem diffCoef_zero {a b : ι → ℂ} {q : ℂ} (t : ℂ) : diffCoef a b q 0 t = 1 - t := by simp [diffCoef, prodPoly_zero]

theorem diffCoef_top {a b : ι → ℂ} {q : ℂ} (hq : q ≠ 0) (hb : ∀ i, b i ≠ 0) (t : ℂ) : diffCoef a b q (Fintype.card ι) t = (∏ i, -(b i / q)) * (1 - t * ∏ i, q * a i / b i) := by
  simp only [div_eq_mul_inv (b _) q]
  exact diffCoef_top_ring (fun i => by
    rw [mul_div_assoc, ← mul_assoc, mul_assoc (b i), inv_mul_cancel₀ hq, mul_one, mul_div_cancel₀ _ (hb i)]) t

section Fin

variable {n : ℕ} {a b : Fin (n + 1) → ℂ} {q t : ℂ}

/-- `t` off all the poles -/
structure ArgOff (a b : Fin (n + 1) → ℂ) (q t : ℂ) : Prop where
  h : ∀ m : ℤ, t * q ^ m ≠ 1
  h' : ∀ m : ℤ, (t * ∏ i, q * a i / b i) * q ^ m ≠ 1

theorem ArgOff.nat (h : ArgOff a b q t) (hq : q ≠ 0) (l : ℕ) : (∀ m : ℕ, ((q ^ l)⁻¹ * t) * q ^ m ≠ 1) ∧
    ∀ m : ℕ, (((q ^ l)⁻¹ * t) * ∏ i, q * a i / b i) * q ^ m ≠ 1 := by
  have e : ∀ m : ℕ, q ^ ((m : ℤ) - l) = (q ^ l)⁻¹ * q ^ m := fun m => by
    rw [zpow_sub₀ hq, zpow_natCast, zpow_natCast, div_eq_inv_mul]
  exact ⟨fun m h1 => h.h (m - l) (by rw [e, ← h1]; ring), fun m h1 => h.h' (m - l) (by rw [e, ← h1]; ring)⟩

theorem ArgOff.PP_ne {a b : Fin (n + 1) → ℂ} {q t : ℂ} (h : ArgOff a b q t) (hq : q ≠ 0) (hb : ∀ i, b i ≠ 0) (l k : ℕ) :
    diffCoef a b q (n + 1) (q ^ k * ((q ^ l)⁻¹ * t)) ≠ 0 := by
  have := diffCoef_top (a := a) hq hb (q ^ k * ((q ^ l)⁻¹ * t))
  rw [Fintype.card_fin] at this
  rw [this]
  refine mul_ne_zero (Finset.prod_ne_zero_iff.2 fun i _ => neg_ne_zero.2 (div_ne_zero (hb i) hq)) (sub_ne_zero.2 fun h5 => (h.nat hq l).2 k ?_)
  rw [h5]; ring

/-- the values of `nodeSum`, as rational functions -/
noncomputable def ratValue (r : ℕ) (P : ℕ → ℂ → ℂ) (q t : ℂ) (m : ℕ) : ℂ :=
  if h : m < r then if m = 0 then (1 - t)⁻¹ else 0
  else -(∑ s : Fin r, P s (q ^ (m - r) * t) * ratValue r P q t (m - r + s)) / P r (q ^ (m - r) * t)
termination_by m
decreasing_by have := s.2; omega

/-- The array `ratValue (i + l)` at the arguments `q⁻ˡ t` has trivial kernel. -/
theorem ratValue_ker (h : ∀ i, b i ≠ 0) (hq : q ≠ 0) (ht : ArgOff a b q t) {v : Fin (n + 1) → ℂ}
    (hv : ∀ i : Fin (n + 1), ∑ l : Fin (n + 1), ratValue (n + 1) (diffCoef a b q) q ((q ^ (l : ℕ))⁻¹ * t) (i + l) * v l = 0) : v = 0 := by
  have small : ∀ (t : ℂ) (m : ℕ), m < n + 1 → ratValue (n + 1) (diffCoef a b q) q t m = if m = 0 then (1 - t)⁻¹ else 0 := fun t m hm => by
    rw [ratValue, dif_pos hm]
  have n1 : ∀ l : ℕ, 1 - (q ^ l)⁻¹ * t ≠ 0 := fun l => sub_ne_zero.2 fun h2 => (ht.nat hq l).1 0 (by rw [← h2]; ring)
  refine antitriangular_ker (N := fun i l => ratValue (n + 1) (diffCoef a b q) q ((q ^ (l : ℕ))⁻¹ * t) (i + l)) ?_ (fun i l h1 h2 => ?_) (fun i l h1 => ?_) hv
  · (try simp only); rw [small _ _ (by simp), if_pos (by simp)]
    exact isUnit_iff_ne_zero.2 (inv_ne_zero (n1 _))
  · (try simp only); rw [small _ _ h1, if_neg h2]
  · (try simp only); rw [h1]
    have h3 := ht.PP_ne hq h l 0
    rw [pow_zero, one_mul] at h3
    rw [ratValue, dif_neg (lt_irrefl _), Nat.sub_self, pow_zero, one_mul, Fin.sum_univ_succ, Finset.sum_eq_zero fun s _ => ?_]
    · rw [Fin.val_zero, zero_add, small _ 0 (by omega), if_pos rfl, diffCoef_zero, mul_inv_cancel₀ (n1 l), add_zero]
      exact isUnit_iff_ne_zero.2 (div_ne_zero (by simp) h3)
    · rw [zero_add, small _ _ (s.succ).2, if_neg (by simp), mul_zero]

end Fin

/-- general term of the series attached to the `j`-th node, `t = 1` -/
noncomputable def upperTerm (a b : ι → ℂ) (q : ℂ) (j : ι) (m : ℕ) : ℂ :=
  ∏ s ∈ Finset.range m, ∏ i, (1 - q * a i / b j * q ^ s) / (1 - q * b i / b j * q ^ s)

/-- general term of the dual series -/
noncomputable def dualTerm (a b : ι → ℂ) (q : ℂ) (j : ι) (n : ℕ) : ℂ :=
  ∏ s ∈ Finset.range n, ((∏ i, q * a i / b i) * ∏ i, (1 - b j / a i * q ^ s) / (1 - q * b j / b i * q ^ s))

/-- the weight of the `j`-th node -/
noncomputable def nodeWeight [DecidableEq ι] (b : ι → ℂ) (j : ι) : ℂ := ∏ i, if i = j then 1 else (1 - b i / b j)⁻¹

theorem nodeWeight_erase [DecidableEq ι] (b : ι → ℂ) (j : ι) : nodeWeight b j = ∏ i ∈ Finset.univ.erase j, (1 - b i / b j)⁻¹ := by
  rw [nodeWeight, ← Finset.mul_prod_erase _ _ (Finset.mem_univ j), if_pos rfl, one_mul]
  exact Finset.prod_congr rfl fun i hi => if_neg (Finset.ne_of_mem_erase hi)

/-- **Duality of the coefficients**, over `ℂ`. -/
theorem dual_coeff [DecidableEq ι] {a b : ι → ℂ} {q : ℂ} (hq : q ≠ 0) (ha : ∀ i, a i ≠ 0) (hb : ∀ i, b i ≠ 0)
    (hd : ∀ i j, ∀ m n : ℕ, b i * q ^ m = b j * q ^ n → i = j ∧ m = n) (N : ℕ) {i₀ : ℕ} (hi : i₀ < Fintype.card ι) :
    ∑ j, nodeWeight b j * (q / b j) ^ i₀ * ∑ x ∈ antidiagonal N, (q ^ i₀) ^ x.1 * (upperTerm a b q j x.1 * dualTerm a b q j x.2) = if i₀ = 0 then 1 else 0 := by
  lift q to ℂˣ using isUnit_iff_ne_zero.2 hq
  lift a to ι → ℂˣ using fun i => isUnit_iff_ne_zero.2 (ha i)
  lift b to ι → ℂˣ using fun i => isUnit_iff_ne_zero.2 (hb i)
  rw [← dual_coeff_ring (a := a) (b := b) (q := q) (fun i j m n h => isUnit_iff_ne_zero.2 fun h0 => ?_) N hi]
  · refine Finset.sum_congr rfl fun j _ => ?_
    congr 1
    · congr 1
      · simp only [nodeWeight, nodeWeightUnit, oneSubInv, Ring.inverse_eq_inv', Units.val_div_eq_div_val]
      · simp only [Units.val_div_eq_div_val, Units.val_pow_eq_pow_val]
    · refine Finset.sum_congr rfl fun x _ => ?_
      congr 2
      · simp only [upperTerm, upperTermUnit, oneSubInv, oneSub, Ring.inverse_eq_inv', Units.val_inv_eq_inv_val, Units.val_mul, Units.val_pow_eq_pow_val, div_eq_mul_inv]
      · simp only [dualTerm, dualTermUnit, oneSubInv, oneSub, Ring.inverse_eq_inv', Units.val_inv_eq_inv_val, Units.val_mul, Units.val_pow_eq_pow_val, div_eq_mul_inv, Finset.prod_mul_distrib]
  · have h1 : ((b i * q ^ m : ℂˣ) : ℂ) = (b j * q ^ n : ℂˣ) := by
      rw [sub_eq_zero, ← Units.val_one, Units.val_inj, eq_comm, div_eq_one] at h0; rw [h0]
    simp only [Units.val_mul, Units.val_pow_eq_pow_val] at h1
    obtain ⟨h2, h3⟩ := hd _ _ _ _ h1
    exact h h2 h3

/-- parameters of the `j`-th series -/
noncomputable def nodeParam (a b : ι → ℂ) (q : ℂ) (j : ι) (t : ℂ) : SeriesParam ι := (t, fun i => q * a i / b j, fun i => q * b i / b j, q)

/-- parameters of the `j`-th dual series -/
noncomputable def dualNodeParam (a b : ι → ℂ) (q : ℂ) (j : ι) (t : ℂ) : SeriesParam ι :=
  (t * ∏ i, q * a i / b i, fun i => b j / a i, fun i => q * b j / b i, q)

variable {a b : ι → ℂ} {q : ℂ}

theorem prod_nodeParam (j : ι) (t : ℂ) (k : ℕ) : ∏ l ∈ Finset.range k, termFactor (nodeParam a b q j t) l = t ^ k * upperTerm a b q j k := by
  simp only [termFactor, nodeParam, upperTerm, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]

theorem prod_dualNodeParam (j : ι) (t : ℂ) (k : ℕ) : ∏ l ∈ Finset.range k, termFactor (dualNodeParam a b q j t) l = t ^ k * dualTerm a b q j k := by
  simp only [termFactor, dualNodeParam, dualTerm, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range, mul_pow]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
