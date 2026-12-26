import Mathlib.Data.Int.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.PowerSeries.Order
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# Rationality from Riemann–Roch: the arithmetic

`S n = ∑_{deg c = n} q ^ l(c)` over divisor classes, `δ` the least positive degree of a divisor,
`h` the number of classes of degree `0`, `e = l(0)`. Riemann–Roch gives
`S n = q ^ (n + c) S (-2 c - n)`, and `(q ^ e - 1) A n = S n - h [δ ∣ n]` for the number `A n` of
effective divisors of degree `n`. From these alone,
`(1 - X ^ δ) (1 - q ^ δ X ^ δ) ∑ A n X ^ n` is a polynomial `L` of degree `2 (δ - c)`, with
`L (0) = 1`, `(q ^ e - 1) L (1) = (q ^ δ - 1) h` and `q ^ n a_{2 (δ - c) - n} = q ^ (δ - c) a_n`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset Polynomial

namespace RiemannRoch

/-- What Riemann–Roch gives about the numbers `A n` of effective divisors. -/
structure ZetaData (q δ e : ℕ) (c : ℤ) (h : ℕ) (S : ℤ → ℕ) (A : ℕ → ℕ) : Prop where
  hq : 1 < q
  hδ : 0 < δ
  he : 0 < e
  zero_of_not_dvd : ∀ n : ℤ, ¬(δ : ℤ) ∣ n → S n = 0
  of_neg : ∀ n : ℤ, n < 0 → (δ : ℤ) ∣ n → S n = h
  dual : ∀ n : ℤ, (S n : ℚ) = (q : ℚ) ^ (n + c) * S (-2 * c - n)
  eff : ∀ n : ℕ, ((q : ℚ) ^ e - 1) * A n = S n - if δ ∣ n then (h : ℚ) else 0
  eff_zero : A 0 = 1

/-- The denominator `(1 - X ^ δ) (1 - q ^ δ X ^ δ)`. -/
noncomputable def zetaDenom (q δ : ℕ) : ℤ[X] := (1 - X ^ δ) * (1 - C ((q : ℤ) ^ δ) * X ^ δ)

/-- The numerator `L`, cut off at degree `2 (δ - c)`. -/
noncomputable def zetaNumer (q δ : ℕ) (c : ℤ) (A : ℕ → ℕ) : ℤ[X] :=
  PowerSeries.trunc ((2 * (δ - c)).toNat + 1)
    ((zetaDenom q δ : PowerSeries ℤ) * PowerSeries.mk fun n => (A n : ℤ))

namespace ZetaData

variable {q δ e : ℕ} {c : ℤ} {h : ℕ} {S : ℤ → ℕ} {A : ℕ → ℕ}

/-- `S n - (1 + q ^ δ) S (n - δ) + q ^ δ S (n - 2 δ)`. -/
def T (q δ : ℕ) (S : ℤ → ℕ) (n : ℤ) : ℚ :=
  S n - (1 + (q : ℚ) ^ δ) * S (n - δ) + (q : ℚ) ^ δ * S (n - 2 * δ)

variable (H : ZetaData q δ e c h S A)
include H

theorem q_ne : (q : ℚ) ≠ 0 := by have := H.hq; positivity

theorem qe_ne : (q : ℚ) ^ e - 1 ≠ 0 := by
  have h1 : (1 : ℚ) < q := by exact_mod_cast H.hq
  exact sub_ne_zero.2 (one_lt_pow₀ h1 H.he.ne').ne'

theorem S_neg (n : ℤ) (hn : n < 0) : (S n : ℚ) = if (δ : ℤ) ∣ n then (h : ℚ) else 0 := by
  split_ifs with hd
  · rw [H.of_neg n hn hd]
  · rw [H.zero_of_not_dvd n hd, Nat.cast_zero]

theorem T_neg (n : ℤ) (hn : n < 0) : T q δ S n = 0 := by
  have hδ := H.hδ
  rw [T, H.S_neg n hn, H.S_neg (n - δ) (by omega), H.S_neg (n - 2 * δ) (by omega)]
  have h1 : (δ : ℤ) ∣ n - δ ↔ (δ : ℤ) ∣ n := dvd_sub_self_right
  have h2 : (δ : ℤ) ∣ n - 2 * δ ↔ (δ : ℤ) ∣ n :=
    ⟨fun h => by simpa using dvd_add h (Dvd.intro_left 2 rfl : (δ : ℤ) ∣ 2 * δ),
      fun h => dvd_sub h (Dvd.intro_left 2 rfl)⟩
  simp only [h1, h2]
  split_ifs <;> ring

theorem T_dual (n : ℤ) : T q δ S (2 * (δ - c) - n) = (q : ℚ) ^ (δ - c - n) * T q δ S n := by
  have hq := H.q_ne
  have e0 := H.dual (2 * (δ - c) - n)
  have e1 := H.dual (2 * (δ - c) - n - δ)
  have e2 := H.dual (2 * (δ - c) - n - 2 * δ)
  rw [show -2 * c - (2 * (δ - c) - n) = n - 2 * δ by ring,
    show 2 * ((δ : ℤ) - c) - n + c = (δ - c - n) + δ by ring, zpow_add₀ hq, zpow_natCast] at e0
  rw [show -2 * c - (2 * (δ - c) - n - δ) = n - δ by ring,
    show 2 * ((δ : ℤ) - c) - n - δ + c = (δ - c - n) by ring] at e1
  rw [show -2 * c - (2 * (δ - c) - n - 2 * δ) = n by ring,
    show 2 * ((δ : ℤ) - c) - n - 2 * δ + c = (δ - c - n) - δ by ring, zpow_sub₀ hq,
    zpow_natCast] at e2
  rw [T, T, e0, e1, e2, div_eq_mul_inv]
  linear_combination ((q : ℚ) ^ ((δ : ℤ) - c - n) * (S n : ℚ)) *
    mul_inv_cancel₀ (pow_ne_zero δ hq)

theorem T_large (n : ℤ) (hn : 2 * (δ - c) < n) : T q δ S n = 0 := by
  have := H.T_dual n
  rw [H.T_neg _ (by omega)] at this
  exact (mul_eq_zero.1 this.symm).resolve_left (zpow_ne_zero _ H.q_ne)

/-- The coefficients of `denominator * Z`. -/
theorem coeff_mul (n : ℕ) : ((q : ℚ) ^ e - 1) * ((PowerSeries.coeff n
    ((zetaDenom q δ : PowerSeries ℤ) * PowerSeries.mk fun n => (A n : ℤ)) : ℤ) : ℚ) =
      T q δ S n := by
  have hδ := H.hδ
  -- `B n = (q ^ e - 1) A n`, extended by zero to negative `n`
  have key : ∀ j : ℕ, ((q : ℚ) ^ e - 1) * (if j ≤ n then (A (n - j) : ℚ) else 0) =
      S (n - j) - if (δ : ℤ) ∣ n - j then (h : ℚ) else 0 := by
    intro j
    split_ifs with h1 h2 h2
    · have := H.eff (n - j)
      rw [this]; push_cast [Nat.cast_sub h1]
      rw [if_pos]; exact_mod_cast (Nat.cast_sub (R := ℤ) h1) ▸ h2
    · have := H.eff (n - j)
      rw [this]; push_cast [Nat.cast_sub h1]
      rw [if_neg]; intro h3; apply h2; rw [← Nat.cast_sub h1]; exact_mod_cast h3
    · rw [H.S_neg _ (by omega), if_pos h2]; ring
    · rw [H.S_neg _ (by omega), if_neg h2]; ring
  have hden : (zetaDenom q δ : PowerSeries ℤ) = 1 - PowerSeries.C (1 + (q : ℤ) ^ δ) * PowerSeries.X ^ δ
      + PowerSeries.C ((q : ℤ) ^ δ) * PowerSeries.X ^ (2 * δ) := by
    rw [zetaDenom]
    push_cast [Polynomial.coe_mul, Polynomial.coe_sub, Polynomial.coe_pow]
    simp only [map_add, map_one, map_pow]
    ring
  have hcoeff : PowerSeries.coeff n
      ((zetaDenom q δ : PowerSeries ℤ) * PowerSeries.mk fun n => (A n : ℤ)) =
      (A n : ℤ) - (1 + (q : ℤ) ^ δ) * (if δ ≤ n then (A (n - δ) : ℤ) else 0) +
        (q : ℤ) ^ δ * (if 2 * δ ≤ n then (A (n - 2 * δ) : ℤ) else 0) := by
    rw [hden, add_mul, sub_mul, one_mul, mul_assoc, mul_assoc, map_add, map_sub,
      PowerSeries.coeff_C_mul, PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow_mul',
      PowerSeries.coeff_X_pow_mul']
    simp only [PowerSeries.coeff_mk]
  rw [hcoeff]
  have k0 := key 0
  have k1 := key δ
  have k2 := key (2 * δ)
  have d1 : (δ : ℤ) ∣ n - δ ↔ (δ : ℤ) ∣ n := dvd_sub_self_right
  have d2 : (δ : ℤ) ∣ n - 2 * δ ↔ (δ : ℤ) ∣ n :=
    ⟨fun h => by simpa using dvd_add h (Dvd.intro_left 2 rfl : (δ : ℤ) ∣ 2 * δ),
      fun h => dvd_sub h (Dvd.intro_left 2 rfl)⟩
  push_cast at k0 k1 k2 ⊢
  simp only [d1, d2, sub_zero, Nat.zero_le, if_true, Nat.sub_zero] at k0 k1 k2
  rw [T]
  linear_combination k0 - (1 + (q : ℚ) ^ δ) * k1 + (q : ℚ) ^ δ * k2

theorem T_zero : T q δ S 0 = (q : ℚ) ^ e - 1 := by
  have := H.coeff_mul 0
  rw [Nat.cast_zero] at this
  rw [← this]
  have h0 : δ ≠ 0 := H.hδ.ne'
  simp [zetaDenom, H.eff_zero, h0]

theorem deg_nonneg : 0 ≤ δ - c := by
  by_contra hlt
  exact H.qe_ne (H.T_zero ▸ H.T_large 0 (by omega))

/-- **Rationality**: `(1 - X ^ δ) (1 - q ^ δ X ^ δ) Z = L`. -/
theorem denom_mul_eq : (zetaDenom q δ : PowerSeries ℤ) * PowerSeries.mk (fun n => (A n : ℤ)) =
    (zetaNumer q δ c A : PowerSeries ℤ) := by
  ext n
  rw [Polynomial.coeff_coe, zetaNumer, PowerSeries.coeff_trunc]
  split_ifs with hn
  · rfl
  have h1 := H.coeff_mul n
  rw [H.T_large n (by have := H.deg_nonneg; omega)] at h1
  exact_mod_cast (mul_eq_zero.1 h1).resolve_left H.qe_ne

theorem coeff_numer (n : ℕ) :
    ((q : ℚ) ^ e - 1) * ((zetaNumer q δ c A).coeff n : ℚ) = T q δ S n := by
  rw [← Polynomial.coeff_coe, ← H.denom_mul_eq, H.coeff_mul]

theorem coeff_numer_zero : (zetaNumer q δ c A).coeff 0 = 1 := by
  have := H.coeff_numer 0
  rw [Nat.cast_zero, H.T_zero, mul_eq_left₀ H.qe_ne] at this
  exact_mod_cast this

/-- **The functional equation, on coefficients**: `q ^ n a_{2m - n} = q ^ m a_n`, `m = δ - c`. -/
theorem coeff_numer_dual {m n : ℕ} (hm : (m : ℤ) = δ - c) (hn : n ≤ 2 * m) :
    (q : ℤ) ^ n * (zetaNumer q δ c A).coeff (2 * m - n) =
      (q : ℤ) ^ m * (zetaNumer q δ c A).coeff n := by
  have h1 := H.coeff_numer (2 * m - n)
  have h2 := H.coeff_numer n
  have h3 := H.T_dual n
  rw [← hm] at h3
  push_cast [Nat.cast_sub hn] at h1
  rw [h3, ← h2, zpow_sub₀ H.q_ne, zpow_natCast, zpow_natCast] at h1
  have h4 : (q : ℚ) ^ n ≠ 0 := pow_ne_zero _ H.q_ne
  have : (q : ℚ) ^ n * ((zetaNumer q δ c A).coeff (2 * m - n) : ℚ) =
      (q : ℚ) ^ m * ((zetaNumer q δ c A).coeff n : ℚ) := by
    refine mul_left_cancel₀ H.qe_ne ?_
    rw [mul_left_comm, h1, div_eq_mul_inv]
    linear_combination ((q : ℚ) ^ m * ((q : ℚ) ^ e - 1) * ((zetaNumer q δ c A).coeff n : ℚ)) *
      mul_inv_cancel₀ h4
  exact_mod_cast this

theorem coeff_numer_top {m : ℕ} (hm : (m : ℤ) = δ - c) :
    (zetaNumer q δ c A).coeff (2 * m) = (q : ℤ) ^ m := by
  simpa [H.coeff_numer_zero] using H.coeff_numer_dual hm (Nat.zero_le _)

/-- **The degree of `L`** is `2 (δ - c)`. -/
theorem natDegree_numer {m : ℕ} (hm : (m : ℤ) = δ - c) :
    (zetaNumer q δ c A).natDegree = 2 * m := by
  refine le_antisymm (natDegree_le_iff_coeff_eq_zero.2 fun n hn => ?_)
    (le_natDegree_of_ne_zero ?_)
  · have h1 := H.coeff_numer n
    rw [H.T_large n (by omega)] at h1
    exact_mod_cast (mul_eq_zero.1 h1).resolve_left H.qe_ne
  · rw [H.coeff_numer_top hm]
    exact pow_ne_zero _ (by have := H.hq; omega)

/-- **The class number formula**: `(q ^ e - 1) L(1) = (q ^ δ - 1) h`. -/
theorem eval_one_numer : ((q : ℤ) ^ e - 1) * (zetaNumer q δ c A).eval 1 = ((q : ℤ) ^ δ - 1) * h := by
  obtain ⟨m, hm⟩ := Int.eq_ofNat_of_zero_le H.deg_nonneg
  have hδ := H.hδ
  set K := 2 * m + 1 with hK
  let G : ℤ → ℚ := fun n => S n - (q : ℚ) ^ δ * S (n - δ)
  have hT : ∀ n : ℤ, T q δ S n = G n - G (n - δ) := fun n => by
    simp only [T, G]
    rw [show n - δ - δ = n - 2 * (δ : ℤ) by ring]; ring
  have hsum : ((q : ℚ) ^ e - 1) * (((zetaNumer q δ c A).eval 1 : ℤ) : ℚ) = ∑ n ∈ range K, T q δ S n := by
    rw [eval_eq_sum_range, H.natDegree_numer hm.symm]
    push_cast
    rw [mul_sum]
    refine sum_congr rfl fun n _ => ?_
    rw [one_pow, mul_one, H.coeff_numer]
  have hG : ∀ n : ℤ, -2 * c < n - δ → G n = 0 := fun n hn => by
    have hS : ∀ j : ℤ, -2 * c < j → (S j : ℚ) = (q : ℚ) ^ (j + c) *
        if (δ : ℤ) ∣ -2 * c - j then (h : ℚ) else 0 := fun j hj => by
      rw [H.dual, H.S_neg _ (by omega)]
    simp only [G]
    rw [hS n (by omega), hS _ hn, show -2 * c - (n - δ) = -2 * c - n + δ by ring,
      show n - δ + c = n + c - δ by ring, zpow_sub₀ H.q_ne, zpow_natCast]
    simp only [dvd_add_self_right]
    have := pow_ne_zero δ H.q_ne
    rw [div_eq_mul_inv]
    linear_combination (-((q : ℚ) ^ (n + c) * (if (δ : ℤ) ∣ -2 * c - n then (h : ℚ) else 0))) *
      mul_inv_cancel₀ this
  have h1 : ∑ i ∈ range (δ + K), G (i - δ) = ∑ i ∈ range δ, G (i - δ) + ∑ i ∈ range K, G i := by
    rw [sum_range_add]
    congr 1
    exact sum_congr rfl fun i _ => by congr 1; push_cast; ring
  have h2 : ∑ i ∈ range (K + δ), G (i - δ) = ∑ i ∈ range K, G (i - δ) := by
    rw [sum_range_add, add_eq_left]
    refine sum_eq_zero fun i _ => hG _ ?_
    push_cast; omega
  have h3 : ∑ i ∈ range δ, G (i - δ) = (1 - (q : ℚ) ^ δ) * h := by
    obtain ⟨d, rfl⟩ : ∃ d, δ = d + 1 := ⟨δ - 1, by omega⟩
    rw [sum_range_succ', sum_eq_zero, zero_add]
    · simp only [G]
      rw [H.S_neg _ (by push_cast; omega), H.S_neg _ (by push_cast; omega), if_pos, if_pos]
      · ring
      · exact ⟨-2, by push_cast; ring⟩
      · exact ⟨-1, by push_cast; ring⟩
    · intro i hi
      rw [mem_range] at hi
      have nd : ¬((d + 1 : ℕ) : ℤ) ∣ ((i + 1 : ℕ) : ℤ) - ((d + 1 : ℕ) : ℤ) := by
        rw [dvd_sub_self_right]; intro h
        have := Nat.le_of_dvd (by omega) (Int.natCast_dvd_natCast.1 h); omega
      simp only [G]
      rw [H.S_neg _ (by push_cast; omega), H.S_neg _ (by push_cast; omega), if_neg nd, if_neg]
      · ring
      · rwa [dvd_sub_self_right]
  have : ((q : ℚ) ^ e - 1) * (((zetaNumer q δ c A).eval 1 : ℤ) : ℚ) = ((q : ℚ) ^ δ - 1) * h := by
    rw [hsum, sum_congr rfl fun (n : ℕ) _ => hT n, sum_sub_distrib]
    rw [add_comm K δ, h1, h3] at h2
    linear_combination h2
  exact_mod_cast this

end ZetaData

end RiemannRoch
