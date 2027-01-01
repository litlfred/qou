import HeckeTemperleyLieb.BurauConway
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Eigenspace.Charpoly

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A bound for the Alexander polynomial of a closed braid on the unit circle

Let `s` be a complex number of absolute value one, and `[n]` the real numbers with `[0] = 0`, `[1] = 1` and
`[n + 2] = (s + s⁻¹) [n + 1] − [n]` (`qNat`); for `s = e^{iθ}` it is `sin(nθ) / sin θ`. If `[1], …, [m + 1]` are positive, that is
if `|θ| < π / (m + 1)`, then every braid on `m + 1` strands has

  `[m + 1] · |∇| ≤ 2^m`

for the Conway polynomial of its closure at `z = s − s⁻¹` (`qNat_mul_norm_conway_le`), which for a knot is the Alexander
polynomial at `t = s²`.

The Burau operators preserve the sesquilinear form `herm` (Squier 1984), which is positive definite on the vectors `x` with
`∑ t^a x_a = 0` when the numbers `[n]` are positive (`form_pos`). So all eigenvalues have absolute value one, and the
determinant of `burau_det` is a product of `m` factors `1 − λ`.
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl.MarkovTraceAtOne ComplexConjugate

/-- The numbers `[n]` with `[n + 2] = d [n + 1] − [n]`. -/
def qNat (d : ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 1
  | n + 2 => d * qNat d (n + 1) - qNat d n

/-! ## A positive tridiagonal form -/

section tridiagonal

variable (s : ℂ) (d : ℝ) (C : ℕ → ℂ)

/-- The mixed terms `Re (s C̄ₖ Cₖ₊₁)`. -/
def mixed (k : ℕ) : ℝ := (s * conj (C k) * C (k + 1)).re

/-- The sum over `1 ≤ k ≤ n` of `d |Cₖ|² − mixed (k − 1) − mixed k`. -/
noncomputable def tri (n : ℕ) : ℝ := ∑ k ∈ Finset.range n, (d * ‖C (k + 1)‖ ^ 2 - mixed s C k - mixed s C (k + 1))

variable {s d C}

theorem mixed_le (hs : ‖s‖ = 1) (k : ℕ) : mixed s C k ≤ ‖C k‖ * ‖C (k + 1)‖ := by
  refine (Complex.re_le_norm _).trans ?_
  rw [norm_mul, norm_mul, hs, one_mul, Complex.norm_conj]

theorem tri_ge (hs : ‖s‖ = 1) (h0 : C 0 = 0) : ∀ n : ℕ, (∀ k ≤ n + 1, 0 < k → 0 < qNat d k) →
    qNat d (n + 2) / qNat d (n + 1) * ‖C (n + 1)‖ ^ 2 - mixed s C (n + 1) ≤ tri s d C (n + 1) := by
  intro n
  induction n with
  | zero => intro _; simp [tri, qNat, mixed, h0]
  | succ n ih =>
    intro hq
    have h1 := ih fun k hk => hq k (by omega)
    have q1 := hq (n + 1) (by omega) (by omega)
    have q2 := hq (n + 2) (by omega) (by omega)
    have hm := mixed_le (C := C) hs (n + 1)
    rw [tri, Finset.sum_range_succ, ← tri]
    have e : qNat d (n + 3) = d * qNat d (n + 2) - qNat d (n + 1) := rfl
    have e' : qNat d (n + 3) / qNat d (n + 2) = d - qNat d (n + 1) / qNat d (n + 2) := by rw [e, sub_div, mul_div_cancel_right₀ _ q2.ne']
    have sq : 2 * (‖C (n + 1)‖ * ‖C (n + 2)‖) ≤ qNat d (n + 2) / qNat d (n + 1) * ‖C (n + 1)‖ ^ 2
        + qNat d (n + 1) / qNat d (n + 2) * ‖C (n + 2)‖ ^ 2 := by
      have hr : 0 < qNat d (n + 2) / qNat d (n + 1) := div_pos q2 q1
      have : qNat d (n + 1) / qNat d (n + 2) = (qNat d (n + 2) / qNat d (n + 1))⁻¹ := (inv_div _ _).symm
      rw [this]
      set r := qNat d (n + 2) / qNat d (n + 1)
      have hk := mul_nonneg (inv_nonneg.2 hr.le) (sq_nonneg (r * ‖C (n + 1)‖ - ‖C (n + 2)‖))
      have hrr : r⁻¹ * r = 1 := inv_mul_cancel₀ hr.ne'
      have : r⁻¹ * (r * ‖C (n + 1)‖ - ‖C (n + 2)‖) ^ 2 = r * ‖C (n + 1)‖ ^ 2 - 2 * (‖C (n + 1)‖ * ‖C (n + 2)‖)
          + r⁻¹ * ‖C (n + 2)‖ ^ 2 := by
        linear_combination (r * ‖C (n + 1)‖ ^ 2 - 2 * (‖C (n + 1)‖ * ‖C (n + 2)‖)) * hrr
      linarith
    change qNat d (n + 3) / qNat d (n + 2) * ‖C (n + 2)‖ ^ 2 - mixed s C (n + 2) ≤ _
    rw [e']
    linarith

/-- The tridiagonal form is positive definite if `[1], …, [n + 1]` are positive. -/
theorem eq_zero_of_tri_le (hs : ‖s‖ = 1) (h0 : C 0 = 0) : ∀ n : ℕ, (∀ k ≤ n + 1, 0 < k → 0 < qNat d k) → C (n + 1) = 0 →
    tri s d C n ≤ 0 → ∀ k ≤ n, C k = 0 := by
  intro n
  induction n with
  | zero => intro _ _ _ k hk; rw [Nat.le_zero.1 hk, h0]
  | succ n ih =>
    intro hq hC ht k hk
    have h1 := tri_ge (C := C) (d := d) hs h0 n fun k hk => hq k (by omega)
    have q1 := hq (n + 1) (by omega) (by omega)
    have q2 := hq (n + 2) (by omega) (by omega)
    have m0 : mixed s C (n + 1) = 0 := by simp [mixed, hC]
    have hz : C (n + 1) = 0 := by
      have : qNat d (n + 2) / qNat d (n + 1) * ‖C (n + 1)‖ ^ 2 ≤ 0 := by linarith
      have := nonpos_of_mul_nonpos_right this (div_pos q2 q1)
      exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm this (sq_nonneg _)))
    rcases Nat.lt_or_ge k (n + 1) with h | h
    · refine ih (fun k hk => hq k (by omega)) hz ?_ k (by omega)
      have m1 : mixed s C n = 0 := by simp [mixed, hz]
      rw [tri, Finset.sum_range_succ, ← tri, hz, m0, m1] at ht
      simpa using ht
    · rw [le_antisymm hk h, hz]

end tridiagonal

/-! ## The invariant form -/

/-- The coefficients of Squier's form for the Burau operators. -/
def formCoeff (s : ℂˣ) {m : ℕ} (a b : Fin (m + 1)) : ℂ :=
  if b < a then -(s : ℂ) * ((s : ℂ) ^ 2) ^ (b : ℕ) * ((↑s⁻¹ : ℂ) ^ 2) ^ (a : ℕ)
  else if a < b then -(↑s⁻¹ : ℂ) * ((s : ℂ) ^ 2) ^ (b : ℕ) * ((↑s⁻¹ : ℂ) ^ 2) ^ (a : ℕ) else 0

/-- The functional which a function defines in the second argument of the form. -/
noncomputable def formFn (s : ℂˣ) {m : ℕ} (y : Sp ℂ (Fin (m + 1))) (a : Fin (m + 1)) : ℂ := ∑ b, formCoeff s a b * y b

/-- Squier's sesquilinear form. -/
noncomputable def herm (s : ℂˣ) {m : ℕ} (x y : Sp ℂ (Fin (m + 1))) : ℂ := ∑ a, conj (x a) * formFn s y a

variable {s : ℂˣ} {m : ℕ}

theorem formFn_add (x y : Sp ℂ (Fin (m + 1))) (a : Fin (m + 1)) : formFn s (x + y) a = formFn s x a + formFn s y a := by
  simp [formFn, mul_add, Finset.sum_add_distrib]

theorem formFn_smul (c : ℂ) (y : Sp ℂ (Fin (m + 1))) (a : Fin (m + 1)) : formFn s (c • y) a = c * formFn s y a := by
  simp [formFn, Finset.mul_sum, mul_left_comm]

theorem herm_add_left (x y z : Sp ℂ (Fin (m + 1))) : herm s (x + y) z = herm s x z + herm s y z := by
  simp [herm, add_mul, Finset.sum_add_distrib]

theorem herm_add_right (x y z : Sp ℂ (Fin (m + 1))) : herm s z (x + y) = herm s z x + herm s z y := by
  simp [herm, formFn_add, mul_add, Finset.sum_add_distrib]

theorem herm_smul_left (c : ℂ) (x y : Sp ℂ (Fin (m + 1))) : herm s (c • x) y = conj c * herm s x y := by
  simp [herm, Finset.mul_sum, mul_assoc]

theorem herm_smul_right (c : ℂ) (x y : Sp ℂ (Fin (m + 1))) : herm s x (c • y) = c * herm s x y := by
  simp [herm, formFn_smul, Finset.mul_sum, mul_left_comm]

theorem formFn_diff (i : Fin m) (y : Sp ℂ (Fin (m + 1))) :
    formFn s y i.succ - (↑s⁻¹ : ℂ) ^ 2 * formFn s y i.castSucc = -(↑s⁻¹ : ℂ) * burauFun i y := by
  have hi : (s : ℂ) * ↑s⁻¹ = 1 := Units.mul_inv s
  have hp : ∀ n : ℕ, ((s : ℂ) ^ 2) ^ n * ((↑s⁻¹ : ℂ) ^ 2) ^ n = 1 := fun n => by rw [← mul_pow, ← mul_pow, hi, one_pow, one_pow]
  have h1 : ∀ b : Fin (m + 1), formCoeff s i.succ b - (↑s⁻¹ : ℂ) ^ 2 * formCoeff s i.castSucc b
      = -(↑s⁻¹ : ℂ) * ((if b = i.castSucc then 1 else 0) - if b = i.succ then 1 else 0) := fun b => by
    simp only [formCoeff, Fin.lt_def, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
    rcases lt_trichotomy (b : ℕ) (i : ℕ) with h | h | h
    · rw [if_pos (by omega), if_pos h, if_neg (by omega), if_neg (by omega)]; ring
    · rw [if_pos (by omega), if_neg (by omega), if_neg (by omega), if_pos h, if_neg (by omega), h]
      linear_combination -(s : ℂ) * (↑s⁻¹ : ℂ) ^ 2 * hp i - (↑s⁻¹ : ℂ) * hi
    · rcases Nat.lt_or_ge ((i : ℕ) + 1) b with h' | h'
      · rw [if_neg (by omega), if_pos h', if_neg (by omega), if_pos h, if_neg (by omega), if_neg (by omega)]; ring
      · have : (b : ℕ) = i + 1 := by omega
        rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos h, if_neg (by omega), if_pos this, this]
        linear_combination (s : ℂ) ^ 2 * (↑s⁻¹ : ℂ) ^ 3 * hp i + ((s : ℂ) * (↑s⁻¹ : ℂ) ^ 2 + ↑s⁻¹) * hi
  rw [formFn, formFn, Finset.mul_sum, ← Finset.sum_sub_distrib]
  have h2 : ∀ b, formCoeff s i.succ b * y b - (↑s⁻¹ : ℂ) ^ 2 * (formCoeff s i.castSucc b * y b)
      = -(↑s⁻¹ : ℂ) * ((if b = i.castSucc then y b else 0) - if b = i.succ then y b else 0) := fun b => by
    rw [← mul_assoc, ← sub_mul, h1]; split_ifs <;> ring
  rw [Finset.sum_congr rfl fun b _ => h2 b, ← Finset.mul_sum, Finset.sum_sub_distrib]
  simp only [burauFun_apply]
  congr 1
  rw [Finset.sum_eq_single i.castSucc (fun b _ hb => if_neg hb) (by simp),
    Finset.sum_eq_single i.succ (fun b _ hb => if_neg hb) (by simp), if_pos rfl, if_pos rfl]

theorem conj_s (hs : ‖(s : ℂ)‖ = 1) : conj (s : ℂ) = ↑s⁻¹ := by
  rw [Units.val_inv_eq_inv_val, Complex.inv_def, Complex.normSq_eq_norm_sq, hs]; simp

theorem conj_s_inv (hs : ‖(s : ℂ)‖ = 1) : conj (↑s⁻¹ : ℂ) = s := by rw [← conj_s hs, Complex.conj_conj]

theorem formCoeff_conj (hs : ‖(s : ℂ)‖ = 1) (a b : Fin (m + 1)) : conj (formCoeff s a b) = formCoeff s b a := by
  unfold formCoeff
  rcases lt_trichotomy a b with h | h | h
  · rw [if_neg h.not_gt, if_pos h, if_pos h]; simp only [map_mul, map_neg, map_pow, conj_s hs, conj_s_inv hs]; ring
  · subst h; simp
  · rw [if_pos h, if_neg h.not_gt, if_pos h]; simp only [map_mul, map_neg, map_pow, conj_s hs, conj_s_inv hs]; ring

theorem herm_conj (hs : ‖(s : ℂ)‖ = 1) (x y : Sp ℂ (Fin (m + 1))) : conj (herm s x y) = herm s y x := by
  simp only [herm, formFn, map_sum, map_mul, Complex.conj_conj, formCoeff_conj hs, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

theorem herm_vec_left (hs : ‖(s : ℂ)‖ = 1) (i : Fin m) (y : Sp ℂ (Fin (m + 1))) :
    herm s (burauVec ((s : ℂ) ^ 2) i) y = -(↑s⁻¹ : ℂ) * burauFun i y := by
  have h : ∀ a, conj (burauVec ((s : ℂ) ^ 2) i a) * formFn s y a
      = (if a = i.succ then formFn s y a else 0) - (if a = i.castSucc then (↑s⁻¹ : ℂ) ^ 2 * formFn s y a else 0) := fun a => by
    unfold burauVec
    by_cases h : a = i.castSucc
    · subst h; simp [i.castSucc_lt_succ.ne, conj_s hs]
    · by_cases h' : a = i.succ <;> simp [h, h', i.castSucc_lt_succ.ne']
  rw [herm, Finset.sum_congr rfl fun a _ => h a, Finset.sum_sub_distrib, ← formFn_diff]
  simp

theorem herm_vec_right (hs : ‖(s : ℂ)‖ = 1) (i : Fin m) (x : Sp ℂ (Fin (m + 1))) :
    herm s x (burauVec ((s : ℂ) ^ 2) i) = -(s : ℂ) * conj (burauFun i x) := by
  rw [← herm_conj hs, herm_vec_left hs, map_mul, map_neg, conj_s_inv hs]

/-- **The Burau operators preserve the form.** -/
theorem herm_burauOp (hs : ‖(s : ℂ)‖ = 1) (b : Braid m) : ∀ x y, herm s ((burauOp (s ^ 2) m b : Op ℂ (Fin (m + 1))) x)
    ((burauOp (s ^ 2) m b : Op ℂ (Fin (m + 1))) y) = herm s x y := by
  have hi : (s : ℂ) * ↑s⁻¹ = 1 := Units.mul_inv s
  induction b using braid_induction with
  | hσ i =>
    intro x y
    rw [burauOp_σ, Units.val_pow_eq_pow_val, LinearMap.add_apply, LinearMap.add_apply, burauRank_apply, burauRank_apply, Module.End.one_apply,
      Module.End.one_apply, herm_add_left, herm_add_right, herm_add_right, herm_smul_left, herm_smul_left, herm_smul_right, herm_smul_right,
      herm_vec_left hs, herm_vec_left hs, herm_vec_right hs, burauFun_vec]
    linear_combination conj (burauFun i x) * burauFun i y * (s : ℂ) * hi
  | h1 => intro x y; rw [_root_.map_one]; rfl
  | hmul x y hx hy => intro f g; rw [_root_.map_mul, Units.val_mul, Module.End.mul_apply, Module.End.mul_apply, hx, hy]
  | hinv x hx =>
    intro f g
    rw [← hx, ← Module.End.mul_apply, ← Module.End.mul_apply, burauOp_mul_inv]; rfl

/-- **The form is positive on the vectors `x` with `∑ t^a x_a = 0`**, if `[1], …, [m + 1]` are positive. -/
theorem form_ne_zero (hs : ‖(s : ℂ)‖ = 1) (hq : ∀ k ≤ m + 1, 0 < k → 0 < qNat (2 * (s : ℂ).re) k) {x : Sp ℂ (Fin (m + 1))}
    (hx : powFun ((s : ℂ) ^ 2) m x = 0) (h : herm s x x = 0) : x = 0 := by
  have hi : (s : ℂ) * ↑s⁻¹ = 1 := Units.mul_inv s
  have hp : ∀ n : ℕ, ((s : ℂ) ^ 2) ^ n * ((↑s⁻¹ : ℂ) ^ 2) ^ n = 1 := fun n => by rw [← mul_pow, ← mul_pow, hi, one_pow, one_pow]
  let X : ℕ → ℂ := fun a => if h : a < m + 1 then x ⟨a, h⟩ else 0
  let F : ℕ → ℂ := fun a => if h : a < m + 1 then formFn s x ⟨a, h⟩ else 0
  let C : ℕ → ℂ := fun k => -((↑s⁻¹ : ℂ) ^ 2) ^ k * ∑ a ∈ Finset.range k, ((s : ℂ) ^ 2) ^ a * X a
  have hXx : ∀ a : Fin (m + 1), X a = x a := fun a => by
    simp [X, not_lt.mpr (Nat.lt_succ_iff.mp a.isLt)]
  have hFx : ∀ a : Fin (m + 1), F a = formFn s x a := fun a => by
    simp [F, not_lt.mpr (Nat.lt_succ_iff.mp a.isLt)]
  have C0 : C 0 = 0 := by simp [C]
  have Cm : C (m + 1) = 0 := by
    have : ∑ a ∈ Finset.range (m + 1), ((s : ℂ) ^ 2) ^ a * X a = 0 := by
      rw [Finset.sum_range, ← hx]
      exact Finset.sum_congr rfl fun a _ => by rw [hXx]
    simp only [C, this, mul_zero]
  have hXC : ∀ a, X a = C a - (s : ℂ) ^ 2 * C (a + 1) := fun a => by
    simp only [C, Finset.sum_range_succ]
    set S := ∑ a ∈ Finset.range a, ((s : ℂ) ^ 2) ^ a * X a
    have h2 : (s : ℂ) ^ 2 * (↑s⁻¹ : ℂ) ^ 2 = 1 := by rw [← mul_pow, hi, one_pow]
    linear_combination -(X a) * hp a - (((↑s⁻¹ : ℂ) ^ 2) ^ a * S + ((↑s⁻¹ : ℂ) ^ 2) ^ a * (((s : ℂ) ^ 2) ^ a * X a)) * h2
  have hF : ∀ i < m, F (i + 1) - (↑s⁻¹ : ℂ) ^ 2 * F i = -(↑s⁻¹ : ℂ) * (X i - X (i + 1)) := fun i hi' => by
    have e1 := hXx (Fin.castSucc ⟨i, hi'⟩)
    have e2 := hXx (Fin.succ ⟨i, hi'⟩)
    have e3 := hFx (Fin.castSucc ⟨i, hi'⟩)
    have e4 := hFx (Fin.succ ⟨i, hi'⟩)
    simp only [Fin.coe_castSucc, Fin.val_succ] at e1 e2 e3 e4
    rw [e1, e2, e3, e4, formFn_diff, burauFun_apply]
  clear_value C X F
  have hval : herm s x x = ∑ i ∈ Finset.range m, conj (C (i + 1)) * (-(↑s⁻¹ : ℂ) * (X i - X (i + 1))) := by
    have : herm s x x = ∑ a ∈ Finset.range (m + 1), conj (X a) * F a := by
      rw [Finset.sum_range]
      exact Finset.sum_congr rfl fun a _ => by rw [hXx, hFx]
    refine this.trans (Eq.trans ?_ (Finset.sum_congr rfl fun i hi' => by rw [← hF i (Finset.mem_range.1 hi')]))
    have e : ∀ a, conj (X a) * F a = conj (C a) * F a - (↑s⁻¹ : ℂ) ^ 2 * (conj (C (a + 1)) * F a) := fun a => by
      rw [hXC a, map_sub, map_mul, map_pow, conj_s hs]; ring
    simp only [e, Finset.sum_sub_distrib]
    rw [Finset.sum_range_succ', C0, Finset.sum_range_succ (fun a => (↑s⁻¹ : ℂ) ^ 2 * (conj (C (a + 1)) * F a)), Cm, map_zero, zero_mul,
      zero_mul, mul_zero, add_zero, add_zero, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun a _ => by ring
  have hre : (herm s x x).re = tri s (2 * (s : ℂ).re) C m := by
    rw [hval, Complex.re_sum, tri]
    refine Finset.sum_congr rfl fun k _ => ?_
    have h1 : (s : ℂ) + ↑s⁻¹ = ((2 * (s : ℂ).re : ℝ) : ℂ) := by rw [← conj_s hs, Complex.add_conj]
    have h2 : conj (C (k + 1)) * C (k + 1) = ((‖C (k + 1)‖ ^ 2 : ℝ) : ℂ) := by
      rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]
    have h3 : conj (C (k + 1)) * (-(↑s⁻¹ : ℂ) * (X k - X (k + 1))) = ((2 * (s : ℂ).re * ‖C (k + 1)‖ ^ 2 : ℝ) : ℂ)
        - conj ((s : ℂ) * conj (C k) * C (k + 1)) - (s : ℂ) * conj (C (k + 1)) * C (k + 2) := by
      rw [hXC, hXC, Complex.ofReal_mul, ← h1, ← h2, map_mul, map_mul, Complex.conj_conj, conj_s hs]
      linear_combination (conj (C (k + 1)) * (s : ℂ) * (C (k + 1) - C (k + 2))) * hi
    rw [h3, Complex.sub_re, Complex.sub_re, Complex.ofReal_re, Complex.conj_re]
    rfl
  have hC := eq_zero_of_tri_le hs C0 m hq Cm (by rw [← hre, h]; exact le_rfl)
  ext a
  have ha := a.2
  rw [← hXx a, hXC, hC a (by omega)]
  rcases Nat.lt_or_ge a m with h' | h'
  · rw [hC (a + 1) (by omega)]; simp
  · rw [show (a : ℕ) + 1 = m + 1 by omega, Cm]; simp

/-! ## The bound -/

/-- If all eigenvalues of `U` have absolute value at most one, then `|det(1 − U)| ≤ 2^n`. -/
theorem norm_det_one_sub_le {V : Type*} [AddCommGroup V] [Module ℂ V] [Module.Finite ℂ V] (U : Module.End ℂ V)
    (h : ∀ (c : ℂ) (x : V), x ≠ 0 → U x = c • x → ‖c‖ ≤ 1) : ‖(1 - U : Module.End ℂ V).det‖ ≤ 2 ^ Module.finrank ℂ V := by
  have h1 : (1 - U : Module.End ℂ V).det = U.charpoly.eval 1 := by rw [LinearMap.eval_charpoly, map_one]
  have h2 := (IsAlgClosed.splits U.charpoly).eval_eq_prod_roots_of_monic U.charpoly_monic 1
  have hr : ∀ c ∈ U.charpoly.roots, ‖1 - c‖ ≤ 2 := fun c hc => by
    obtain ⟨x, hx⟩ := ((Module.End.hasEigenvalue_iff_isRoot_charpoly U c).2 (Polynomial.isRoot_of_mem_roots hc)).exists_hasEigenvector
    have := h c x hx.2 hx.apply_eq_smul
    exact (norm_sub_le _ _).trans (by rw [norm_one]; linarith)
  rw [h1, h2, ← U.charpoly_natDegree, ← Polynomial.splits_iff_card_roots.1 (IsAlgClosed.splits U.charpoly)]
  generalize U.charpoly.roots = S at hr
  induction S using Multiset.induction_on with
  | empty => simp
  | cons a S ih =>
    rw [Multiset.map_cons, Multiset.prod_cons, norm_mul, Multiset.card_cons, pow_succ']
    exact mul_le_mul (hr a (Multiset.mem_cons_self _ _)) (ih fun c hc => hr c (Multiset.mem_cons_of_mem hc)) (norm_nonneg _)
      zero_le_two

theorem geomT_eq_qNat (hs : ‖(s : ℂ)‖ = 1) (n : ℕ) : geomT ((s : ℂ) ^ 2) n = (s : ℂ) ^ n * qNat (2 * (s : ℂ).re) (n + 1) := by
  have hi : (s : ℂ) * ↑s⁻¹ = 1 := Units.mul_inv s
  have h1 : ((2 * (s : ℂ).re : ℝ) : ℂ) = (s : ℂ) + ↑s⁻¹ := by rw [← conj_s hs, Complex.add_conj]
  have key : ∀ n, geomT ((s : ℂ) ^ 2) n = (s : ℂ) ^ n * qNat (2 * (s : ℂ).re) (n + 1)
      ∧ geomT ((s : ℂ) ^ 2) (n + 1) = (s : ℂ) ^ (n + 1) * qNat (2 * (s : ℂ).re) (n + 2) := fun n => by
    induction n with
    | zero =>
      have g0 : geomT ((s : ℂ) ^ 2) 0 = 1 := by simp [geomT]
      refine ⟨by simp [g0, qNat], ?_⟩
      rw [geomT_succ, g0]
      have : qNat (2 * (s : ℂ).re) (0 + 2) = 2 * (s : ℂ).re := by simp [qNat]
      rw [this, h1]; linear_combination -hi
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      have e : qNat (2 * (s : ℂ).re) (n + 1 + 2) = 2 * (s : ℂ).re * qNat (2 * (s : ℂ).re) (n + 2) - qNat (2 * (s : ℂ).re) (n + 1) := rfl
      have g1 := geomT_succ ((s : ℂ) ^ 2) (n + 1)
      have g2 := geomT_succ ((s : ℂ) ^ 2) n
      rw [e, Complex.ofReal_sub, Complex.ofReal_mul, h1]
      linear_combination g1 - (s : ℂ) ^ 2 * g2 + ((s : ℂ) ^ 2 + 1) * ih.2 - (s : ℂ) ^ 2 * ih.1
        - (s : ℂ) ^ (n + 1) * qNat (2 * (s : ℂ).re) (n + 2) * hi
  exact (key n).1

theorem norm_burauN_det_le (hs : ‖(s : ℂ)‖ = 1) (hq : ∀ k ≤ m + 1, 0 < k → 0 < qNat (2 * (s : ℂ).re) k) (b : Braid m) :
    ‖(burauN (R := ℂ) (s ^ 2) m b).det‖ ≤ 2 ^ m * ‖geomT ((s : ℂ) ^ 2) m‖ := by
  set B := (burauOp (s ^ 2) m b : Op ℂ (Fin (m + 1))) with hB
  set l := powFun ((s : ℂ) ^ 2) m with hl
  set g := geomT ((s : ℂ) ^ 2) m with hg
  have hlB : ∀ f, l (B f) = l f := by
    have := powFun_burauOp (R := ℂ) (t := s ^ 2) b; rwa [Units.val_pow_eq_pow_val] at this
  have hB1 : B (oneFn ℂ _) = oneFn ℂ _ := burauOp_one b
  have hl1 : l (oneFn ℂ _) = g := powFun_one _ _
  have g0 : g ≠ 0 := by
    rw [hg, geomT_eq_qNat hs]
    exact mul_ne_zero (pow_ne_zero _ s.ne_zero) (Complex.ofReal_ne_zero.2 (hq _ le_rfl (Nat.succ_pos _)).ne')
  let U : Op ℂ (Fin (m + 1)) := B - (2 * g⁻¹) • l.smulRight (oneFn ℂ _)
  have hUa : ∀ x, U x = B x - (2 * g⁻¹ * l x) • oneFn ℂ _ := fun x => by simp [U, smul_smul]
  have hU : ‖(1 - U).det‖ ≤ 2 ^ (m + 1) := by
    refine (norm_det_one_sub_le U fun c x hx hc => ?_).trans (by
      rw [show Module.finrank ℂ (Sp ℂ (Fin (m + 1))) = m + 1 from (Module.finrank_fin_fun ℂ)])
    have h2 : (c + 1) * l x = 0 := by
      have := congrArg l hc
      rw [hUa, map_sub, map_smul, map_smul, hlB, hl1, smul_eq_mul, smul_eq_mul] at this
      linear_combination -this - 2 * l x * inv_mul_cancel₀ g0
    rcases mul_eq_zero.1 h2 with h3 | h3
    · rw [eq_neg_of_add_eq_zero_left h3, norm_neg, norm_one]
    · have h4 : B x = c • x := by rw [← hc, hUa, h3, mul_zero, zero_smul, sub_zero]
      have h6 := herm_burauOp hs b x x
      rw [← hB, h4, herm_smul_left, herm_smul_right] at h6
      have h7 : herm s x x ≠ 0 := fun h => hx (form_ne_zero hs hq h3 h)
      have h8 : conj c * c = 1 := by
        have : (conj c * c - 1) * herm s x x = 0 := by linear_combination h6
        exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right h7)
      have h9 : ‖c‖ ^ 2 = 1 := by
        have := congrArg norm h8
        rwa [norm_mul, Complex.norm_conj, norm_one, ← sq] at this
      exact ((pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h9).le
  obtain ⟨K, hK⟩ : ∃ K : ℂ, ∀ c : ℂ, (1 - B + c • l.smulRight (oneFn ℂ _)).det = (1 - B).det + c * K := ⟨_, det_add_smul_rankOne _ _ _⟩
  have hB0 : (1 - B).det = 0 := by
    rw [LinearMap.det_eq_zero_iff_ker_ne_bot, Submodule.ne_bot_iff]
    refine ⟨oneFn ℂ _, ?_, fun h => one_ne_zero (congrFun h 0)⟩
    rw [LinearMap.mem_ker, LinearMap.sub_apply, hB1, Module.End.one_apply, sub_self]
  have k1 : (burauN (R := ℂ) (s ^ 2) m b).det = K := by
    have := hK 1
    rw [one_smul, hB0, one_mul, zero_add] at this
    rw [← this, burauN, Units.val_pow_eq_pow_val]
  have k2 : (1 - U).det = 2 * g⁻¹ * K := by
    rw [show 1 - U = 1 - B + (2 * g⁻¹) • l.smulRight (oneFn ℂ _) by simp only [U]; abel, hK, hB0, zero_add]
  rw [k2, norm_mul, norm_mul, norm_inv, Complex.norm_ofNat, pow_succ] at hU
  rw [k1]
  have gp : 0 < ‖g‖ := norm_pos_iff.2 g0
  have : 2 * ‖g‖⁻¹ * ‖K‖ * ‖g‖ = 2 * ‖K‖ := by
    rw [mul_right_comm, mul_assoc 2, inv_mul_cancel₀ gp.ne', mul_one]
  nlinarith [mul_le_mul_of_nonneg_right hU gp.le]

/-- **A bound for the Alexander polynomial of a closed braid on the unit circle.** Let `|s| = 1`, with `[1], …, [m + 1]` positive.
For every braid on `m + 1` strands, `[m + 1] · |∇| ≤ 2^m`, with `∇` the Conway polynomial of the closure at `z = s − s⁻¹`. -/
theorem qNat_mul_norm_conway_le (hs : ‖(s : ℂ)‖ = 1) (hq : ∀ k ≤ m + 1, 0 < k → 0 < qNat (2 * (s : ℂ).re) k)
    {D : BraidClosure → ℂ} (hD : IsConway s D) (b : Braid m) :
    qNat (2 * (s : ℂ).re) (m + 1) * ‖D (close ⟨m, b⟩)‖ ≤ 2 ^ m := by
  have h1 := congrArg norm (burau_det hD b)
  have hsi : ‖(↑s⁻¹ : ℂ)‖ = 1 := by rw [Units.val_inv_eq_inv_val, norm_inv, hs, inv_one]
  have hq1 := hq (m + 1) le_rfl (Nat.succ_pos _)
  have hg : ‖geomT ((s : ℂ) ^ 2) m‖ = qNat (2 * (s : ℂ).re) (m + 1) := by
    rw [geomT_eq_qNat hs, norm_mul, norm_pow, hs, one_pow, one_mul, Complex.norm_real, Real.norm_of_nonneg hq1.le]
  have h2 := norm_burauN_det_le hs hq b
  rw [norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, norm_neg, hsi, one_pow, one_mul, Units.val_zpow_eq_zpow_val, Units.val_neg,
    norm_zpow, norm_neg, hsi, one_zpow, one_mul, hg] at h1
  rw [h1, hg] at h2
  nlinarith

end QOU.LinkCarrier
