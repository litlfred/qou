/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.H4GPMTModifiedDimensionCumulants
import MathlibExt.RingTheory.DividedPowers.ExpLog
import HeckeTemperleyLieb.QIntegerCanonical
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# General-`K` GPMT Generating Function, All-`K` Two-Row Ocneanu Normalization, `PowerSeries.exp` Mayer–Ursell Identity, and Padé Cluster Resummation (`qou-xsmr`, `qou-rgj8`)

This module formalizes (`0 sorry`, standard axioms only, zero `Real.*` or `QOU/Transcendental/`
imports) the general-`K` Geer–Patureau-Mirand–Turaev (GPMT) modified quantum dimension calculus
at Convention D (`z_D = q^3 / (q^2 + 1)`), the all-`K` two-row Ocneanu–Wenzl trace normalization,
the formal exponential generating-series identities over `[CommRing R] [Algebra ℚ R]` via
`PowerSeries.exp`, and the division-free `[1/1]` and `[2/2]` Padé–Hankel cluster resummation
syzygies over `[CommRing R]`:

1. **§1 All-`K` Two-Row Ocneanu–Wenzl Weight Normalization (`two_row_ocneanu_weight_sum_eq_one`):**
   - Defines the two-row Catalan–Bratteli Specht dimension
     `fTwoRow K m = K.choose m - (if m = 0 then 0 else K.choose (m - 1))` (zero for `2 m > K`)
     and the Convention-D two-row Ocneanu–Wenzl weight
     `twoRowOcneanuWeight q K m = qIntBal q (K - 2 * m + 1) / (qIntBal q 2) ^ K`.
   - Proves agreement with `w4`, `w31`, and `w22` of `H4GPMTModifiedDimensionCumulants` at `K = 4`,
     and proves **`two_row_ocneanu_weight_sum_eq_one`** (`twoRow_ocneanuWeight_sum_eq_one`):
     for **every** `K : ℕ` and generic `q` (`q`, `q − q⁻¹`, `q + q⁻¹` units) over any `[CommRing R]`,
     `∑ m ∈ Finset.range (K / 2 + 1), (fTwoRow K m : F) * twoRowOcneanuWeight q K m = 1`.

2. **§2 Hasse–Schmidt Taylor Quotient `dModGeneral` & `r = 1` Closed Form (`d_mod_general_one_closed_form`):**
   - Defines the shifted Convention-D Taylor polynomial `ocneanuTaylorPoly q lam ∈ Polynomial F`
     evaluating `w_λ(q, z_D + X)` cell-by-cell and sets
     `dModGeneral r q lam = (ocneanuTaylorPoly q lam).coeff r`
     (`= (1 / r!) ∂^r w_λ / ∂z^r |_{z = z_D}`).
   - Proves `x_pow_dvd_ocneanu_taylor_poly` (`X ^ m(λ) ∣ ocneanuTaylorPoly q lam`),
     `d_mod_general_one_closed_form` (`dModGeneral_one_closed_form`) whenever `(2, 0)` is the
     unique content-`(-2)` cell of `lam`, exact agreement with `dMod111`, `dMod211`, and `dMod1111`,
     and defines `sGPMT K q` and `muGPMT K q` across `K = 3..8` (agreeing with `H3`/`H4` at `K = 3, 4`).

3. **§3 Formal `PowerSeries.exp` Identities Over `[CommRing R] [Algebra ℚ R]`:**
   - Proves **`s_gpmt_egf_eq_exp_mul_a_gpmt`**: the binomial transform `s_K = ∑_{j ≤ K} C(K, j) a_j`
     lifts in `PowerSeries R` to `sEgf a = PowerSeries.exp R * aEgf a`.
   - Defines the formal exponential composition `expZeroConst M` using `PowerSeries.exp R`
     coefficients on any `M : PowerSeries R` with `coeff 0 M = 0`, defines the 2-body-screened
     Mayer–Ursell series `mGPMT μ` (`μ_0 = μ_1 = μ_2 = 0`) and `zGPMT μ = expZeroConst (mGPMT μ)`,
     and proves **`z_gpmt_eq_exp_m_gpmt`** (`Z_GPMT μ = PowerSeries.exp (M_GPMT μ)` stabilized at
     degree `K` and expanded explicitly through `K = 8`: `Z_0 = 1`, `Z_1 = Z_2 = 0`, `Z_3 = μ_3`,
     `Z_4 = μ_4`, `Z_5 = μ_5`, `Z_6 = μ_6 + 10 μ_3^2`, `Z_7 = μ_7 + 35 μ_3 μ_4`,
     `Z_8 = μ_8 + 56 μ_3 μ_5 + 35 μ_4^2`).

4. **§4 `[1/1]` & `[2/2]` Padé–Hankel Cluster Resummation Syzygies (`[CommRing R]`):**
   - Proves the division-free `[1/1]` order-3 syzygy **`pade11_order_three_syzygy`** and `[2/2]`
     order-5 Hankel Cramer syzygy **`pade22_hankel_order_five_syzygy`** over **every** `[CommRing R]`,
     plus rational error formulas `pade11_cluster_error_formula` and `pade22_cluster_error_formula`.

-- Ref: [wenzl1988] Wenzl, Invent. Math. 92 (1988) 349-383
-- Ref: [macdonald1995] Macdonald, Symmetric Functions and Hall Polynomials, 2nd ed., OUP (1995)
-- Ref: [lusztig1993] Lusztig, Introduction to Quantum Groups, Birkhäuser (1993)
-/

set_option autoImplicit false

namespace QOU.MassTheory.GeneralKGPMTGeneratingFunctionAndPadeResummation

open scoped BigOperators
open QOU.QInteger (qIntBal qIntBal_def)
open QOU.BraidsAndKnots.NucleonIdempotentModifiedTrace (zD dMod111)
open QOU.MassTheory.H4GPMTModifiedDimensionCumulants
  (w4 w31 w22 dMod211 dMod1111 sRow3GPMT_H4 mu3GPMT_H4 mu4GPMT_H4)

/-! ## §1 All-`K` Two-Row Ocneanu–Wenzl Weight Normalization (`two_row_ocneanu_weight_sum_eq_one`) -/

section AllKTwoRowOcneanuWeights

/-- Two-row Specht dimension `f^{(K - m, m)} = C(K, m) - C(K, m - 1)` for `2 m ≤ K`, and `0` for `2 m > K`. -/
def fTwoRow (K m : ℕ) : ℕ :=
  if K < 2 * m then 0
  else K.choose m - (if m = 0 then 0 else K.choose (m - 1))

/-- Convention-D (`z_D = q^3 / (q^2 + 1)`) Ocneanu–Wenzl weight of the two-row partition `(K - m, m)`:
`w_{(K - m, m)}(q, z_D) = [K - 2 m + 1]_q / [2]_q^K`. -/
noncomputable def twoRowOcneanuWeight {R : Type*} [CommRing R] (q : R) (K m : ℕ) : R :=
  qIntBal q (K - 2 * m + 1) * Ring.inverse ((qIntBal q 2) ^ K)

/-- `[2]_q = q + q⁻¹` over a commutative ring, given that `q − q⁻¹` is a unit. -/
theorem q_int_bal_two {R : Type*} [CommRing R] (q : R)
    (hqdiff : IsUnit (q - Ring.inverse q)) :
    qIntBal q 2 = q + Ring.inverse q := by
  have hd := Ring.mul_inverse_cancel _ hqdiff
  show (q ^ 2 - Ring.inverse q ^ 2) * Ring.inverse (q - Ring.inverse q) = _
  linear_combination (q + Ring.inverse q) * hd

theorem f_two_row_zero (K : ℕ) : fTwoRow K 0 = 1 := by
  simp [fTwoRow]

theorem choose_pred_le_choose_of_two_mul_le (K k : ℕ) (hk : 2 * (k + 1) ≤ K) :
    K.choose k ≤ K.choose (k + 1) := by
  have hmul : K.choose k * (K - k) = K.choose (k + 1) * (k + 1) :=
    (Nat.choose_succ_right_eq K k).symm
  have hle : k + 1 ≤ K - k := by omega
  have h1 : K.choose k * (k + 1) ≤ K.choose (k + 1) * (k + 1) := by
    calc
      K.choose k * (k + 1) ≤ K.choose k * (K - k) := Nat.mul_le_mul_left _ hle
      _ = K.choose (k + 1) * (k + 1) := hmul
  exact Nat.le_of_mul_le_mul_right h1 (Nat.succ_pos k)

/-- Bratteli–Catalan recurrence `f^{(K + 1 - (k + 1), k + 1)} = f^{(K - (k + 1), k + 1)} + f^{(K - k, k)}`
for every `2 * (k + 1) ≤ K + 1`. -/
theorem f_two_row_succ_succ (K k : ℕ) (hk : 2 * (k + 1) ≤ K + 1) :
    fTwoRow (K + 1) (k + 1) = fTwoRow K (k + 1) + fTwoRow K k := by
  have hk0 : ¬ K < 2 * k := by omega
  have hk1_succ : ¬ K + 1 < 2 * (k + 1) := by omega
  by_cases hk_strict : 2 * (k + 1) ≤ K
  · have hk1 : ¬ K < 2 * (k + 1) := by omega
    cases k with
    | zero =>
      simp only [fTwoRow, hk1_succ, hk1, hk0, ↓reduceIte, Nat.zero_add, one_ne_zero,
        Nat.sub_self, Nat.choose_one_right, Nat.choose_zero_right]
      omega
    | succ j =>
      have hle_succ : (K + 1).choose (j + 1) ≤ (K + 1).choose (j + 2) :=
        choose_pred_le_choose_of_two_mul_le (K + 1) (j + 1) (by omega)
      have hle_K1 : K.choose (j + 1) ≤ K.choose (j + 2) :=
        choose_pred_le_choose_of_two_mul_le K (j + 1) hk_strict
      have hle_K0 : K.choose j ≤ K.choose (j + 1) :=
        choose_pred_le_choose_of_two_mul_le K j (by omega)
      have hp1 : (K + 1).choose (j + 2) = K.choose (j + 1) + K.choose (j + 2) :=
        Nat.choose_succ_succ K (j + 1)
      have hp0 : (K + 1).choose (j + 1) = K.choose j + K.choose (j + 1) :=
        Nat.choose_succ_succ K j
      unfold fTwoRow
      simp only [hk1_succ, hk1, hk0, ↓reduceIte, Nat.add_eq_zero, one_ne_zero, and_false,
        Nat.add_sub_cancel]
      change (K + 1).choose (j + 2) - (K + 1).choose (j + 1) =
        (K.choose (j + 2) - K.choose (j + 1)) + (K.choose (j + 1) - K.choose j)
      omega
  · -- Diagonal boundary `K = 2 * k + 1`: `K < 2 * (k + 1)`, so `fTwoRow K (k + 1) = 0`.
    have hk_eq : K = 2 * k + 1 := by omega
    subst hk_eq
    have hk1 : 2 * k + 1 < 2 * (k + 1) := by omega
    have hcat : (2 * k + 2).choose (k + 1) = 2 * (2 * k + 1).choose k := by
      have hmul := (Nat.choose_succ_right_eq (2 * k + 1) k).symm
      have hsub : 2 * k + 1 - k = k + 1 := by omega
      rw [hsub] at hmul
      have hsym : (2 * k + 1).choose (k + 1) = (2 * k + 1).choose k := by
        have hs : k + 1 ≤ 2 * k + 1 := by omega
        have hd : 2 * k + 1 - (k + 1) = k := by omega
        rw [← Nat.choose_symm hs, hd]
      have hp : (2 * k + 2).choose (k + 1) = (2 * k + 1).choose k + (2 * k + 1).choose (k + 1) :=
        Nat.choose_succ_succ (2 * k + 1) k
      omega
    cases k with
    | zero =>
      decide
    | succ j =>
      have hle_K0 : (2 * (j + 1) + 1).choose j ≤ (2 * (j + 1) + 1).choose (j + 1) :=
        choose_pred_le_choose_of_two_mul_le (2 * (j + 1) + 1) j (by omega)
      have hp0 : (2 * (j + 1) + 2).choose (j + 1) =
          (2 * (j + 1) + 1).choose j + (2 * (j + 1) + 1).choose (j + 1) :=
        Nat.choose_succ_succ (2 * (j + 1) + 1) j
      have hcat' : (2 * (j + 1) + 2).choose (j + 2) = 2 * (2 * (j + 1) + 1).choose (j + 1) := hcat
      have hzero : fTwoRow (2 * (j + 1) + 1) (j + 2) = 0 := by
        unfold fTwoRow
        simp [hk1]
      rw [hzero, zero_add]
      unfold fTwoRow
      simp only [hk1_succ, hk0, ↓reduceIte, Nat.add_eq_zero, one_ne_zero, and_false,
        Nat.add_sub_cancel]
      change (2 * (j + 1) + 2).choose (j + 2) - (2 * (j + 1) + 2).choose (j + 1) =
        (2 * (j + 1) + 1).choose (j + 1) - (2 * (j + 1) + 1).choose j
      omega

/-- Fundamental `U_q(sl_2)` Chebyshev product rule `[r + 1]_q [2]_q = [r + 2]_q + [r]_q` for all `r : ℕ`. -/
theorem q_int_bal_mul_two {R : Type*} [CommRing R] (q : R) (hq : IsUnit q)
    (hqdiff : IsUnit (q - Ring.inverse q)) (r : ℕ) :
    qIntBal q (r + 1) * qIntBal q 2 = qIntBal q (r + 2) + qIntBal q r := by
  have hqu := Ring.mul_inverse_cancel q hq
  rw [q_int_bal_two q hqdiff]
  show (q ^ (r + 1) - Ring.inverse q ^ (r + 1)) * Ring.inverse (q - Ring.inverse q) *
      (q + Ring.inverse q) =
    (q ^ (r + 2) - Ring.inverse q ^ (r + 2)) * Ring.inverse (q - Ring.inverse q) +
      (q ^ r - Ring.inverse q ^ r) * Ring.inverse (q - Ring.inverse q)
  linear_combination
    (Ring.inverse (q - Ring.inverse q) * (q ^ r - Ring.inverse q ^ r)) * hqu

theorem q_int_bal_zero {R : Type*} [CommRing R] (q : R) : qIntBal q 0 = 0 := by
  show (q ^ 0 - Ring.inverse q ^ 0) * Ring.inverse (q - Ring.inverse q) = 0
  rw [pow_zero, pow_zero, sub_self, zero_mul]

theorem q_int_bal_one {R : Type*} [CommRing R] (q : R)
    (hqdiff : IsUnit (q - Ring.inverse q)) : qIntBal q 1 = 1 := by
  show (q ^ 1 - Ring.inverse q ^ 1) * Ring.inverse (q - Ring.inverse q) = 1
  rw [pow_one, pow_one, Ring.mul_inverse_cancel _ hqdiff]

/-- Cleared-denominator two-row Chebyshev–Catalan sum:
`∑_{m ≤ K/2} f^{(K - m, m)} [K - 2 m + 1]_q = [2]_q^K` for **all** `K : ℕ`. -/
theorem two_row_q_int_bal_sum_eq_pow_two {F : Type*} [CommRing F] (q : F)
    (hq : IsUnit q) (hqdiff : IsUnit (q - Ring.inverse q)) :
    ∀ K : ℕ,
      ∑ m ∈ Finset.range (K / 2 + 1), (fTwoRow K m : F) * qIntBal q (K - 2 * m + 1) =
        (qIntBal q 2) ^ K := by
  intro K
  induction K with
  | zero =>
    simp only [Nat.zero_div, zero_add, Finset.range_one, Finset.sum_singleton, f_two_row_zero,
      Nat.cast_one, one_mul, pow_zero]
    exact q_int_bal_one q hqdiff
  | succ K ih =>
    rw [pow_succ, ← ih, Finset.sum_mul]
    rcases Nat.even_or_odd' K with ⟨d, rfl | rfl⟩
    · -- Even `K = 2 * d`: `(2 * d) / 2 = d` and `(2 * d + 1) / 2 = d`.
      have hd0 : (2 * d) / 2 = d := by omega
      have hd1 : (2 * d + 1) / 2 = d := by omega
      rw [hd0, hd1]
      have hsplit :
          ∑ x ∈ Finset.range (d + 1),
              (fTwoRow (2 * d) x : F) * qIntBal q (2 * d - 2 * x + 1) * qIntBal q 2 =
            ∑ x ∈ Finset.range (d + 1),
              (fTwoRow (2 * d) x : F) * qIntBal q (2 * d - 2 * x + 2) +
            ∑ x ∈ Finset.range (d + 1),
              (fTwoRow (2 * d) x : F) * qIntBal q (2 * d - 2 * x) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [mul_assoc, q_int_bal_mul_two q hq hqdiff (2 * d - 2 * x), mul_add]
      rw [hsplit]
      rw [Finset.sum_range_succ (fun x => (fTwoRow (2 * d) x : F) * qIntBal q (2 * d - 2 * x)) d]
      simp only [Nat.sub_self, q_int_bal_zero, mul_zero, add_zero]
      rw [Finset.sum_range_succ' (fun x => (fTwoRow (2 * d) x : F) * qIntBal q (2 * d - 2 * x + 2)) d]
      rw [Finset.sum_range_succ'
        (fun m => (fTwoRow (2 * d + 1) m : F) * qIntBal q (2 * d + 1 - 2 * m + 1)) d]
      have h0 :
          (fTwoRow (2 * d) 0 : F) * qIntBal q (2 * d - 2 * 0 + 2) =
            (fTwoRow (2 * d + 1) 0 : F) * qIntBal q (2 * d + 1 - 2 * 0 + 1) := by
        simp [f_two_row_zero]
      have hcomb :
          (∑ k ∈ Finset.range d,
              (fTwoRow (2 * d) (k + 1) : F) * qIntBal q (2 * d - 2 * (k + 1) + 2)) +
            (∑ k ∈ Finset.range d,
              (fTwoRow (2 * d) k : F) * qIntBal q (2 * d - 2 * k)) =
          ∑ k ∈ Finset.range d,
            (fTwoRow (2 * d + 1) (k + 1) : F) * qIntBal q (2 * d + 1 - 2 * (k + 1) + 1) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun k hk => ?_
        have hlt : k < d := Finset.mem_range.mp hk
        have hexp1 : 2 * d - 2 * (k + 1) + 2 = 2 * d - 2 * k := by omega
        have hexp2 : 2 * d + 1 - 2 * (k + 1) + 1 = 2 * d - 2 * k := by omega
        have hf : fTwoRow (2 * d + 1) (k + 1) = fTwoRow (2 * d) (k + 1) + fTwoRow (2 * d) k :=
          f_two_row_succ_succ (2 * d) k (by omega)
        rw [hexp1, hexp2, hf, Nat.cast_add, add_mul]
      rw [h0, ← hcomb]
      ring
    · -- Odd `K = 2 * d + 1`: `(2 * d + 1) / 2 = d` and `(2 * d + 2) / 2 = d + 1`.
      have hd0 : (2 * d + 1) / 2 = d := by omega
      have hd1 : (2 * d + 1 + 1) / 2 = d + 1 := by omega
      rw [hd0, hd1]
      have hsplit :
          ∑ x ∈ Finset.range (d + 1),
              (fTwoRow (2 * d + 1) x : F) * qIntBal q (2 * d + 1 - 2 * x + 1) * qIntBal q 2 =
            ∑ x ∈ Finset.range (d + 1),
              (fTwoRow (2 * d + 1) x : F) * qIntBal q (2 * d + 1 - 2 * x + 2) +
            ∑ x ∈ Finset.range (d + 1),
              (fTwoRow (2 * d + 1) x : F) * qIntBal q (2 * d + 1 - 2 * x) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [mul_assoc, q_int_bal_mul_two q hq hqdiff (2 * d + 1 - 2 * x), mul_add]
      rw [hsplit]
      rw [Finset.sum_range_succ'
        (fun m => (fTwoRow (2 * d + 1 + 1) m : F) * qIntBal q (2 * d + 1 + 1 - 2 * m + 1)) (d + 1)]
      rw [Finset.sum_range_succ'
        (fun x => (fTwoRow (2 * d + 1) x : F) * qIntBal q (2 * d + 1 - 2 * x + 2)) d]
      rw [Finset.sum_range_succ
        (fun k => (fTwoRow (2 * d + 1 + 1) (k + 1) : F) * qIntBal q (2 * d + 1 + 1 - 2 * (k + 1) + 1)) d]
      rw [Finset.sum_range_succ
        (fun k => (fTwoRow (2 * d + 1) k : F) * qIntBal q (2 * d + 1 - 2 * k)) d]
      have h0 :
          (fTwoRow (2 * d + 1) 0 : F) * qIntBal q (2 * d + 1 - 2 * 0 + 2) =
            (fTwoRow (2 * d + 1 + 1) 0 : F) * qIntBal q (2 * d + 1 + 1 - 2 * 0 + 1) := by
        simp [f_two_row_zero]
      have htop :
          (fTwoRow (2 * d + 1) d : F) * qIntBal q (2 * d + 1 - 2 * d) =
            (fTwoRow (2 * d + 1 + 1) (d + 1) : F) * qIntBal q (2 * d + 1 + 1 - 2 * (d + 1) + 1) := by
        have hexp1 : 2 * d + 1 - 2 * d = 1 := by omega
        have hexp2 : 2 * d + 1 + 1 - 2 * (d + 1) + 1 = 1 := by omega
        have hf : fTwoRow (2 * d + 1 + 1) (d + 1) = fTwoRow (2 * d + 1) (d + 1) + fTwoRow (2 * d + 1) d :=
          f_two_row_succ_succ (2 * d + 1) d (by omega)
        have hzero : fTwoRow (2 * d + 1) (d + 1) = 0 := by
          unfold fTwoRow
          have hlt : 2 * d + 1 < 2 * (d + 1) := by omega
          simp [hlt]
        rw [hexp1, hexp2, hf, hzero, zero_add]
      have hmid :
          (∑ k ∈ Finset.range d,
              (fTwoRow (2 * d + 1) (k + 1) : F) * qIntBal q (2 * d + 1 - 2 * (k + 1) + 2)) +
            (∑ k ∈ Finset.range d,
              (fTwoRow (2 * d + 1) k : F) * qIntBal q (2 * d + 1 - 2 * k)) =
          ∑ k ∈ Finset.range d,
            (fTwoRow (2 * d + 1 + 1) (k + 1) : F) * qIntBal q (2 * d + 1 + 1 - 2 * (k + 1) + 1) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun k hk => ?_
        have hlt : k < d := Finset.mem_range.mp hk
        have hexp1 : 2 * d + 1 - 2 * (k + 1) + 2 = 2 * d + 1 - 2 * k := by omega
        have hexp2 : 2 * d + 1 + 1 - 2 * (k + 1) + 1 = 2 * d + 1 - 2 * k := by omega
        have hf : fTwoRow (2 * d + 1 + 1) (k + 1) = fTwoRow (2 * d + 1) (k + 1) + fTwoRow (2 * d + 1) k :=
          f_two_row_succ_succ (2 * d + 1) k (by omega)
        rw [hexp1, hexp2, hf, Nat.cast_add, add_mul]
      rw [h0, htop, ← hmid]
      ring

/-- **All-`K` Two-Row Convention-D Ocneanu–Wenzl Weight Sum Theorem (`twoRow_ocneanuWeight_sum_eq_one`)**:
For **every** `K : ℕ` and every `q` in a commutative ring with `q`, `q - q⁻¹`, `q + q⁻¹` units,
the Specht-dimension-weighted sum of the surviving two-row Ocneanu–Wenzl weights at
`z_D = q^3 / (q^2 + 1)` equals `1`. -/
theorem two_row_ocneanu_weight_sum_eq_one {R : Type*} [CommRing R] (q : R)
    (hq : IsUnit q) (hqdiff : IsUnit (q - Ring.inverse q))
    (hqsum : IsUnit (q + Ring.inverse q)) (K : ℕ) :
    ∑ m ∈ Finset.range (K / 2 + 1), (fTwoRow K m : R) * twoRowOcneanuWeight q K m = 1 := by
  have hb2u : IsUnit ((qIntBal q 2) ^ K) := by
    rw [q_int_bal_two q hqdiff]; exact hqsum.pow K
  have hpull :
      ∑ m ∈ Finset.range (K / 2 + 1), (fTwoRow K m : R) * twoRowOcneanuWeight q K m =
        (∑ m ∈ Finset.range (K / 2 + 1), (fTwoRow K m : R) * qIntBal q (K - 2 * m + 1)) *
          Ring.inverse ((qIntBal q 2) ^ K) := by
    unfold twoRowOcneanuWeight
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [mul_assoc]
  rw [hpull, two_row_q_int_bal_sum_eq_pow_two q hq hqdiff K, Ring.mul_inverse_cancel _ hb2u]

/-- Exact specialization of `twoRowOcneanuWeight` at `K = 4` (`m = 0, 1, 2`) to `w4`, `w31`, and `w22`
of `QOU.MassTheory.H4GPMTModifiedDimensionCumulants` at `z_D = q^3 / (q^2 + 1)`. -/
theorem two_row_ocneanu_weight_agrees_h4 {R : Type*} [CommRing R] (q : R)
    (hq : IsUnit q) (hqdiff : IsUnit (q - Ring.inverse q)) (hq2 : IsUnit (q ^ 2 + 1))
    (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    twoRowOcneanuWeight q 4 0 = w4 q (zD q) ∧
    twoRowOcneanuWeight q 4 1 = w31 q (zD q) ∧
    twoRowOcneanuWeight q 4 2 = w22 q (zD q) := by
  have e := Ring.mul_inverse_cancel _ hq
  have ed := Ring.mul_inverse_cancel _ hqdiff
  have e2 := Ring.mul_inverse_cancel _ hq2
  have e41 := Ring.mul_inverse_cancel _ hq41
  have e421 := Ring.mul_inverse_cancel _ hq421
  have hb1 : qIntBal q 1 = 1 := q_int_bal_one q hqdiff
  have hb2 : qIntBal q 2 = q + Ring.inverse q := q_int_bal_two q hqdiff
  have hb3 : qIntBal q 3 = q ^ 2 + 1 + Ring.inverse q ^ 2 := by
    show (q ^ 3 - Ring.inverse q ^ 3) * Ring.inverse (q - Ring.inverse q) = _
    rw [show q ^ 3 - Ring.inverse q ^ 3 =
        (q - Ring.inverse q) * (q ^ 2 + q * Ring.inverse q + Ring.inverse q ^ 2) by ring,
      mul_comm, ← mul_assoc, Ring.inverse_mul_cancel _ hqdiff, one_mul]
    linear_combination e
  have hb5 : qIntBal q 5 = q ^ 4 + q ^ 2 + 1 + Ring.inverse q ^ 2 + Ring.inverse q ^ 4 := by
    show (q ^ 5 - Ring.inverse q ^ 5) * Ring.inverse (q - Ring.inverse q) = _
    rw [show q ^ 5 - Ring.inverse q ^ 5 = (q - Ring.inverse q) * (q ^ 4 + q ^ 3 * Ring.inverse q +
        q ^ 2 * Ring.inverse q ^ 2 + q * Ring.inverse q ^ 3 + Ring.inverse q ^ 4) by ring,
      mul_comm, ← mul_assoc, Ring.inverse_mul_cancel _ hqdiff, one_mul]
    linear_combination (q ^ 2 + q * Ring.inverse q + 1 + Ring.inverse q ^ 2) * e
  rw [H4GPMTModifiedDimensionCumulants.w4_conventionD q hq2 hq41 hq421,
      H4GPMTModifiedDimensionCumulants.w31_conventionD q hq2 hq41 hq421,
      H4GPMTModifiedDimensionCumulants.w22_conventionD q hq2 hq41 hq421]
  unfold twoRowOcneanuWeight
  norm_num only
  rw [hb5, hb3, hb1, hb2]
  have hs : IsUnit (q + Ring.inverse q) := by
    refine isUnit_of_mul_eq_one _ (q * Ring.inverse (q ^ 2 + 1)) ?_
    linear_combination e2 + Ring.inverse (q ^ 2 + 1) * e
  have hsj : Ring.inverse (q + Ring.inverse q) = q * Ring.inverse (q ^ 2 + 1) := by
    have h := (Ring.inverse_mul_eq_iff_eq_mul (q + Ring.inverse q) 1
      (q * Ring.inverse (q ^ 2 + 1)) hs).2
      (by linear_combination -e2 - Ring.inverse (q ^ 2 + 1) * e)
    rwa [mul_one] at h
  simp only [← Ring.inverse_pow, hsj]
  clear hb1 hb2 hb3 hb5 hs hsj ed e41 e421
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (Ring.inverse (q ^ 2 + 1)^4*(q*Ring.inverse q + 1)*(q^2*Ring.inverse q^2
      + q^2 + 1)) * e
  · linear_combination (q^2*Ring.inverse (q ^ 2 + 1)^4*(q*Ring.inverse q + 1)) * e
  · ring

end AllKTwoRowOcneanuWeights

/-! ## §2 Hasse–Schmidt Taylor Quotient `dModGeneral`, `r = 1` Closed Form, and `K = 3..8` Cumulants -/

section GeneralHasseSchmidtGPMT

/-- Enumerate `0`-indexed `(row, col)` cells of a Young diagram from row `r₀` onward. -/
def diagramCellsAux : ℕ → List ℕ → List (ℕ × ℕ)
  | _, [] => []
  | r, len :: rest => ((List.range len).map fun c => (r, c)) ++ diagramCellsAux (r + 1) rest

/-- All `0`-indexed `(row, col)` cells of a Young diagram `lam : List ℕ`. -/
def diagramCells (lam : List ℕ) : List (ℕ × ℕ) :=
  diagramCellsAux 0 lam

/-- Partition statistic `n(λ) = ∑_{i ≥ 0} i · λ_i`. -/
def nStatAux : ℕ → List ℕ → ℕ
  | _, [] => 0
  | i, len :: rest => i * len + nStatAux (i + 1) rest

def nStat (lam : List ℕ) : ℕ :=
  nStatAux 0 lam

/-- Hook length `arm + leg + 1` of a cell `(r, c)` in a Young diagram `lam`. -/
def hookLength (lam : List ℕ) (r c : ℕ) : ℕ :=
  let rowLen := lam.getD r 0
  let arm := rowLen - c - 1
  let leg := ((lam.drop (r + 1)).filter fun len => c < len).length
  arm + leg + 1

/-- Frame–Robinson–Thrall Specht dimension `n! / ∏_{(r,c)∈λ} h(r, c)`. -/
def spechtDim (lam : List ℕ) : ℕ :=
  let n := lam.sum
  let hProd := ((diagramCells lam).map fun rc => hookLength lam rc.1 rc.2).prod
  n.factorial / hProd

/-- Cells `(r, c) ∈ lam` of content `c - r = -2` (`r = c + 2`: `(2, 0), (3, 1), ...`). -/
def contentNegTwoCells (lam : List ℕ) : List (ℕ × ℕ) :=
  (diagramCells lam).filter fun rc => rc.1 == rc.2 + 2

/-- Vanishing multiplicity `r(λ) = |{(r, c) ∈ λ : r = c + 2}|` at Convention D. -/
def contentNegTwoMult (lam : List ℕ) : ℕ :=
  (contentNegTwoCells lam).length

/-- Constant term `(q^{2(j - i) + 1} - q) z_D + (q^2 - 1)` of cell `(i, j)` at `z = z_D`. -/
noncomputable def cellValAtZD {F : Type*} [CommRing F] (q : F) (i j : ℕ) : F :=
  (q ^ (2 * j + 1) * Ring.inverse q ^ (2 * i) - q) * zD q + (q ^ 2 - 1)

/-- Linear slope `q^{2(j - i) + 1} - q` of cell `(i, j)` with respect to `z - z_D`. -/
noncomputable def cellSlope {F : Type*} [CommRing F] (q : F) (i j : ℕ) : F :=
  q ^ (2 * j + 1) * Ring.inverse q ^ (2 * i) - q

/-- Linear Taylor factor `cellValAtZD q i j + cellSlope q i j · X` of cell `(i, j)` around `z_D`. -/
noncomputable def cellTaylorLinear {F : Type*} [CommRing F] (q : F) (i j : ℕ) : Polynomial F :=
  Polynomial.C (cellValAtZD q i j) + Polynomial.C (cellSlope q i j) * Polynomial.X

/-- Hook denominator `∏_{(i, j) ∈ λ} (q^{2 h(i, j)} - 1)` of the Ocneanu–Wenzl weight `w_λ(q, z)`. -/
def hookDenom {F : Type*} [CommRing F] (q : F) (lam : List ℕ) : F :=
  ((diagramCells lam).map fun rc => q ^ (2 * hookLength lam rc.1 rc.2) - 1).prod

/-- Full Convention-D Taylor polynomial `w_λ(q, z_D + X) ∈ Polynomial F`. -/
noncomputable def ocneanuTaylorPoly {F : Type*} [CommRing F] (q : F) (lam : List ℕ) :
    Polynomial F :=
  Polynomial.C (q ^ (2 * nStat lam) * Ring.inverse (hookDenom q lam)) *
    ((diagramCells lam).map fun rc => cellTaylorLinear q rc.1 rc.2).prod

/-- **General Hasse–Schmidt GPMT Modified Quantum Dimension (`dModGeneral`)**:
`d_D^{(r)}(S^λ) = [X^r] w_λ(q, z_D + X) = (1 / r!) ∂^r w_λ(q, z) / ∂z^r |_{z = z_D}`. -/
noncomputable def dModGeneral {F : Type*} [CommRing F] (r : ℕ) (q : F) (lam : List ℕ) : F :=
  (ocneanuTaylorPoly q lam).coeff r

/-- Every cell `(c + 2, c)` of content `-2` has vanishing constant term at `z_D = q^3 / (q^2 + 1)`
and exact linear slope `-(q^4 - 1) / q^3`. -/
theorem cell_val_and_slope_content_neg_two {F : Type*} [CommRing F] (q : F)
    (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (c : ℕ) :
    cellValAtZD q (c + 2) c = 0 ∧
    cellSlope q (c + 2) c = -(q ^ 4 - 1) * Ring.inverse (q ^ 3) ∧
    cellTaylorLinear q (c + 2) c =
      Polynomial.C (-(q ^ 4 - 1) * Ring.inverse (q ^ 3)) * Polynomial.X := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  have hslope : cellSlope q (c + 2) c = -(q ^ 4 - 1) * Ring.inverse (q ^ 3) := by
    unfold cellSlope
    have hpow : q ^ (2 * c + 1) * Ring.inverse q ^ (2 * (c + 2)) = Ring.inverse q ^ 3 := by
      have hexp : 2 * (c + 2) = (2 * c + 1) + 3 := by omega
      rw [hexp, pow_add (Ring.inverse q) (2 * c + 1) 3, ← mul_assoc, ← mul_pow, e, one_pow,
        one_mul]
    rw [hpow, ← Ring.inverse_pow]
    clear hpow
    · linear_combination (q*(q^2*Ring.inverse q^2 + q*Ring.inverse q + 1)) * e
  have hval : cellValAtZD q (c + 2) c = 0 := by
    unfold cellValAtZD zD
    change cellSlope q (c + 2) c * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) + (q ^ 2 - 1) = 0
    rw [hslope, ← Ring.inverse_pow]
    linear_combination (-(q ^ 2 - 1)) * e2 + (-(q ^ 4 - 1) * Ring.inverse (q ^ 2 + 1) *
      (q ^ 2 * Ring.inverse q ^ 2 + q * Ring.inverse q + 1)) * e
  refine ⟨hval, hslope, ?_⟩
  unfold cellTaylorLinear
  rw [hval, hslope, map_zero, zero_add]

theorem x_pow_dvd_prod_cells {F : Type*} [CommRing F] (q : F) (hq : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) :
    ∀ cells : List (ℕ × ℕ),
      Polynomial.X ^ ((cells.filter fun rc => rc.1 == rc.2 + 2).length) ∣
        (cells.map fun rc => cellTaylorLinear q rc.1 rc.2).prod
  | [] => by simp
  | (r, c) :: rest => by
    have ih := x_pow_dvd_prod_cells q hq hq2 rest
    by_cases hrc : r = c + 2
    · subst hrc
      simp only [List.filter_cons, beq_self_eq_true, ↓reduceIte, List.length_cons, pow_succ',
        List.map_cons, List.prod_cons]
      have hx : Polynomial.X ∣ cellTaylorLinear q (c + 2) c := by
        rw [(cell_val_and_slope_content_neg_two q hq hq2 c).2.2]
        exact dvd_mul_left _ _
      exact mul_dvd_mul hx ih
    · have hbeq : ((r == c + 2) = true) ↔ False := by
        simp [beq_iff_eq, hrc]
      simp only [List.filter_cons, hbeq, ↓reduceIte, List.map_cons, List.prod_cons]
      exact dvd_mul_of_dvd_right ih _

/-- **`X^{r(λ)}` Divisibility of `ocneanuTaylorPoly`**:
Every content-`(-2)` cell contributes a factor of `X = z - z_D`, so `dModGeneral k q lam = 0`
for all `k < contentNegTwoMult lam`. -/
theorem x_pow_dvd_ocneanu_taylor_poly {F : Type*} [CommRing F] (q : F)
    (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (lam : List ℕ) :
    Polynomial.X ^ contentNegTwoMult lam ∣ ocneanuTaylorPoly q lam ∧
    ∀ k : ℕ, k < contentNegTwoMult lam → dModGeneral k q lam = 0 := by
  have hdvd : Polynomial.X ^ contentNegTwoMult lam ∣ ocneanuTaylorPoly q lam := by
    unfold ocneanuTaylorPoly contentNegTwoMult contentNegTwoCells
    exact dvd_mul_of_dvd_right (x_pow_dvd_prod_cells q hq hq2 (diagramCells lam)) _
  refine ⟨hdvd, fun k hk => ?_⟩
  rcases hdvd with ⟨P, hP⟩
  unfold dModGeneral
  rw [hP, Polynomial.coeff_X_pow_mul']
  simp [Nat.not_le.mpr hk]

/-- Helper extracting the constant coefficient `[X^0]` of a list of linear polynomials. -/
theorem prod_linear_coeff_zero {F : Type*} [CommRing F] :
    ∀ (L : List (F × F)),
      (L.map (fun ab : F × F => Polynomial.C ab.1 + Polynomial.C ab.2 * Polynomial.X)).prod.coeff 0 =
        (L.map Prod.fst).prod
  | [] => by simp
  | (a, b) :: rest => by
    simp only [List.map_cons, List.prod_cons, Polynomial.coeff_zero_eq_eval_zero,
      Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_C, Polynomial.eval_X,
      mul_zero, add_zero]
    congr 1
    rw [← Polynomial.coeff_zero_eq_eval_zero]
    exact prod_linear_coeff_zero rest

/-- **First-Order Closed Form (`d_mod_general_one_closed_form` / `dModGeneral_one_closed_form`)**:
Whenever `lam` has `(2, 0)` as a content-`(-2)` cell and the remaining cells `restCells` are
listed explicitly (`diagramCells lam` is a permutation of `(2, 0) :: restCells`), the first-order
GPMT modified quantum dimension factors in closed form as:
`dModGeneral 1 q lam = -(q ^ (2 * nStat lam) * (q ^ 4 - 1)) / (q ^ 3 * hookDenom q lam) * ∏_{(i,j) ∈ restCells} cellValAtZD q i j`,
the quotient read as multiplication by `Ring.inverse`. -/
theorem d_mod_general_one_closed_form {F : Type*} [CommRing F] (q : F)
    (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (lam : List ℕ) (restCells : List (ℕ × ℕ))
    (hperm : (diagramCells lam).Perm ((2, 0) :: restCells)) :
    dModGeneral 1 q lam =
      -(q ^ (2 * nStat lam) * (q ^ 4 - 1)) * Ring.inverse (q ^ 3 * hookDenom q lam) *
        (restCells.map fun rc => cellValAtZD q rc.1 rc.2).prod := by
  unfold dModGeneral ocneanuTaylorPoly
  rw [(hperm.map (fun rc : ℕ × ℕ => cellTaylorLinear q rc.1 rc.2)).prod_eq]
  simp only [List.map_cons, List.prod_cons]
  rw [(cell_val_and_slope_content_neg_two q hq hq2 0).2.2]
  have hmul :
      Polynomial.C (q ^ (2 * nStat lam) * Ring.inverse (hookDenom q lam)) *
          (Polynomial.C (-(q ^ 4 - 1) * Ring.inverse (q ^ 3)) * Polynomial.X *
            (restCells.map fun rc => cellTaylorLinear q rc.1 rc.2).prod) =
        Polynomial.X *
          (Polynomial.C ((q ^ (2 * nStat lam) * Ring.inverse (hookDenom q lam)) *
              (-(q ^ 4 - 1) * Ring.inverse (q ^ 3))) *
            (restCells.map fun rc => cellTaylorLinear q rc.1 rc.2).prod) := by
    simp only [Polynomial.C_mul]
    ring
  rw [hmul, Polynomial.coeff_X_mul, Polynomial.coeff_C_mul]
  have h0 :
      (restCells.map fun rc => cellTaylorLinear q rc.1 rc.2).prod.coeff 0 =
        (restCells.map fun rc => cellValAtZD q rc.1 rc.2).prod := by
    have hmap :
        (restCells.map fun rc => cellTaylorLinear q rc.1 rc.2) =
          ((restCells.map fun rc => (cellValAtZD q rc.1 rc.2, cellSlope q rc.1 rc.2)).map
            (fun ab : F × F => Polynomial.C ab.1 + Polynomial.C ab.2 * Polynomial.X)) := by
      rw [List.map_map]; rfl
    rw [hmap, prod_linear_coeff_zero, List.map_map]
    rfl
  rw [h0, Ring.mul_inverse_rev]
  ring

/-- Exact agreement of `dModGeneral 1 q` with `dMod111`, `dMod211`, and `dMod1111` on `H_3(q)` and `H_4(q)`. -/
theorem d_mod_general_agrees_h3_h4 {F : Type*} [CommRing F] (q : F)
    (hq : IsUnit q) (hqm1 : IsUnit (q ^ 2 - 1)) (hq2 : IsUnit (q ^ 2 + 1))
    (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    dModGeneral 1 q [1, 1, 1] = dMod111 q ∧
    dModGeneral 1 q [2, 1, 1] = dMod211 q ∧
    dModGeneral 1 q [1, 1, 1, 1] = dMod1111 q := by
  have e := Ring.mul_inverse_cancel _ hq
  have em := Ring.mul_inverse_cancel _ hqm1
  have e2 := Ring.mul_inverse_cancel _ hq2
  have e41 := Ring.mul_inverse_cancel _ hq41
  have e421 := Ring.mul_inverse_cancel _ hq421
  have hp111 : (diagramCells [1, 1, 1]).Perm ((2, 0) :: [(0, 0), (1, 0)]) := by decide
  have hp211 : (diagramCells [2, 1, 1]).Perm ((2, 0) :: [(0, 0), (0, 1), (1, 0)]) := by decide
  have hp1111 : (diagramCells [1, 1, 1, 1]).Perm ((2, 0) :: [(0, 0), (1, 0), (3, 0)]) := by decide
  have cv00 : cellValAtZD q 0 0 = (q ^ 4 - 1) * Ring.inverse (q ^ 2 + 1) := by
    unfold cellValAtZD zD
    norm_num only
    linear_combination (-(q - 1)*(q + 1)) * e2
  have cv10 : cellValAtZD q 1 0 = (q ^ 2 - 1) * Ring.inverse (q ^ 2 + 1) := by
    unfold cellValAtZD zD
    norm_num only
    linear_combination ((q*Ring.inverse q + 1)*(q^4*Ring.inverse (q ^ 2 + 1)
        + q^2*Ring.inverse (q ^ 2 + 1) - q^2 - Ring.inverse (q ^ 2 + 1) + 1)) * e
        + (-q^2*Ring.inverse q^2*(q - 1)*(q + 1)) * e2
  have cv01 : cellValAtZD q 0 1 = (q ^ 6 - 1) * Ring.inverse (q ^ 2 + 1) := by
    unfold cellValAtZD zD
    norm_num only
    linear_combination (-(q - 1)*(q + 1)) * e2
  have cv30 : cellValAtZD q 3 0 =
      -(q ^ 2 - 1) * (Ring.inverse q ^ 2 * Ring.inverse (q ^ 2 + 1)) := by
    unfold cellValAtZD zD
    norm_num only
    linear_combination ((q*Ring.inverse q + 1)*(q^8*Ring.inverse q^4*Ring.inverse (q ^ 2
        + 1) - q^6*Ring.inverse q^4 + q^6*Ring.inverse q^2*Ring.inverse (q ^ 2
        + 1) - q^4*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)
        + q^4*Ring.inverse q^4 - q^4*Ring.inverse q^2 + q^4*Ring.inverse (q ^ 2 + 1)
        + q^2*Ring.inverse q^4*Ring.inverse (q ^ 2
        + 1) - q^2*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) + q^2*Ring.inverse q^2 - q^2
        + Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) + 1)) * e + (-q^6*Ring.inverse q^6*(q - 1)*(q
        + 1)) * e2
  have hd111_den : hookDenom q [1, 1, 1] = (q ^ 2 - 1) ^ 3 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) := by
    unfold hookDenom
    have hc : diagramCells [1, 1, 1] = [(0, 0), (1, 0), (2, 0)] := rfl
    have hh0 : hookLength [1, 1, 1] 0 0 = 3 := rfl
    have hh1 : hookLength [1, 1, 1] 1 0 = 2 := rfl
    have hh2 : hookLength [1, 1, 1] 2 0 = 1 := rfl
    rw [hc]
    simp only [List.map, List.prod_cons, List.prod_nil, hh0, hh1, hh2]
    ring
  have hd211_den : hookDenom q [2, 1, 1] =
      (q ^ 2 - 1) ^ 4 * (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) := by
    unfold hookDenom
    have hc : diagramCells [2, 1, 1] = [(0, 0), (0, 1), (1, 0), (2, 0)] := rfl
    have hh0 : hookLength [2, 1, 1] 0 0 = 4 := rfl
    have hh01 : hookLength [2, 1, 1] 0 1 = 1 := rfl
    have hh1 : hookLength [2, 1, 1] 1 0 = 2 := rfl
    have hh2 : hookLength [2, 1, 1] 2 0 = 1 := rfl
    rw [hc]
    simp only [List.map, List.prod_cons, List.prod_nil, hh0, hh01, hh1, hh2]
    ring
  have hd1111_den : hookDenom q [1, 1, 1, 1] =
      (q ^ 2 - 1) ^ 4 * (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) := by
    unfold hookDenom
    have hc : diagramCells [1, 1, 1, 1] = [(0, 0), (1, 0), (2, 0), (3, 0)] := rfl
    have hh0 : hookLength [1, 1, 1, 1] 0 0 = 4 := rfl
    have hh1 : hookLength [1, 1, 1, 1] 1 0 = 3 := rfl
    have hh2 : hookLength [1, 1, 1, 1] 2 0 = 2 := rfl
    have hh3 : hookLength [1, 1, 1, 1] 3 0 = 1 := rfl
    rw [hc]
    simp only [List.map, List.prod_cons, List.prod_nil, hh0, hh1, hh2, hh3]
    ring
  refine ⟨?_, ?_, ?_⟩
  · rw [d_mod_general_one_closed_form q hq hq2 [1, 1, 1] [(0, 0), (1, 0)] hp111, hd111_den]
    have hn : nStat [1, 1, 1] = 3 := rfl
    rw [hn]
    simp only [List.map, List.prod_cons, List.prod_nil, cv00, cv10, mul_one, dMod111,
      Ring.mul_inverse_rev, ← Ring.inverse_pow]
    · linear_combination (-q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*(q^2*Ring.inverse q^2 + q*Ring.inverse q + 1)) * e
        + (-q^6*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*(q^4*Ring.inverse (q ^ 2 - 1)^2 - 2*q^2*Ring.inverse (q ^ 2 - 1)^2
        + q^2*Ring.inverse (q ^ 2 - 1) + Ring.inverse (q ^ 2 - 1)^2 - Ring.inverse (q ^ 2 - 1)
        + 1)) * em + (-q^6*Ring.inverse q^3*Ring.inverse (q ^ 2 - 1)^3*Ring.inverse (q ^ 2
        + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*(q - 1)^3*(q + 1)^3*(q^2*Ring.inverse (q ^ 2 + 1)
        + Ring.inverse (q ^ 2 + 1) + 1)) * e2
  · rw [d_mod_general_one_closed_form q hq hq2 [2, 1, 1] [(0, 0), (0, 1), (1, 0)] hp211, hd211_den]
    have hn : nStat [2, 1, 1] = 3 := rfl
    rw [hn]
    simp only [List.map, List.prod_cons, List.prod_nil, cv00, cv01, cv10, mul_one, dMod211,
      Ring.mul_inverse_rev, ← Ring.inverse_pow]
    · linear_combination (-q^3*Ring.inverse (q ^ 2 + 1)^3*Ring.inverse (q ^ 4 + 1)*(q^2 - q
        + 1)*(q^2 + q + 1)*(q^2*Ring.inverse q^2 + q*Ring.inverse q + 1)) * e
        + (-q^6*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^3*Ring.inverse (q ^ 4 + 1)*(q^2 - q
        + 1)*(q^2 + q + 1)*(q^2*Ring.inverse (q ^ 2 - 1) - Ring.inverse (q ^ 2 - 1)
        + 1)*(q^4*Ring.inverse (q ^ 2 - 1)^2 - 2*q^2*Ring.inverse (q ^ 2 - 1)^2
        + Ring.inverse (q ^ 2 - 1)^2 + 1)) * em
        + (-q^6*Ring.inverse q^3*Ring.inverse (q ^ 2 - 1)^4*Ring.inverse (q ^ 2
        + 1)^3*Ring.inverse (q ^ 4 + 1)*(q - 1)^4*(q + 1)^4*(q^2 - q + 1)*(q^2 + q
        + 1)*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1) + 1)) * e2
  · rw [d_mod_general_one_closed_form q hq hq2 [1, 1, 1, 1] [(0, 0), (1, 0), (3, 0)] hp1111,
        hd1111_den]
    have hn : nStat [1, 1, 1, 1] = 6 := rfl
    rw [hn]
    simp only [List.map, List.prod_cons, List.prod_nil, cv00, cv10, cv30, mul_one, dMod1111,
      Ring.mul_inverse_rev, ← Ring.inverse_pow]
    · linear_combination (q^7*Ring.inverse (q ^ 2 + 1)^3*Ring.inverse (q ^ 4
        + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*(q^4*Ring.inverse q^4 + q^3*Ring.inverse q^3
        + q^2*Ring.inverse q^2 + q*Ring.inverse q + 1)) * e
        + (q^12*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^3*Ring.inverse (q ^ 4
        + 1)*Ring.inverse (q ^ 4 + q ^ 2
        + 1)*(q^2*Ring.inverse (q ^ 2 - 1) - Ring.inverse (q ^ 2 - 1)
        + 1)*(q^4*Ring.inverse (q ^ 2 - 1)^2 - 2*q^2*Ring.inverse (q ^ 2 - 1)^2
        + Ring.inverse (q ^ 2 - 1)^2 + 1)) * em
        + (q^12*Ring.inverse q^5*Ring.inverse (q ^ 2 - 1)^4*Ring.inverse (q ^ 2
        + 1)^3*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*(q - 1)^4*(q
        + 1)^4*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1) + 1)) * e2

/-- Exhaustive partitions of `K` for `K = 0..8` (`≥ 3`-row killed GPMT strata live in `K ≥ 3`). -/
def partitionsAux : ℕ → ℕ → ℕ → List (List ℕ)
  | 0, n, _ => if n == 0 then [[]] else []
  | fuel + 1, n, maxPart =>
    if n == 0 then [[]]
    else
      let hi := min n maxPart
      ((List.range hi).reverse).flatMap fun idx =>
        let p := idx + 1
        (partitionsAux fuel (n - p) p).map fun rest => p :: rest

def partitionsOfK (K : ℕ) : List (List ℕ) :=
  partitionsAux K K K

/-- General-`K` GPMT `≥ 3`-row single-algebra trace stratum:
`sGPMT K q = ∑_{λ ⊢ K, r(λ) ≥ 1} (-1)^{n(λ)} f^λ d_D^{(r(λ))}(S^λ)`. -/
noncomputable def sGPMT {F : Type*} [CommRing F] (K : ℕ) (q : F) : F :=
  (((partitionsOfK K).filter fun lam => decide (1 ≤ contentNegTwoMult lam)).map fun lam =>
    ((-1 : F) ^ nStat lam) * (spechtDim lam : F) *
      dModGeneral (contentNegTwoMult lam) q lam).sum

/-- General-`K` 1-body-subtracted binomial Mayer cumulant sequence (`K = 3..8` and general `K`):
`muGPMT K q = ∑_{j = 0}^K (-1)^{K - j} C(K, j) sGPMT j q` (note `sGPMT 0 = sGPMT 1 = sGPMT 2 = 0`). -/
noncomputable def muGPMT {F : Type*} [CommRing F] (K : ℕ) (q : F) : F :=
  ∑ j ∈ Finset.range (K + 1), ((-1 : F) ^ (K - j)) * (K.choose j : F) * sGPMT j q

/-- Partition counts across `K = 3..8` (`3, 5, 7, 11, 15, 22`) and `sGPMT 0 = sGPMT 1 = sGPMT 2 = 0`. -/
theorem partitions_k3_to_k8_counts_and_low_vanishing {F : Type*} [CommRing F] (q : F) :
    (partitionsOfK 3).length = 3 ∧
    (partitionsOfK 4).length = 5 ∧
    (partitionsOfK 5).length = 7 ∧
    (partitionsOfK 6).length = 11 ∧
    (partitionsOfK 7).length = 15 ∧
    (partitionsOfK 8).length = 22 ∧
    sGPMT 0 q = 0 ∧
    sGPMT 1 q = 0 ∧
    sGPMT 2 q = 0 ∧
    muGPMT 2 q = 0 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_, ?_, ?_, ?_⟩
  · unfold sGPMT
    have h0 : ((partitionsOfK 0).filter fun lam => decide (1 ≤ contentNegTwoMult lam)) = [] := by decide
    rw [h0]; rfl
  · unfold sGPMT
    have h1 : ((partitionsOfK 1).filter fun lam => decide (1 ≤ contentNegTwoMult lam)) = [] := by decide
    rw [h1]; rfl
  · unfold sGPMT
    have h2 : ((partitionsOfK 2).filter fun lam => decide (1 ≤ contentNegTwoMult lam)) = [] := by decide
    rw [h2]; rfl
  · unfold muGPMT
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one]
    have hs0 : sGPMT 0 q = 0 := by
      unfold sGPMT
      have h : ((partitionsOfK 0).filter fun lam => decide (1 ≤ contentNegTwoMult lam)) = [] := by decide
      rw [h]; rfl
    have hs1 : sGPMT 1 q = 0 := by
      unfold sGPMT
      have h : ((partitionsOfK 1).filter fun lam => decide (1 ≤ contentNegTwoMult lam)) = [] := by decide
      rw [h]; rfl
    have hs2 : sGPMT 2 q = 0 := by
      unfold sGPMT
      have h : ((partitionsOfK 2).filter fun lam => decide (1 ≤ contentNegTwoMult lam)) = [] := by decide
      rw [h]; rfl
    rw [hs0, hs1, hs2]
    ring

/-- Exact consistency of `sGPMT` and `muGPMT` at `K = 3, 4` with `sRow3GPMT_H4`, `mu3GPMT_H4`,
and `mu4GPMT_H4` of `QOU.MassTheory.H4GPMTModifiedDimensionCumulants`. -/
theorem s_gpmt_and_mu_gpmt_agree_h3_h4 {F : Type*} [CommRing F] (q : F)
    (hq : IsUnit q) (hqm1 : IsUnit (q ^ 2 - 1)) (hq2 : IsUnit (q ^ 2 + 1))
    (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    sGPMT 3 q = sRow3GPMT_H4 q 3 ∧
    sGPMT 4 q = sRow3GPMT_H4 q 4 ∧
    muGPMT 3 q = mu3GPMT_H4 q ∧
    muGPMT 4 q = mu4GPMT_H4 q := by
  obtain ⟨hd111, hd211, hd1111⟩ := d_mod_general_agrees_h3_h4 q hq hqm1 hq2 hq41 hq421
  obtain ⟨_, _, _, _, _, _, hs0, hs1, hs2, _⟩ := partitions_k3_to_k8_counts_and_low_vanishing q
  have hf3 : ((partitionsOfK 3).filter fun lam => decide (1 ≤ contentNegTwoMult lam)) =
      [[1, 1, 1]] := by decide
  have hf4 : ((partitionsOfK 4).filter fun lam => decide (1 ≤ contentNegTwoMult lam)) =
      [[2, 1, 1], [1, 1, 1, 1]] := by decide
  have hs3 : sGPMT 3 q = sRow3GPMT_H4 q 3 := by
    unfold sGPMT sRow3GPMT_H4
    rw [hf3]
    have hn : nStat [1, 1, 1] = 3 := by decide
    have hsp : spechtDim [1, 1, 1] = 1 := by decide
    have hm : contentNegTwoMult [1, 1, 1] = 1 := by decide
    simp only [List.map, List.sum_cons, List.sum_nil, hn, hsp, hm, hd111]
    ring
  have hs4 : sGPMT 4 q = sRow3GPMT_H4 q 4 := by
    unfold sGPMT sRow3GPMT_H4
    rw [hf4]
    have hn1 : nStat [2, 1, 1] = 3 := by decide
    have hsp1 : spechtDim [2, 1, 1] = 3 := by decide
    have hm1 : contentNegTwoMult [2, 1, 1] = 1 := by decide
    have hn2 : nStat [1, 1, 1, 1] = 6 := by decide
    have hsp2 : spechtDim [1, 1, 1, 1] = 1 := by decide
    have hm2 : contentNegTwoMult [1, 1, 1, 1] = 1 := by decide
    simp only [List.map, List.sum_cons, List.sum_nil, hn1, hsp1, hm1, hn2, hsp2, hm2, hd211, hd1111]
    norm_num
  refine ⟨hs3, hs4, ?_, ?_⟩
  · unfold muGPMT mu3GPMT_H4 H4GPMTModifiedDimensionCumulants.mu2GPMT_H4
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, hs0, hs1, hs2, hs3]
    unfold sRow3GPMT_H4
    norm_num
  · unfold muGPMT mu4GPMT_H4 mu3GPMT_H4 H4GPMTModifiedDimensionCumulants.mu2GPMT_H4
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, hs0, hs1, hs2, hs3, hs4]
    unfold sRow3GPMT_H4
    norm_num
    ring

end GeneralHasseSchmidtGPMT

/-! ## §3 Formal `PowerSeries.exp` Mayer–Ursell Generating Function Over `[CommRing R] [Algebra ℚ R]` -/

section PowerSeriesMayerGeneratingFunction

/-- Exponential generating series `A(X) = ∑_{K ≥ 0} a_K X^K / K!` in `PowerSeries R`. -/
noncomputable def aGPMTEgf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun K => algebraMap ℚ R (1 / (K.factorial : ℚ)) * a K

/-- Binomial-sum exponential generating series `S(X) = ∑_{K ≥ 0} (∑_{j ≤ K} C(K, j) a_j) X^K / K!`. -/
noncomputable def sGPMTEgf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun K =>
    algebraMap ℚ R (1 / (K.factorial : ℚ)) *
      ∑ j ∈ Finset.range (K + 1), (K.choose j : R) * a j

/-- **Formal `PowerSeries.exp` Binomial Generating-Function Theorem (`s_gpmt_egf_eq_exp_mul_a_gpmt`)**:
Over any `[CommRing R] [Algebra ℚ R]`, `sGPMTEgf a = PowerSeries.exp R * aGPMTEgf a`. -/
theorem s_gpmt_egf_eq_exp_mul_a_gpmt {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) :
    sGPMTEgf a = PowerSeries.exp R * aGPMTEgf a := by
  rw [mul_comm]
  ext K
  rw [PowerSeries.coeff_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun j i => PowerSeries.coeff j (aGPMTEgf a) * PowerSeries.coeff i (PowerSeries.exp R)) K]
  unfold sGPMTEgf aGPMTEgf
  simp only [PowerSeries.coeff_mk, PowerSeries.coeff_exp, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j hj => ?_
  have hle : j ≤ K := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
  have hrat :
      (1 / (K.factorial : ℚ)) * (K.choose j : ℚ) =
        (1 / (j.factorial : ℚ)) * (1 / ((K - j).factorial : ℚ)) := by
    have hfac_ne : (K.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero K)
    have h1_ne : ((K - j).factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have h2_ne : (j.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero j)
    have hch : (K.choose j : ℚ) * (j.factorial : ℚ) * ((K - j).factorial : ℚ) = (K.factorial : ℚ) := by
      exact_mod_cast Nat.choose_mul_factorial_mul_factorial hle
    have hC : (K.choose j : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.choose_pos hle).ne'
    simp only [one_div]
    rw [← hch, mul_inv, mul_inv, mul_comm, ← mul_assoc, ← mul_assoc, mul_inv_cancel₀ hC, one_mul]
  have halg :
      algebraMap ℚ R (1 / (K.factorial : ℚ)) * (K.choose j : R) =
        algebraMap ℚ R (1 / (j.factorial : ℚ)) * algebraMap ℚ R (1 / ((K - j).factorial : ℚ)) := by
    have hcast : (K.choose j : R) = algebraMap ℚ R (K.choose j : ℚ) :=
      (map_natCast (algebraMap ℚ R) (K.choose j)).symm
    rw [hcast, ← map_mul, hrat, map_mul]
  calc
    algebraMap ℚ R (1 / (K.factorial : ℚ)) * ((K.choose j : R) * a j)
        = (algebraMap ℚ R (1 / (K.factorial : ℚ)) * (K.choose j : R)) * a j := by ring
    _ = (algebraMap ℚ R (1 / (j.factorial : ℚ)) * a j) *
          algebraMap ℚ R (1 / ((K - j).factorial : ℚ)) := by
        rw [halg]; ring

/-- `K! · (1/K!) = 1` after the `ℚ`-algebra map. -/
theorem factorial_mul_algebraMap_inv_factorial {R : Type*} [CommRing R] [Algebra ℚ R] (K : ℕ) :
    (K.factorial : R) * algebraMap ℚ R (1 / (K.factorial : ℚ)) = 1 := by
  have hne : (K.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr K.factorial_ne_zero
  rw [← map_natCast (algebraMap ℚ R), ← map_mul, mul_one_div_cancel hne, map_one]

/-- Denominator-free form of `aGPMTEgf`: `K! · [X^K] A = a_K`, i.e. in the
divided-power basis `X^{[K]}` the coefficients are the `a_K` themselves
(bean qou-dk7p). -/
theorem factorial_mul_coeff_aGPMTEgf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) (K : ℕ) :
    (K.factorial : R) * PowerSeries.coeff K (aGPMTEgf a) = a K := by
  rw [aGPMTEgf, PowerSeries.coeff_mk, ← mul_assoc, factorial_mul_algebraMap_inv_factorial, one_mul]

/-- Denominator-free form of `sGPMTEgf`: `K! · [X^K] S = Σ_{j ≤ K} C(K,j) a_j`,
the binomial (Hurwitz) product of `expDP` with `a` (bean qou-dk7p). -/
theorem factorial_mul_coeff_sGPMTEgf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) (K : ℕ) :
    (K.factorial : R) * PowerSeries.coeff K (sGPMTEgf a) =
      ∑ j ∈ Finset.range (K + 1), (K.choose j : R) * a j := by
  rw [sGPMTEgf, PowerSeries.coeff_mk, ← mul_assoc, factorial_mul_algebraMap_inv_factorial, one_mul]

/-- Connected 2-body-screened Mayer–Ursell exponential generating series (`μ_0 = μ_1 = μ_2 = 0`):
`M_GPMT(X) = ∑_{K ≥ 3} μ_K X^K / K! ∈ PowerSeries R`. -/
noncomputable def mGPMT {R : Type*} [CommRing R] [Algebra ℚ R] (μ : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun K =>
    if K < 3 then 0 else algebraMap ℚ R (1 / (K.factorial : ℚ)) * μ K

/-- Denominator-free form of `mGPMT`: `K! · [X^K] M = μ_K` for `K ≥ 3`, and `0`
below (bean qou-dk7p). -/
theorem factorial_mul_coeff_mGPMT {R : Type*} [CommRing R] [Algebra ℚ R] (μ : ℕ → R) (K : ℕ) :
    (K.factorial : R) * PowerSeries.coeff K (mGPMT μ) = if K < 3 then 0 else μ K := by
  rw [mGPMT, PowerSeries.coeff_mk]
  split_ifs
  · exact mul_zero _
  · rw [← mul_assoc, factorial_mul_algebraMap_inv_factorial, one_mul]

/-- Formal composition `(PowerSeries.exp R)(M)` for any power series `M` with `coeff 0 M = 0`,
evaluated directly from the coefficients of `PowerSeries.exp R`. -/
noncomputable def expZeroConst {R : Type*} [CommRing R] [Algebra ℚ R] (M : PowerSeries R) :
    PowerSeries R :=
  PowerSeries.mk fun K =>
    ∑ k ∈ Finset.range (K + 1),
      PowerSeries.coeff k (PowerSeries.exp R) * PowerSeries.coeff K (M ^ k)

/-- Partition-function generating series `Z_GPMT(X) = exp(M_GPMT(X)) ∈ PowerSeries R`. -/
noncomputable def zGPMT {R : Type*} [CommRing R] [Algebra ℚ R] (μ : ℕ → R) : PowerSeries R :=
  expZeroConst (mGPMT μ)

/-- Vanishing below degree `k`: if `coeff 0 M = 0`, then `coeff K (M ^ k) = 0` whenever `K < k`. -/
theorem coeff_pow_eq_zero_of_lt {R : Type*} [CommRing R] (M : PowerSeries R)
    (h0 : PowerSeries.coeff 0 M = 0) :
    ∀ (k K : ℕ), K < k → PowerSeries.coeff K (M ^ k) = 0
  | 0, _, hlt => absurd hlt (Nat.not_lt_zero _)
  | k + 1, K, hlt => by
    rw [pow_succ', PowerSeries.coeff_mul]
    refine Finset.sum_eq_zero fun p hp => ?_
    have hsum : p.1 + p.2 = K := Finset.mem_antidiagonal.mp hp
    by_cases hp1 : p.1 = 0
    · rw [hp1, h0, zero_mul]
    · have hp2 : p.2 < k := by omega
      rw [coeff_pow_eq_zero_of_lt M h0 k p.2 hp2, mul_zero]

/-- **3-Body Valuation Lower Bound**: because `mGPMT μ` has `coeff 0 = coeff 1 = coeff 2 = 0`
(Convention-D 2-body deuteron screening), `(mGPMT μ) ^ k` vanishes identically below degree `3 * k`! -/
theorem coeff_m_gpmt_pow_eq_zero_of_lt_three_mul {R : Type*} [CommRing R] [Algebra ℚ R]
    (μ : ℕ → R) :
    ∀ (k K : ℕ), K < 3 * k → PowerSeries.coeff K (mGPMT μ ^ k) = 0
  | 0, _, hlt => absurd hlt (Nat.not_lt_zero _)
  | k + 1, K, hlt => by
    rw [pow_succ', PowerSeries.coeff_mul]
    refine Finset.sum_eq_zero fun p hp => ?_
    have hsum : p.1 + p.2 = K := Finset.mem_antidiagonal.mp hp
    by_cases hp1 : p.1 < 3
    · have hc : PowerSeries.coeff p.1 (mGPMT μ) = 0 := by
        simp [mGPMT, hp1]
      rw [hc, zero_mul]
    · have hp2 : p.2 < 3 * k := by omega
      rw [coeff_m_gpmt_pow_eq_zero_of_lt_three_mul μ k p.2 hp2, mul_zero]

/-- **Formal `PowerSeries.exp` Stabilization & Explicit `K = 0..8` Mayer–Ursell Identity (`z_gpmt_eq_exp_m_gpmt`)**:
1. For every `K ≤ N`, truncating `PowerSeries.exp R` at order `N` gives the exact `K`-th coefficient
   of `zGPMT μ = expZeroConst (mGPMT μ)`.
2. Through `K = 8`, 2-body screening forces `(mGPMT μ) ^ k` to vanish for all `k ≥ 3`, yielding the
   exact Bell–Mayer–Ursell cluster formulas:
   `Z_0 = 1`, `Z_1 = 0`, `Z_2 = 0`, `Z_3 = μ_3`, `Z_4 = μ_4`, `Z_5 = μ_5`,
   `Z_6 = μ_6 + 10 μ_3^2`, `Z_7 = μ_7 + 35 μ_3 μ_4`, `Z_8 = μ_8 + 56 μ_3 μ_5 + 35 μ_4^2`. -/
theorem z_gpmt_eq_exp_m_gpmt {R : Type*} [CommRing R] [Algebra ℚ R] (μ : ℕ → R) :
    (∀ K N : ℕ, K ≤ N →
      PowerSeries.coeff K (zGPMT μ) =
        ∑ k ∈ Finset.range (N + 1),
          PowerSeries.coeff k (PowerSeries.exp R) * PowerSeries.coeff K (mGPMT μ ^ k)) ∧
    PowerSeries.coeff 0 (zGPMT μ) = 1 ∧
    PowerSeries.coeff 1 (zGPMT μ) = 0 ∧
    PowerSeries.coeff 2 (zGPMT μ) = 0 ∧
    PowerSeries.coeff 3 (zGPMT μ) = algebraMap ℚ R (1 / 6) * μ 3 ∧
    PowerSeries.coeff 4 (zGPMT μ) = algebraMap ℚ R (1 / 24) * μ 4 ∧
    PowerSeries.coeff 5 (zGPMT μ) = algebraMap ℚ R (1 / 120) * μ 5 ∧
    PowerSeries.coeff 6 (zGPMT μ) = algebraMap ℚ R (1 / 720) * (μ 6 + 10 * μ 3 ^ 2) ∧
    PowerSeries.coeff 7 (zGPMT μ) = algebraMap ℚ R (1 / 5040) * (μ 7 + 35 * μ 3 * μ 4) ∧
    PowerSeries.coeff 8 (zGPMT μ) =
      algebraMap ℚ R (1 / 40320) * (μ 8 + 56 * μ 3 * μ 5 + 35 * μ 4 ^ 2) := by
  have h0 : PowerSeries.coeff 0 (mGPMT μ) = 0 := by simp [mGPMT]
  have hstab : ∀ K N : ℕ, K ≤ N →
      PowerSeries.coeff K (zGPMT μ) =
        ∑ k ∈ Finset.range (N + 1),
          PowerSeries.coeff k (PowerSeries.exp R) * PowerSeries.coeff K (mGPMT μ ^ k) := by
    intro K N hKN
    unfold zGPMT expZeroConst
    rw [PowerSeries.coeff_mk]
    refine Finset.sum_subset (Finset.range_mono (Nat.succ_le_succ hKN)) fun k hk hnot => ?_
    have hlt : K < k := by
      simp only [Finset.mem_range, not_lt] at hnot
      omega
    rw [coeff_pow_eq_zero_of_lt (mGPMT μ) h0 k K hlt, mul_zero]
  have hle8 : ∀ K : ℕ, 1 ≤ K → K ≤ 8 →
      PowerSeries.coeff K (zGPMT μ) =
        PowerSeries.coeff K (mGPMT μ) +
          algebraMap ℚ R (1 / 2) * PowerSeries.coeff K (mGPMT μ ^ 2) := by
    intro K hK1 hK8
    unfold zGPMT expZeroConst
    rw [PowerSeries.coeff_mk]
    by_cases hK2 : 2 ≤ K
    · have hsub2 : Finset.range 3 ⊆ Finset.range (K + 1) := Finset.range_mono (by omega)
      rw [← Finset.sum_subset hsub2]
      · simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, pow_one,
          PowerSeries.coeff_exp, Nat.factorial]
        have hc1 : PowerSeries.coeff K (1 : PowerSeries R) = 0 := by
          rw [PowerSeries.coeff_one, if_neg (by omega)]
        rw [hc1, mul_zero, zero_add]
        norm_num
      · intro k hk hnot
        have hk3 : 3 ≤ k := by
          simp only [Finset.mem_range, not_lt] at hnot
          exact hnot
        rw [coeff_m_gpmt_pow_eq_zero_of_lt_three_mul μ k K (by omega), mul_zero]
    · have hKeq : K = 1 := by omega
      subst hKeq
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, pow_one,
        PowerSeries.coeff_exp]
      have hc1 : PowerSeries.coeff 1 (1 : PowerSeries R) = 0 := by
        rw [PowerSeries.coeff_one, if_neg one_ne_zero]
      have hsq : PowerSeries.coeff 1 (mGPMT μ ^ 2) = 0 :=
        coeff_m_gpmt_pow_eq_zero_of_lt_three_mul μ 2 1 (by omega)
      rw [hc1, hsq, mul_zero]
      simp [mGPMT]
  refine ⟨hstab, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold zGPMT expZeroConst
    simp [PowerSeries.coeff_exp]
  · rw [hle8 1 (by decide) (by decide), coeff_m_gpmt_pow_eq_zero_of_lt_three_mul μ 2 1 (by decide)]
    simp [mGPMT]
  · rw [hle8 2 (by decide) (by decide), coeff_m_gpmt_pow_eq_zero_of_lt_three_mul μ 2 2 (by decide)]
    simp [mGPMT]
  · rw [hle8 3 (by decide) (by decide), coeff_m_gpmt_pow_eq_zero_of_lt_three_mul μ 2 3 (by decide)]
    simp [mGPMT, Nat.factorial]
  · rw [hle8 4 (by decide) (by decide), coeff_m_gpmt_pow_eq_zero_of_lt_three_mul μ 2 4 (by decide)]
    simp [mGPMT, Nat.factorial]
  · rw [hle8 5 (by decide) (by decide), coeff_m_gpmt_pow_eq_zero_of_lt_three_mul μ 2 5 (by decide)]
    simp [mGPMT, Nat.factorial]
  · rw [hle8 6 (by decide) (by decide), sq, PowerSeries.coeff_mul,
        Finset.Nat.sum_antidiagonal_eq_sum_range_succ
          (fun i j => PowerSeries.coeff i (mGPMT μ) * PowerSeries.coeff j (mGPMT μ)) 6]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, mGPMT, PowerSeries.coeff_mk]
    norm_num [Nat.factorial]
    have hm720 :
        algebraMap ℚ R (1 / 2 : ℚ) * (algebraMap ℚ R (1 / 6) * algebraMap ℚ R (1 / 6)) =
          algebraMap ℚ R (1 / 720) * 10 := by
      have hr : (1 / 2 : ℚ) * ((1 / 6) * (1 / 6)) = (1 / 720) * 10 := by norm_num
      rw [← map_mul, ← map_mul, hr, map_mul, map_ofNat]
    linear_combination (μ 3 ^ 2) * hm720
  · rw [hle8 7 (by decide) (by decide), sq, PowerSeries.coeff_mul,
        Finset.Nat.sum_antidiagonal_eq_sum_range_succ
          (fun i j => PowerSeries.coeff i (mGPMT μ) * PowerSeries.coeff j (mGPMT μ)) 7]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, mGPMT, PowerSeries.coeff_mk]
    norm_num [Nat.factorial]
    have hm5040 :
        algebraMap ℚ R (1 / 2 : ℚ) * (2 * (algebraMap ℚ R (1 / 6) * algebraMap ℚ R (1 / 24))) =
          algebraMap ℚ R (1 / 5040) * 35 := by
      have hr : (1 / 2 : ℚ) * (2 * ((1 / 6) * (1 / 24))) = (1 / 5040) * 35 := by norm_num
      rw [← map_ofNat (algebraMap ℚ R) 2, ← map_mul, ← map_mul, ← map_mul, hr, map_mul, map_ofNat]
    linear_combination (μ 3 * μ 4) * hm5040
  · rw [hle8 8 (by decide) (by decide), sq, PowerSeries.coeff_mul,
        Finset.Nat.sum_antidiagonal_eq_sum_range_succ
          (fun i j => PowerSeries.coeff i (mGPMT μ) * PowerSeries.coeff j (mGPMT μ)) 8]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, mGPMT, PowerSeries.coeff_mk]
    norm_num [Nat.factorial]
    have hm40320_a :
        algebraMap ℚ R (1 / 2 : ℚ) * (2 * (algebraMap ℚ R (1 / 6) * algebraMap ℚ R (1 / 120))) =
          algebraMap ℚ R (1 / 40320) * 56 := by
      have hr : (1 / 2 : ℚ) * (2 * ((1 / 6) * (1 / 120))) = (1 / 40320) * 56 := by norm_num
      rw [← map_ofNat (algebraMap ℚ R) 2, ← map_mul, ← map_mul, ← map_mul, hr, map_mul, map_ofNat]
    have hm40320_b :
        algebraMap ℚ R (1 / 2 : ℚ) * (algebraMap ℚ R (1 / 24) * algebraMap ℚ R (1 / 24)) =
          algebraMap ℚ R (1 / 40320) * 35 := by
      have hr : (1 / 2 : ℚ) * ((1 / 24) * (1 / 24)) = (1 / 40320) * 35 := by norm_num
      rw [← map_mul, ← map_mul, hr, map_mul, map_ofNat]
    linear_combination (μ 3 * μ 5) * hm40320_a + (μ 4 ^ 2) * hm40320_b

end PowerSeriesMayerGeneratingFunction

/-! ## §4 `[1/1]` and `[2/2]` Padé–Hankel Cluster Resummation Syzygies (`[CommRing R]`) -/

section PadeClusterResummation

/-- `[1/1]` Padé numerator `P_{[1/1]}(u) = c_0 c_1 + (c_1^2 - c_0 c_2) u` over `[CommRing R]`. -/
def pade11Num {R : Type*} [CommRing R] (c0 c1 c2 u : R) : R :=
  c0 * c1 + (c1 ^ 2 - c0 * c2) * u

/-- `[1/1]` Padé denominator `Q_{[1/1]}(u) = c_1 - c_2 u` over `[CommRing R]`. -/
def pade11Den {R : Type*} [CommRing R] (c1 c2 u : R) : R :=
  c1 - c2 * u

/-- **Division-Free `[1/1]` Padé Cluster Order-3 Syzygy (`[CommRing R]`)**:
`(c_0 + c_1 u + c_2 u^2) Q_{[1/1]}(u) - P_{[1/1]}(u) = -c_2^2 u^3`, screening the quadratic blowup
into a bounded rational approximant when `c_1` and `c_2` have opposite signs (`μ_3 > 0, μ_4 < 0`). -/
theorem pade11_order_three_syzygy {R : Type*} [CommRing R] (c0 c1 c2 u : R) :
    (c0 + c1 * u + c2 * u ^ 2) * pade11Den c1 c2 u - pade11Num c0 c1 c2 u =
      -(c2 ^ 2) * u ^ 3 := by
  unfold pade11Num pade11Den
  ring

/-- Rational `[1/1]` Padé cluster approximant `P/Q` over `[CommRing R]` (`Ring.inverse`; over a
field this is `P / Q`). -/
noncomputable def pade11Cluster {R : Type*} [CommRing R] (c0 c1 c2 u : R) : R :=
  pade11Num c0 c1 c2 u * Ring.inverse (pade11Den c1 c2 u)

/-- `[1/1]` error formula when the denominator is a unit (over a field: nonzero). -/
theorem pade11_cluster_error_formula {R : Type*} [CommRing R] (c0 c1 c2 u : R)
    (hden : IsUnit (pade11Den c1 c2 u)) :
    (c0 + c1 * u + c2 * u ^ 2) - pade11Cluster c0 c1 c2 u =
      -(c2 ^ 2) * u ^ 3 * Ring.inverse (pade11Den c1 c2 u) := by
  have e := Ring.mul_inverse_cancel _ hden
  have hs := pade11_order_three_syzygy c0 c1 c2 u
  unfold pade11Cluster
  linear_combination Ring.inverse (pade11Den c1 c2 u) * hs - (c0 + c1 * u + c2 * u ^ 2) * e

/-- `2 × 2` Hankel determinant `Δ_2 = c_1 c_3 - c_2^2` for `[2/2]` Padé resummation (`K = 3..7`). -/
def pade22HankelDet {R : Type*} [CommRing R] (c1 c2 c3 : R) : R :=
  c1 * c3 - c2 ^ 2

def pade22Q1 {R : Type*} [CommRing R] (c1 c2 c3 c4 : R) : R :=
  c2 * c3 - c1 * c4

def pade22Q2 {R : Type*} [CommRing R] (c2 c3 c4 : R) : R :=
  c2 * c4 - c3 ^ 2

/-- `[2/2]` Padé denominator `Q_{[2/2]}(u) = Δ_2 + q_1 u + q_2 u^2` over `[CommRing R]`. -/
def pade22Den {R : Type*} [CommRing R] (c1 c2 c3 c4 u : R) : R :=
  pade22HankelDet c1 c2 c3 + pade22Q1 c1 c2 c3 c4 * u + pade22Q2 c2 c3 c4 * u ^ 2

/-- `[2/2]` Padé numerator `P_{[2/2]}(u) = p_0 + p_1 u + p_2 u^2` over `[CommRing R]`. -/
def pade22Num {R : Type*} [CommRing R] (c0 c1 c2 c3 c4 u : R) : R :=
  let d2 := pade22HankelDet c1 c2 c3
  let q1 := pade22Q1 c1 c2 c3 c4
  let q2 := pade22Q2 c2 c3 c4
  c0 * d2 + (c1 * d2 + c0 * q1) * u + (c2 * d2 + c1 * q1 + c0 * q2) * u ^ 2

/-- **Division-Free `[2/2]` Padé–Hankel Order-5 Cluster Syzygy (`[CommRing R]`)**:
Over **every** commutative ring `R`, BOTH the `u^3` and `u^4` terms cancel identically by Cramer's
Hankel identities, leaving an exact `O(u^5)` remainder! -/
theorem pade22_hankel_order_five_syzygy {R : Type*} [CommRing R] (c0 c1 c2 c3 c4 u : R) :
    (c0 + c1 * u + c2 * u ^ 2 + c3 * u ^ 3 + c4 * u ^ 4) * pade22Den c1 c2 c3 c4 u -
        pade22Num c0 c1 c2 c3 c4 u =
      u ^ 5 *
        ((c3 * pade22Q2 c2 c3 c4 + c4 * pade22Q1 c1 c2 c3 c4) +
          c4 * pade22Q2 c2 c3 c4 * u) := by
  unfold pade22Den pade22Num pade22HankelDet pade22Q1 pade22Q2
  ring

/-- Rational `[2/2]` Padé cluster approximant `P/Q` over `[CommRing R]` (`Ring.inverse`; over a
field this is `P / Q`). -/
noncomputable def pade22Cluster {R : Type*} [CommRing R] (c0 c1 c2 c3 c4 u : R) : R :=
  pade22Num c0 c1 c2 c3 c4 u * Ring.inverse (pade22Den c1 c2 c3 c4 u)

/-- `[2/2]` error formula when the denominator is a unit (over a field: nonzero). -/
theorem pade22_cluster_error_formula {R : Type*} [CommRing R] (c0 c1 c2 c3 c4 u : R)
    (hden : IsUnit (pade22Den c1 c2 c3 c4 u)) :
    (c0 + c1 * u + c2 * u ^ 2 + c3 * u ^ 3 + c4 * u ^ 4) - pade22Cluster c0 c1 c2 c3 c4 u =
      u ^ 5 *
        ((c3 * pade22Q2 c2 c3 c4 + c4 * pade22Q1 c1 c2 c3 c4) +
          c4 * pade22Q2 c2 c3 c4 * u) *
        Ring.inverse (pade22Den c1 c2 c3 c4 u) := by
  have e := Ring.mul_inverse_cancel _ hden
  have hs := pade22_hankel_order_five_syzygy c0 c1 c2 c3 c4 u
  unfold pade22Cluster
  linear_combination Ring.inverse (pade22Den c1 c2 c3 c4 u) * hs -
    (c0 + c1 * u + c2 * u ^ 2 + c3 * u ^ 3 + c4 * u ^ 4) * e

end PadeClusterResummation

/-! ## §5 DP-5 (`qou-n730`): `[CommRing A]` Divided-Power GPMT Generating Series & Hasse–Schmidt Jets -/

section DividedPowerGPMTBridge

/-- **Denominator-Free `[CommRing R]` Hasse–Schmidt Taylor Coefficients (`r = 0, 1, 2`):**
For any polynomial `P : Polynomial R` over **any** `[CommRing R]` and base point `z0 : R`, the
shifted polynomial `Q = P.comp (C z0 + X)` has `[X^0] Q = P(z0)`, `[X^1] Q = P'(z0)`, and
`2 · [X^2] Q = P''(z0)` with no `1 / r!` division. -/
theorem hasseSchmidt_taylor_coeff_zero_one_two_commring {R : Type*} [CommRing R]
    (P : Polynomial R) (z0 : R) :
    (P.comp (Polynomial.C z0 + Polynomial.X)).coeff 0 = P.eval z0 ∧
      (P.comp (Polynomial.C z0 + Polynomial.X)).coeff 1 = P.derivative.eval z0 ∧
      2 * (P.comp (Polynomial.C z0 + Polynomial.X)).coeff 2 =
        P.derivative.derivative.eval z0 := by
  have hmul : ∀ (Q : Polynomial R),
      (Q * (Polynomial.C z0 + Polynomial.X)).coeff 0 = Q.coeff 0 * z0 ∧
      (Q * (Polynomial.C z0 + Polynomial.X)).coeff 1 = Q.coeff 1 * z0 + Q.coeff 0 ∧
      (Q * (Polynomial.C z0 + Polynomial.X)).coeff 2 = Q.coeff 2 * z0 + Q.coeff 1 := by
    intro Q
    refine ⟨?_, ?_, ?_⟩
    · rw [mul_add, Polynomial.coeff_add, Polynomial.coeff_mul_C]
      simp
    · rw [mul_add, Polynomial.coeff_add, Polynomial.coeff_mul_C, Polynomial.coeff_mul_X]
    · rw [mul_add, Polynomial.coeff_add, Polynomial.coeff_mul_C]
      change Q.coeff 2 * z0 + (Q * Polynomial.X).coeff (1 + 1) = Q.coeff 2 * z0 + Q.coeff 1
      rw [Polynomial.coeff_mul_X]
  have hmon : ∀ (a : R) (n : ℕ),
      ((Polynomial.C a * Polynomial.X ^ n).comp (Polynomial.C z0 + Polynomial.X)).coeff 0 =
        (Polynomial.C a * Polynomial.X ^ n).eval z0 ∧
      ((Polynomial.C a * Polynomial.X ^ n).comp (Polynomial.C z0 + Polynomial.X)).coeff 1 =
        (Polynomial.C a * Polynomial.X ^ n).derivative.eval z0 ∧
      2 * ((Polynomial.C a * Polynomial.X ^ n).comp (Polynomial.C z0 + Polynomial.X)).coeff 2 =
        (Polynomial.C a * Polynomial.X ^ n).derivative.derivative.eval z0 := by
    intro a n
    induction n with
    | zero => simp
    | succ k ih =>
      obtain ⟨ih0, ih1, ih2⟩ := ih
      set M := Polynomial.C a * Polynomial.X ^ k
      have hM : Polynomial.C a * Polynomial.X ^ (k + 1) = M * Polynomial.X := by
        rw [pow_succ, ← mul_assoc]
      rw [hM, Polynomial.mul_comp M Polynomial.X, Polynomial.X_comp]
      obtain ⟨c0, c1, c2⟩ := hmul (M.comp (Polynomial.C z0 + Polynomial.X))
      have d1 : (M * Polynomial.X).derivative = M.derivative * Polynomial.X + M := by
        rw [Polynomial.derivative_mul, Polynomial.derivative_X, mul_one]
      have d2 : (M * Polynomial.X).derivative.derivative =
          M.derivative.derivative * Polynomial.X + 2 * M.derivative := by
        rw [d1, Polynomial.derivative_add, Polynomial.derivative_mul, Polynomial.derivative_X,
          mul_one]
        ring
      refine ⟨?_, ?_, ?_⟩
      · rw [c0, ih0]; simp [Polynomial.eval_mul]
      · rw [c1, d1, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_X, ih1, ih0]
      · rw [c2, d2, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_mul,
          Polynomial.eval_X, Polynomial.eval_ofNat]
        linear_combination z0 * ih2 + 2 * ih1
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨hp0, hp1, hp2⟩ := hp
    obtain ⟨hq0, hq1, hq2⟩ := hq
    simp only [Polynomial.add_comp, Polynomial.coeff_add, Polynomial.eval_add,
      Polynomial.derivative_add]
    exact ⟨by rw [hp0, hq0], by rw [hp1, hq1], by linear_combination hp2 + hq2⟩
  | monomial n a =>
    rw [← Polynomial.C_mul_X_pow_eq_monomial]
    exact hmon a n

/-- **`[CommRing A]` Divided-Power Binomial Generating Series (`sGPMT_dpSeries_eq_exp_mul`):**
Over **any** `[CommRing A]` (`0` `[Algebra ℚ A]`), for `t ∈ I`,
`dpSeries hI (fun K => ∑_{j ≤ K} C(K, j) a_j) t = hI.exp t * dpSeries hI a t`. -/
theorem sGPMT_dpSeries_eq_exp_mul {A : Type*} [CommRing A] {I : Ideal A}
    (hI : DividedPowers I) {t : A} (ht : t ∈ I) (a : ℕ → A) :
    DividedPowers.dpSeries hI (fun K => ∑ j ∈ Finset.range (K + 1), (K.choose j : A) * a j) t =
      hI.exp t * DividedPowers.dpSeries hI a t := by
  have hexp : hI.exp t = DividedPowers.dpSeries hI (fun _ => (1 : A)) t := by
    ext K
    simp [DividedPowers.exp, DividedPowers.dpSeries]
  rw [mul_comm, hexp, DividedPowers.dpSeries_mul hI ht]
  congr 1
  funext K
  rw [DividedPowers.binConv,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun j i => (K.choose j : A) * a j * 1) K]
  refine Finset.sum_congr rfl fun j _ => by ring

/-- 2-body-screened cumulant sequence `μ_scr(K) = 0` for `K < 3`, `μ(K)` for `K ≥ 3` over `[CommRing A]`. -/
def mGPMTScreenedSeq {A : Type*} [CommRing A] (μ : ℕ → A) (K : ℕ) : A :=
  if K < 3 then 0 else μ K

/-- Denominator-free `[CommRing A]` 2-body-screened Mayer–Ursell partition sequence `Z_K`. -/
def zGPMTScreenedSeq {A : Type*} [CommRing A] (μ : ℕ → A) : ℕ → A
  | 0 => 1
  | K + 1 =>
    ∑ m ∈ Finset.range (K + 1),
      have : K - m < K + 1 := by omega
      (K.choose m : A) * mGPMTScreenedSeq μ (m + 1) * zGPMTScreenedSeq μ (K - m)

/-- **`[CommRing A]` Divided-Power ODE & `K = 0..8` Bell–Mayer–Ursell Theorem (`0` `[Algebra ℚ A]`):**
Over **every** `[CommRing A]` with `hI : DividedPowers I` and `t ∈ I`:
1. `F_Z' = F_M' · F_Z` (`DividedPowers.moment_cumulant_ode`);
2. `Z_0..Z_8` equal `1, 0, 0, μ_3, μ_4, μ_5, μ_6 + 10 μ_3², μ_7 + 35 μ_3 μ_4, μ_8 + 56 μ_3 μ_5 + 35 μ_4²`
   with **zero factorial denominators** (`1/6 .. 1/40320` absorbed into `γ_K(t)`). -/
theorem zGPMT_dpSeries_ode_and_screened_through_eight {A : Type*} [CommRing A] {I : Ideal A}
    (hI : DividedPowers I) {t : A} (ht : t ∈ I) (μ : ℕ → A) :
    PowerSeries.derivative A (DividedPowers.dpSeries hI (zGPMTScreenedSeq μ) t) =
        PowerSeries.derivative A (DividedPowers.dpSeries hI (mGPMTScreenedSeq μ) t) *
          DividedPowers.dpSeries hI (zGPMTScreenedSeq μ) t ∧
      zGPMTScreenedSeq μ 0 = 1 ∧
      zGPMTScreenedSeq μ 1 = 0 ∧
      zGPMTScreenedSeq μ 2 = 0 ∧
      zGPMTScreenedSeq μ 3 = μ 3 ∧
      zGPMTScreenedSeq μ 4 = μ 4 ∧
      zGPMTScreenedSeq μ 5 = μ 5 ∧
      zGPMTScreenedSeq μ 6 = μ 6 + 10 * μ 3 ^ 2 ∧
      zGPMTScreenedSeq μ 7 = μ 7 + 35 * μ 3 * μ 4 ∧
      zGPMTScreenedSeq μ 8 = μ 8 + 56 * μ 3 * μ 5 + 35 * μ 4 ^ 2 := by
  have hrec : ∀ K, zGPMTScreenedSeq μ (K + 1) =
      DividedPowers.binConv (fun m => mGPMTScreenedSeq μ (m + 1)) (zGPMTScreenedSeq μ) K := by
    intro K
    rw [zGPMTScreenedSeq, DividedPowers.binConv,
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ
        (fun m j => (K.choose m : A) * mGPMTScreenedSeq μ (m + 1) * zGPMTScreenedSeq μ j) K]
  have hode := DividedPowers.moment_cumulant_ode hI ht (zGPMTScreenedSeq μ) (mGPMTScreenedSeq μ) hrec
  have hz0 : zGPMTScreenedSeq μ 0 = 1 := by rw [zGPMTScreenedSeq]
  have hz1 : zGPMTScreenedSeq μ 1 = 0 := by
    rw [zGPMTScreenedSeq]; simp [mGPMTScreenedSeq]
  have hz2 : zGPMTScreenedSeq μ 2 = 0 := by
    rw [zGPMTScreenedSeq]; simp [Finset.sum_range_succ, mGPMTScreenedSeq]
  have hz3 : zGPMTScreenedSeq μ 3 = μ 3 := by
    rw [zGPMTScreenedSeq]
    norm_num [Finset.sum_range_succ, Nat.choose, mGPMTScreenedSeq]
    simp [hz0]
  have hz4 : zGPMTScreenedSeq μ 4 = μ 4 := by
    rw [zGPMTScreenedSeq]
    norm_num [Finset.sum_range_succ, Nat.choose, mGPMTScreenedSeq]
    simp [hz0, hz1]
  have hz5 : zGPMTScreenedSeq μ 5 = μ 5 := by
    rw [zGPMTScreenedSeq]
    norm_num [Finset.sum_range_succ, Nat.choose, mGPMTScreenedSeq]
    simp [hz0, hz1, hz2]
  have hz6 : zGPMTScreenedSeq μ 6 = μ 6 + 10 * μ 3 ^ 2 := by
    rw [zGPMTScreenedSeq]
    norm_num [Finset.sum_range_succ, Nat.choose, mGPMTScreenedSeq]
    simp only [hz0, hz1, hz2, hz3]
    ring
  have hz7 : zGPMTScreenedSeq μ 7 = μ 7 + 35 * μ 3 * μ 4 := by
    rw [zGPMTScreenedSeq]
    norm_num [Finset.sum_range_succ, Nat.choose, mGPMTScreenedSeq]
    simp only [hz0, hz1, hz2, hz3, hz4]
    ring
  have hz8 : zGPMTScreenedSeq μ 8 = μ 8 + 56 * μ 3 * μ 5 + 35 * μ 4 ^ 2 := by
    rw [zGPMTScreenedSeq]
    norm_num [Finset.sum_range_succ, Nat.choose, mGPMTScreenedSeq]
    simp only [hz0, hz1, hz2, hz3, hz4, hz5]
    ring
  exact ⟨hode, hz0, hz1, hz2, hz3, hz4, hz5, hz6, hz7, hz8⟩

end DividedPowerGPMTBridge

end QOU.MassTheory.GeneralKGPMTGeneratingFunctionAndPadeResummation
