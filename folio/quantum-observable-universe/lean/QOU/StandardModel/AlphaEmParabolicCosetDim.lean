/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Parabolic Dipole Quantum Dimension `[9]_q [10]_q = [10]_q! / [8]_q!` (`Q1-Option 2`)

Owner-approved `Q1-Option 2` (`2026-12-02` card tap): establishes over an arbitrary commutative
ring `[CommRing R]` with invertible parameter `q : Rˣ` (**zero `sorry`**, **zero `[Field]`**,
**zero `field_simp`**, **zero transcendental / `Real.*` / `Complex.*` imports**,
`outside boundary: 0`) why the electromagnetic dipole tree factor `[9]_q [10]_q` arises canonically
as the balanced quantum index of the **reducible** parabolic coset module
`Ind_{H_8(q)}^{H_{10}(q)}(1_q)` on `9 matter + 1 meridian photon` strands, resolving the `#10855`
(`AlphaEmTreeNotSpecht`) observation that no *irreducible* Specht module has quantum dimension
`[9]_q [10]_q`:

1. **Balanced Poincaré & Parabolic Coset Index (`[10]_q! = [8]_q! · ([9]_q [10]_q)`):**
   - `qIntU (q : Rˣ) (n : ℕ) : R` and `qFactU (q : Rˣ) : ℕ → R` are defined division-free over
     `[CommRing R]`, satisfying `qIntU_at_one` (`[n]_1 = n`), `qIntU_inv` (`[n]_{q⁻¹} = [n]_q`),
     and `qIntU_telescoping` (`(q - q⁻¹) [n]_q = qⁿ - q⁻ⁿ`).
   - `qFactU_succ_succ` & `qFactU_ten_parabolic_coset`: `[10]_q! = [8]_q! * ([9]_q * [10]_q)`
     identically over every `[CommRing R]`, matching the balanced Poincaré polynomial product
     `parabolic_dipole_poincare_ten_eight` of minimal-length coset representatives in
     `H_{10}(q) / H_8(q)` (`9 × 10 = 90` ordered `(matter, meridian-photon)` strand pairs).

2. **Division-Free Quantum Schur–Weyl & Parabolic Young–Lusztig Decompositions:**
   - Because `[2k]_q = [2]_q · qHalfEven q k` holds in `ℤ[q, q⁻¹]` (`qIntU_two_mul_halfEven`),
     both `qSym2Dim q n = [n+1 choose 2]_q` (`dim_q Sym²_q V_n`) and
     `qWedge2Dim q n = [n choose 2]_q` (`dim_q Λ²_q V_n`) are defined over `[CommRing R]` without
     division by `[2]_q`.
   - `quantum_schur_weyl_nine_ten`:
     * `[2]_q * qSym2Dim q 9 = [9]_q * [10]_q` and `[2]_q * qWedge2Dim q 10 = [9]_q * [10]_q`;
     * `q * qSym2Dim q 9 + q⁻¹ * qWedge2Dim q 10 = [9]_q * [10]_q` (reducing at `q = 1` to
       `qSym2Dim 1 9 + qWedge2Dim 1 10 = 45 + 45 = 90`, `sym2_nine_add_wedge2_ten_at_one`);
     * `qSym2Dim q 9 + qWedge2Dim q 9 = [9]_q²` and `qSym2Dim q 10 + qWedge2Dim q 10 = [10]_q²`.
   - `parabolic_ind_ten_eight_lusztig_generic_sum`: by two-step Pieri branching
     `Ind_{H_8(q)}^{H_{10}(q)}(1_q) ≅ S^{(10)} ⊕ 2 S^{(9,1)} ⊕ S^{(8,2)} ⊕ S^{(8,1,1)}`, the
     balanced Steinberg–Lusztig generic degrees `(q⁻¹⁷, q⁻⁷ [9]_q, q [10]_q [7]_q / [2]_q,
     q³ [9]_q [8]_q / [2]_q)` lie in `ℤ[q, q⁻¹]` and sum **identically** to `[9]_q * [10]_q`
     (`1 + 2·9 + 35 + 36 = 90` at `q = 1`).

3. **Division-Free `[CommRing R]` Comparison with Irreducible Specht `(6, 4)` (`#10855`):**
   - `specht_six_four_cleared_defect` & `specht_six_four_strict_excess`: over `[CommRing R]`,
     `[10]_q [9]_q [8]_q - ([9]_q [10]_q)([4]_q [2]_q) = [9]_q [10]_q [4]_q ((q⁴ + q⁻⁴) - [2]_q)`,
     and for `1 < q` in any strict ordered commutative ring (`0 [Field]`), the defect is strictly
     positive (`(q⁵ - 1)(q³ - 1) > 0`), confirming without field division why `#10855` found no
     single Specht summand of dimension `[9]_q [10]_q` while the reducible parabolic dipole module
     `Ind_{H_8}^{H_{10}}(1_q)` realizes `[9]_q [10]_q` exactly.

-- Ref: [lusztig2003] Lusztig (2003), Hecke Algebras with Unequal Parameters, AMS CRM Monograph 18.
-- Ref: [geckpfeiffer2000] Geck & Pfeiffer (2000), Characters of Finite Coxeter Groups and Iwahori-Hecke Algebras, Oxford LMS 21, §8.1 & §9.4.
-- Ref: [leitner2026] chap:standard-model
-/

set_option autoImplicit false

namespace QOU.StandardModel.AlphaEmParabolicCosetDim

open Finset

/-! ## §0. Unit-Power Clearing Helpers Over Arbitrary `[CommRing R]` -/

section UnitClearing

variable {R : Type*} [CommRing R]

/-- Multiplying by `(q : R) ^ N` for a unit `q : Rˣ` is injective over any `[CommRing R]`. -/
theorem eq_of_qPow_mul_eq (q : Rˣ) (N : ℕ) {a b : R}
    (h : (q : R) ^ N * a = (q : R) ^ N * b) : a = b := by
  have hinv : ((q⁻¹ : Rˣ) : R) ^ N * (q : R) ^ N = 1 := by
    rw [← mul_pow, Units.inv_mul, one_pow]
  calc a = (((q⁻¹ : Rˣ) : R) ^ N * (q : R) ^ N) * a := by rw [hinv, one_mul]
    _ = ((q⁻¹ : Rˣ) : R) ^ N * ((q : R) ^ N * a) := by ring
    _ = ((q⁻¹ : Rˣ) : R) ^ N * ((q : R) ^ N * b) := by rw [h]
    _ = (((q⁻¹ : Rˣ) : R) ^ N * (q : R) ^ N) * b := by ring
    _ = b := by rw [hinv, one_mul]

/-- `(q : R) ^ N * (q⁻¹) ^ k = q ^ (N - k)` whenever `k ≤ N` over `[CommRing R]`. -/
theorem qPow_mul_qInvPow (q : Rˣ) {N k : ℕ} (hk : k ≤ N) :
    (q : R) ^ N * ((q⁻¹ : Rˣ) : R) ^ k = (q : R) ^ (N - k) := by
  have hN : N = (N - k) + k := (Nat.sub_add_cancel hk).symm
  have hqu : (q : R) ^ k * ((q⁻¹ : Rˣ) : R) ^ k = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  calc (q : R) ^ N * ((q⁻¹ : Rˣ) : R) ^ k
      = (q : R) ^ (N - k) * ((q : R) ^ k * ((q⁻¹ : Rˣ) : R) ^ k) := by
          conv_lhs => rw [hN, pow_add]
          ring
    _ = (q : R) ^ (N - k) := by rw [hqu, mul_one]

end UnitClearing

/-! ## §1. Division-Free Balanced Quantum Integers, Factorials, & Parabolic Coset Index -/

section ParabolicCosetIndex

variable {R : Type*} [CommRing R]

/-- Division-free balanced quantum integer `[n]_q = ∑_{j=0}^{n-1} q^{n-1-j} (q⁻¹)^j` over any
`[CommRing R]` with unit `q : Rˣ`. -/
def qIntU (q : Rˣ) (n : ℕ) : R :=
  ∑ j ∈ range n, (q : R) ^ (n - 1 - j) * ((q⁻¹ : Rˣ) : R) ^ j

/-- Division-free balanced quantum factorial `[n]_q! = ∏_{k=1}^n [k]_q` over `[CommRing R]`. -/
def qFactU (q : Rˣ) : ℕ → R
  | 0 => 1
  | n + 1 => qFactU q n * qIntU q (n + 1)

@[simp] theorem qIntU_zero (q : Rˣ) : qIntU q 0 = 0 := by
  simp [qIntU]

@[simp] theorem qIntU_one_idx (q : Rˣ) : qIntU q 1 = 1 := by
  simp [qIntU]

theorem qIntU_two (q : Rˣ) : qIntU q 2 = (q : R) + ((q⁻¹ : Rˣ) : R) := by
  simp only [qIntU, sum_range_succ, sum_range_zero]
  ring

/-- Clearing `q⁻ⁿ` from `qIntU q n`: for `n - 1 ≤ N`,
`q ^ N * [n]_q = ∑_{j < n} q ^ (N + n - 1 - 2 * j)`. -/
theorem qPow_mul_qIntU (q : Rˣ) {N n : ℕ} (hn : n - 1 ≤ N) :
    (q : R) ^ N * qIntU q n = ∑ j ∈ range n, (q : R) ^ (N + n - 1 - 2 * j) := by
  unfold qIntU
  rw [mul_sum]
  refine sum_congr rfl fun j hj => ?_
  have hlt : j < n := mem_range.mp hj
  have hjN : j ≤ N := by omega
  calc (q : R) ^ N * ((q : R) ^ (n - 1 - j) * ((q⁻¹ : Rˣ) : R) ^ j)
      = (q : R) ^ (n - 1 - j) * ((q : R) ^ N * ((q⁻¹ : Rˣ) : R) ^ j) := by ring
    _ = (q : R) ^ (n - 1 - j) * (q : R) ^ (N - j) := by rw [qPow_mul_qInvPow q hjN]
    _ = (q : R) ^ ((n - 1 - j) + (N - j)) := (pow_add _ _ _).symm
    _ = (q : R) ^ (N + n - 1 - 2 * j) := by congr 1; omega

/-- Classical specialization `[n]_1 = n` over any `[CommRing R]`. -/
@[simp] theorem qIntU_at_one (n : ℕ) : qIntU (1 : Rˣ) n = (n : R) := by
  simp [qIntU]

/-- Bar-involution invariance `[n]_{q⁻¹} = [n]_q` over any `[CommRing R]`. -/
theorem qIntU_inv (q : Rˣ) (n : ℕ) : qIntU q⁻¹ n = qIntU q n := by
  rcases n with _ | m
  · simp
  · unfold qIntU
    rw [inv_inv, ← sum_flip]
    refine sum_congr rfl fun j hj => ?_
    have hlt : j < m + 1 := mem_range.mp hj
    have hsub : m + 1 - 1 - (m - j) = j := by omega
    have hsub2 : m + 1 - 1 - j = m - j := by omega
    rw [hsub, hsub2, mul_comm]

/-- Step relation `[n + 1]_q = qⁿ + q⁻¹ · [n]_q` over `[CommRing R]`. -/
theorem qIntU_succ (q : Rˣ) (n : ℕ) :
    qIntU q (n + 1) = (q : R) ^ n + ((q⁻¹ : Rˣ) : R) * qIntU q n := by
  unfold qIntU
  rw [sum_range_succ', mul_sum]
  simp only [Nat.sub_zero, pow_zero, mul_one]
  rw [add_comm]
  congr 1
  refine sum_congr rfl fun j hj => ?_
  have hlt : j < n := mem_range.mp hj
  have hsub : n + 1 - 1 - (j + 1) = n - 1 - j := by omega
  rw [hsub, pow_succ]
  ring

/-- Exact division-free telescoping `(q - q⁻¹) · [n]_q = qⁿ - (q⁻¹)ⁿ` over any `[CommRing R]`. -/
theorem qIntU_telescoping (q : Rˣ) (n : ℕ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * qIntU q n = (q : R) ^ n - ((q⁻¹ : Rˣ) : R) ^ n := by
  apply eq_of_qPow_mul_eq q n
  rcases n with _ | m
  · simp
  · calc (q : R) ^ (m + 1) * (((q : R) - ((q⁻¹ : Rˣ) : R)) * qIntU q (m + 1))
        = ((q : R) * (q : R) - (q : R) * ((q⁻¹ : Rˣ) : R)) *
            ((q : R) ^ m * qIntU q (m + 1)) := by
            rw [pow_succ']
            ring
      _ = ((q : R) ^ 2 - 1) * ∑ j ∈ range (m + 1), (q : R) ^ (m + (m + 1) - 1 - 2 * j) := by
            rw [Units.mul_inv, qPow_mul_qIntU q (by omega)]
            ring_nf
      _ = (q : R) ^ (2 * m + 2) - 1 := by
            clear * -
            induction m with
            | zero => simp
            | succ k ih =>
              rw [sum_range_succ']
              have hsum : ∑ i ∈ range (k + 1),
                    (q : R) ^ (k + 1 + (k + 1 + 1) - 1 - 2 * (i + 1)) =
                  ∑ i ∈ range (k + 1), (q : R) ^ (k + (k + 1) - 1 - 2 * i) := by
                refine sum_congr rfl fun i hi => ?_
                congr 1
                omega
              rw [hsum, mul_add, ih]
              have h0 : k + 1 + (k + 1 + 1) - 1 - 2 * 0 = 2 * k + 2 := by omega
              have htop : 2 * (k + 1) + 2 = (2 * k + 2) + 2 := by omega
              rw [h0, htop, pow_add]
              ring
      _ = (q : R) ^ (m + 1) * (q : R) ^ (m + 1) -
            (q : R) ^ (m + 1) * ((q⁻¹ : Rˣ) : R) ^ (m + 1) := by
            rw [qPow_mul_qInvPow q (le_refl _), Nat.sub_self, pow_zero, ← pow_add,
              show (m + 1) + (m + 1) = 2 * m + 2 by omega]
      _ = (q : R) ^ (m + 1) * ((q : R) ^ (m + 1) - ((q⁻¹ : Rˣ) : R) ^ (m + 1)) := by ring

/-- General two-step parabolic coset index identity `[m + 2]_q! = [m]_q! · ([m + 1]_q [m + 2]_q)`
corresponding to `Ind_{H_m(q)}^{H_{m+2}(q)}(1_q)`. -/
theorem qFactU_succ_succ (q : Rˣ) (m : ℕ) :
    qFactU q (m + 2) = qFactU q m * (qIntU q (m + 1) * qIntU q (m + 2)) := by
  simp only [qFactU, mul_assoc]

/-- **Parabolic Dipole Coset Index Identity (`[10]_q! = [8]_q! · ([9]_q [10]_q)`):**
On the `9 matter + 1 meridian photon = 10` strand complex, inducing the trivial representation
from the spectator subalgebra `H_8(q)` to `H_{10}(q)` (`Ind_{H_8(q)}^{H_{10}(q)}(1_q)`) multiplies
the balanced Poincaré factorial `[8]_q!` by `[9]_q · [10]_q` (`90` at `q = 1`). -/
theorem qFactU_ten_parabolic_coset (q : Rˣ) :
    qFactU q 10 = qFactU q 8 * (qIntU q 9 * qIntU q 10) :=
  qFactU_succ_succ q 8

/-- Classical `q = 1` specialization of the dipole index: `[9]_1 · [10]_1 = 90` and
`[10]_1! = [8]_1! · 90 = 3628800`. -/
theorem qFactU_ten_parabolic_at_one :
    qIntU (1 : ℤˣ) 9 * qIntU (1 : ℤˣ) 10 = 90 ∧
    qFactU (1 : ℤˣ) 8 = 40320 ∧
    qFactU (1 : ℤˣ) 10 = 3628800 ∧
    qFactU (1 : ℤˣ) 10 = qFactU (1 : ℤˣ) 8 * 90 := by
  simp only [qIntU_at_one, qFactU]
  norm_num

/-- Minimal-length coset Poincaré polynomial `q^{-m} ∑_{j=0}^m q^{2j}` for the one-step parabolic
inclusion `H_m(q) ⊂ H_{m+1}(q)` equals `qIntU q (m + 1)` over any `[CommRing R]`. -/
def parabolicStepPoincare (q : Rˣ) (m : ℕ) : R :=
  ((q⁻¹ : Rˣ) : R) ^ m * ∑ j ∈ range (m + 1), (q : R) ^ (2 * j)

theorem parabolicStepPoincare_eq_qIntU (q : Rˣ) (m : ℕ) :
    parabolicStepPoincare q m = qIntU q (m + 1) := by
  apply eq_of_qPow_mul_eq q m
  unfold parabolicStepPoincare
  rw [← mul_assoc, qPow_mul_qInvPow q (le_refl m), Nat.sub_self, pow_zero, one_mul,
    qPow_mul_qIntU q (by omega), ← sum_flip]
  refine sum_congr rfl fun j hj => ?_
  have hlt : j < m + 1 := mem_range.mp hj
  congr 1
  omega

/-- **Balanced Poincaré Polynomial of the `H_{10}(q) / H_8(q)` Coset Transversal:**
The `9 × 10 = 90` minimal-length coset representatives `(T_9 ⋯ T_{10-a})(T_8 ⋯ T_{9-b})` for
`H_{10}(q) / H_8(q)` carry balanced Poincaré sum `[9]_q · [10]_q`. -/
theorem parabolic_dipole_poincare_ten_eight (q : Rˣ) :
    parabolicStepPoincare q 8 * parabolicStepPoincare q 9 = qIntU q 9 * qIntU q 10 := by
  rw [parabolicStepPoincare_eq_qIntU, parabolicStepPoincare_eq_qIntU]

end ParabolicCosetIndex

/-! ## §2. Quantum Schur–Weyl (`Sym²_q`, `Λ²_q`) & Lusztig Generic-Degree Decompositions -/

section SchurWeylAndLusztigDecomposition

variable {R : Type*} [CommRing R]

/-- Quotient Laurent polynomial `[2k]_q / [2]_q = ∑_{m=0}^{k-1} q^{2(k-1-m)} (q⁻¹)^{2m}`, defined
division-free over `[CommRing R]`. -/
def qHalfEven (q : Rˣ) (k : ℕ) : R :=
  ∑ m ∈ range k, (q : R) ^ (2 * (k - 1 - m)) * ((q⁻¹ : Rˣ) : R) ^ (2 * m)

/-- Clearing `q` powers from `qHalfEven q k`: for `2 * (k - 1) ≤ N`,
`q ^ N * qHalfEven q k = ∑_{m < k} q ^ (N + 2 * (k - 1) - 4 * m)`. -/
theorem qPow_mul_qHalfEven (q : Rˣ) {N k : ℕ} (hk : 2 * (k - 1) ≤ N) :
    (q : R) ^ N * qHalfEven q k =
      ∑ m ∈ range k, (q : R) ^ (N + 2 * (k - 1) - 4 * m) := by
  unfold qHalfEven
  rw [mul_sum]
  refine sum_congr rfl fun m hm => ?_
  have hlt : m < k := mem_range.mp hm
  have hmN : 2 * m ≤ N := by omega
  calc (q : R) ^ N * ((q : R) ^ (2 * (k - 1 - m)) * ((q⁻¹ : Rˣ) : R) ^ (2 * m))
      = (q : R) ^ (2 * (k - 1 - m)) * ((q : R) ^ N * ((q⁻¹ : Rˣ) : R) ^ (2 * m)) := by ring
    _ = (q : R) ^ (2 * (k - 1 - m)) * (q : R) ^ (N - 2 * m) := by
          rw [qPow_mul_qInvPow q hmN]
    _ = (q : R) ^ (2 * (k - 1 - m) + (N - 2 * m)) := (pow_add _ _ _).symm
    _ = (q : R) ^ (N + 2 * (k - 1) - 4 * m) := by congr 1; omega

/-- Exact `[CommRing R]` factorization `[2k]_q = [2]_q · qHalfEven q k`. -/
theorem qIntU_two_mul_halfEven (q : Rˣ) (k : ℕ) :
    qIntU q (2 * k) = qIntU q 2 * qHalfEven q k := by
  rcases k with _ | m
  · simp [qHalfEven]
  · apply eq_of_qPow_mul_eq q (2 * m + 1)
    have hL : (q : R) ^ (2 * m + 1) * qIntU q (2 * (m + 1)) =
        ∑ j ∈ range (2 * (m + 1)), (q : R) ^ (4 * m + 2 - 2 * j) := by
      rw [qPow_mul_qIntU q (by omega)]
      refine sum_congr rfl fun j hj => ?_
      have : j < 2 * (m + 1) := mem_range.mp hj
      congr 1; omega
    have hR : (q : R) ^ (2 * m + 1) * (qIntU q 2 * qHalfEven q (m + 1)) =
        ((q : R) ^ 2 + 1) * ∑ i ∈ range (m + 1), (q : R) ^ (4 * m - 4 * i) := by
      have hq2 : (q : R) * qIntU q 2 = (q : R) ^ 2 + 1 := by
        rw [qIntU_two, mul_add, Units.mul_inv]
        ring
      calc (q : R) ^ (2 * m + 1) * (qIntU q 2 * qHalfEven q (m + 1))
          = ((q : R) * qIntU q 2) * ((q : R) ^ (2 * m) * qHalfEven q (m + 1)) := by
              rw [pow_succ]; ring
        _ = ((q : R) ^ 2 + 1) * ∑ i ∈ range (m + 1), (q : R) ^ (4 * m - 4 * i) := by
              rw [hq2, qPow_mul_qHalfEven q (by omega)]
              congr 1
              refine sum_congr rfl fun i hi => ?_
              have : i < m + 1 := mem_range.mp hi
              congr 1; omega
    rw [hL, hR]
    clear * -
    induction m with
    | zero =>
      simp only [sum_range_succ, sum_range_zero]
      ring
    | succ n ih =>
      have hsplitL : ∑ j ∈ range (2 * (n + 2)), (q : R) ^ (4 * (n + 1) + 2 - 2 * j) =
          (q : R) ^ (4 * n + 6) + (q : R) ^ (4 * n + 4) +
            ∑ j ∈ range (2 * (n + 1)), (q : R) ^ (4 * n + 2 - 2 * j) := by
        rw [show 2 * (n + 2) = 2 * (n + 1) + 2 by omega, sum_range_succ', sum_range_succ']
        have htail : ∑ k ∈ range (2 * (n + 1)), (q : R) ^ (4 * (n + 1) + 2 - 2 * (k + 1 + 1)) =
            ∑ j ∈ range (2 * (n + 1)), (q : R) ^ (4 * n + 2 - 2 * j) := by
          refine sum_congr rfl fun j hj => ?_
          have : j < 2 * (n + 1) := mem_range.mp hj
          congr 1; omega
        rw [htail]
        have e0 : 4 * (n + 1) + 2 - 2 * 0 = 4 * n + 6 := by omega
        have e1 : 4 * (n + 1) + 2 - 2 * 1 = 4 * n + 4 := by omega
        rw [e0, e1]
        ring
      have hsplitR : ∑ i ∈ range (n + 2), (q : R) ^ (4 * (n + 1) - 4 * i) =
          (q : R) ^ (4 * n + 4) + ∑ i ∈ range (n + 1), (q : R) ^ (4 * n - 4 * i) := by
        rw [sum_range_succ']
        have htail : ∑ k ∈ range (n + 1), (q : R) ^ (4 * (n + 1) - 4 * (k + 1)) =
            ∑ i ∈ range (n + 1), (q : R) ^ (4 * n - 4 * i) := by
          refine sum_congr rfl fun i hi => ?_
          have : i < n + 1 := mem_range.mp hi
          congr 1; omega
        rw [htail]
        have e0 : 4 * (n + 1) - 4 * 0 = 4 * n + 4 := by omega
        rw [e0]
        ring
      rw [hsplitL, hsplitR, ih]
      have hp : (q : R) ^ (4 * n + 6) = (q : R) ^ 2 * (q : R) ^ (4 * n + 4) := by
        rw [← pow_add]
        congr 1
        omega
      rw [hp]
      ring

/-- Explicit closed form `[10]_q = [2]_q · (q⁸ + q⁴ + 1 + q⁻⁴ + q⁻⁸)` over `[CommRing R]`. -/
theorem qHalfEven_five_explicit (q : Rˣ) :
    qHalfEven q 5 =
      (q : R) ^ 8 + (q : R) ^ 4 + 1 + ((q⁻¹ : Rˣ) : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 8 := by
  apply eq_of_qPow_mul_eq q 8
  rw [qPow_mul_qHalfEven q (by omega)]
  simp only [sum_range_succ, sum_range_zero, mul_add, mul_one,
    qPow_mul_qInvPow q (by norm_num : 4 ≤ 8), qPow_mul_qInvPow q (by norm_num : 8 ≤ 8)]
  ring

/-- Explicit closed form `[8]_q = [4]_q · (q⁴ + q⁻⁴)` over `[CommRing R]`. -/
theorem qIntU_eight_eq_four_mul (q : Rˣ) :
    qIntU q 8 = qIntU q 4 * ((q : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 4) := by
  apply eq_of_qPow_mul_eq q 7
  rw [qPow_mul_qIntU q (by omega)]
  have hq4 : (q : R) ^ 4 * ((q : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 4) = (q : R) ^ 8 + 1 := by
    rw [mul_add, ← pow_add, qPow_mul_qInvPow q (le_refl 4), Nat.sub_self, pow_zero]
  calc ∑ j ∈ range 8, (q : R) ^ (7 + 8 - 1 - 2 * j)
      = (∑ j ∈ range 4, (q : R) ^ (3 + 4 - 1 - 2 * j)) * ((q : R) ^ 8 + 1) := by
          simp only [sum_range_succ, sum_range_zero]
          ring
    _ = ((q : R) ^ 3 * qIntU q 4) *
          ((q : R) ^ 4 * ((q : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 4)) := by
          rw [← qPow_mul_qIntU q (by omega), hq4]
    _ = (q : R) ^ 7 * (qIntU q 4 * ((q : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 4)) := by ring

/-- Division-free quantum dimension `dim_q Sym²_q(V_n) = [n + 1 choose 2]_q = [n]_q [n+1]_q / [2]_q`
over any `[CommRing R]`, using parity splitting on `n` so `[2]_q` cancels algebraically. -/
def qSym2Dim (q : Rˣ) (n : ℕ) : R :=
  if n % 2 = 0 then
    qHalfEven q (n / 2) * qIntU q (n + 1)
  else
    qIntU q n * qHalfEven q ((n + 1) / 2)

/-- Division-free quantum dimension `dim_q Λ²_q(V_n) = [n choose 2]_q = [n-1]_q [n]_q / [2]_q`
over any `[CommRing R]`. -/
def qWedge2Dim (q : Rˣ) : ℕ → R
  | 0 => 0
  | n + 1 => qSym2Dim q n

/-- Clearing `[2]_q` recovers `[2]_q · qSym2Dim q n = [n]_q · [n + 1]_q` for all `n`. -/
theorem two_mul_qSym2Dim (q : Rˣ) (n : ℕ) :
    qIntU q 2 * qSym2Dim q n = qIntU q n * qIntU q (n + 1) := by
  unfold qSym2Dim
  split_ifs with hpar
  · have hn : 2 * (n / 2) = n := Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero hpar)
    rw [← mul_assoc, ← qIntU_two_mul_halfEven, hn]
  · have hodd : (n + 1) % 2 = 0 := by omega
    have hn1 : 2 * ((n + 1) / 2) = n + 1 := Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero hodd)
    calc qIntU q 2 * (qIntU q n * qHalfEven q ((n + 1) / 2))
        = qIntU q n * (qIntU q 2 * qHalfEven q ((n + 1) / 2)) := by ring
      _ = qIntU q n * qIntU q (n + 1) := by rw [← qIntU_two_mul_halfEven, hn1]

/-- Clearing `[2]_q` recovers `[2]_q · qWedge2Dim q (n + 1) = [n]_q · [n + 1]_q`. -/
theorem two_mul_qWedge2Dim (q : Rˣ) (n : ℕ) :
    qIntU q 2 * qWedge2Dim q (n + 1) = qIntU q n * qIntU q (n + 1) :=
  two_mul_qSym2Dim q n

/-- **Exact Quantum Schur–Weyl Decomposition of `[9]_q [10]_q` (`[CommRing R]`):**
1. `V_{1/2} ⊗ Sym²_q(V_9)` and `V_{1/2} ⊗ Λ²_q(V_{10})`: `[2]_q · qSym2Dim q 9 = [9]_q · [10]_q`
   and `[2]_q · qWedge2Dim q 10 = [9]_q · [10]_q`.
2. `q`-shifted `Sym²_q(V_9) ⊕ Λ²_q(V_{10})` split:
   `q · qSym2Dim q 9 + q⁻¹ · qWedge2Dim q 10 = [9]_q · [10]_q`.
3. `V_9 ⊗ V_9` and `V_{10} ⊗ V_{10}` tensor squares:
   `qSym2Dim q 9 + qWedge2Dim q 9 = [9]_q²` and `qSym2Dim q 10 + qWedge2Dim q 10 = [10]_q²`. -/
theorem quantum_schur_weyl_nine_ten (q : Rˣ) :
    qIntU q 2 * qSym2Dim q 9 = qIntU q 9 * qIntU q 10 ∧
    qIntU q 2 * qWedge2Dim q 10 = qIntU q 9 * qIntU q 10 ∧
    (q : R) * qSym2Dim q 9 + ((q⁻¹ : Rˣ) : R) * qWedge2Dim q 10 = qIntU q 9 * qIntU q 10 ∧
    qSym2Dim q 9 + qWedge2Dim q 9 = qIntU q 9 ^ 2 ∧
    qSym2Dim q 10 + qWedge2Dim q 10 = qIntU q 10 ^ 2 := by
  refine ⟨two_mul_qSym2Dim q 9, two_mul_qWedge2Dim q 9, ?_, ?_, ?_⟩
  · change (q : R) * qSym2Dim q 9 + ((q⁻¹ : Rˣ) : R) * qSym2Dim q 9 = qIntU q 9 * qIntU q 10
    rw [← add_mul, ← qIntU_two]
    exact two_mul_qSym2Dim q 9
  · apply eq_of_qPow_mul_eq q 16
    unfold qWedge2Dim qSym2Dim
    norm_num
    calc (q : R) ^ 16 * (qIntU q 9 * qHalfEven q 5 + qHalfEven q 4 * qIntU q 9)
        = ((q : R) ^ 8 * qIntU q 9) *
            ((q : R) ^ 8 * qHalfEven q 5 + (q : R) ^ 8 * qHalfEven q 4) := by ring
      _ = ((q : R) ^ 8 * qIntU q 9) ^ 2 := by
            rw [qPow_mul_qIntU q (by omega), qPow_mul_qHalfEven q (by omega),
              qPow_mul_qHalfEven q (by omega)]
            simp only [sum_range_succ, sum_range_zero]
            ring
      _ = (q : R) ^ 16 * qIntU q 9 ^ 2 := by ring
  · apply eq_of_qPow_mul_eq q 18
    unfold qWedge2Dim qSym2Dim
    norm_num
    calc (q : R) ^ 18 * (qHalfEven q 5 * qIntU q 11 + qIntU q 9 * qHalfEven q 5)
        = ((q : R) ^ 8 * qHalfEven q 5) *
            ((q : R) ^ 10 * qIntU q 11 + (q : R) ^ 10 * qIntU q 9) := by ring
      _ = ((q : R) ^ 9 * qIntU q 10) ^ 2 := by
            rw [qPow_mul_qHalfEven q (by omega), qPow_mul_qIntU q (by omega),
              qPow_mul_qIntU q (by omega), qPow_mul_qIntU q (by omega)]
            simp only [sum_range_succ, sum_range_zero]
            ring
      _ = (q : R) ^ 18 * qIntU q 10 ^ 2 := by ring

/-- **Classical `q = 1` Specialization:** `qSym2Dim 1 9 = 45`, `qWedge2Dim 1 10 = 45`, and
`qSym2Dim 1 9 + qWedge2Dim 1 10 = 90 = [9]_1 · [10]_1`. -/
theorem sym2_nine_add_wedge2_ten_at_one :
    qSym2Dim (1 : ℤˣ) 9 = 45 ∧
    qWedge2Dim (1 : ℤˣ) 10 = 45 ∧
    qSym2Dim (1 : ℤˣ) 9 + qWedge2Dim (1 : ℤˣ) 10 = qIntU (1 : ℤˣ) 9 * qIntU (1 : ℤˣ) 10 := by
  unfold qWedge2Dim qSym2Dim qHalfEven qIntU
  norm_num

/-- Balanced Steinberg–Lusztig generic degree `q⁻¹⁷` of `S^{(10)}` in `Ind_{H_8(q)}^{H_{10}(q)}(1_q)`. -/
def lusztigDeg10 (q : Rˣ) : R := ((q⁻¹ : Rˣ) : R) ^ 17

/-- Balanced Steinberg–Lusztig generic degree `q⁻⁷ [9]_q` of `S^{(9,1)}` (`dim = 9` at `q = 1`). -/
def lusztigDeg91 (q : Rˣ) : R := ((q⁻¹ : Rˣ) : R) ^ 7 * qIntU q 9

/-- Balanced Steinberg–Lusztig generic degree `q · ([10]_q / [2]_q) · [7]_q` of `S^{(8,2)}`
(`dim = 35` at `q = 1`), division-free in `ℤ[q, q⁻¹]`. -/
def lusztigDeg82 (q : Rˣ) : R := (q : R) * qHalfEven q 5 * qIntU q 7

/-- Balanced Steinberg–Lusztig generic degree `q³ · ([8]_q / [2]_q) · [9]_q` of `S^{(8,1,1)}`
(`dim = 36` at `q = 1`), division-free in `ℤ[q, q⁻¹]`. -/
def lusztigDeg811 (q : Rˣ) : R := (q : R) ^ 3 * qHalfEven q 4 * qIntU q 9

/-- **Exact Parabolic Young–Lusztig Decomposition of `Ind_{H_8(q)}^{H_{10}(q)}(1_q)`:**
Under Pieri branching `Ind_{H_8(q)}^{H_{10}(q)}(1_q) ≅ S^{(10)} ⊕ 2 S^{(9,1)} ⊕ S^{(8,2)} ⊕ S^{(8,1,1)}`,
the four division-free generic degrees sum **identically** over every `[CommRing R]` to
`[9]_q · [10]_q`, specializing at `q = 1` to `1 + 2·9 + 35 + 36 = 90`. -/
theorem parabolic_ind_ten_eight_lusztig_generic_sum (q : Rˣ) :
    lusztigDeg10 q + 2 * lusztigDeg91 q + lusztigDeg82 q + lusztigDeg811 q =
      qIntU q 9 * qIntU q 10 := by
  apply eq_of_qPow_mul_eq q 17
  unfold lusztigDeg10 lusztigDeg91 lusztigDeg82 lusztigDeg811
  have h1 : (q : R) ^ 17 * ((q⁻¹ : Rˣ) : R) ^ 17 = 1 := by
    rw [qPow_mul_qInvPow q (le_refl 17), Nat.sub_self, pow_zero]
  have h2 : (q : R) ^ 17 * (2 * (((q⁻¹ : Rˣ) : R) ^ 7 * qIntU q 9)) =
      2 * (q : R) ^ 2 * ((q : R) ^ 8 * qIntU q 9) := by
    calc (q : R) ^ 17 * (2 * (((q⁻¹ : Rˣ) : R) ^ 7 * qIntU q 9))
        = 2 * ((q : R) ^ 9 * ((q⁻¹ : Rˣ) : R) ^ 7) * ((q : R) ^ 8 * qIntU q 9) := by ring
      _ = 2 * (q : R) ^ 2 * ((q : R) ^ 8 * qIntU q 9) := by
            rw [qPow_mul_qInvPow q (by norm_num : 7 ≤ 9)]
  have h3 : (q : R) ^ 17 * ((q : R) * qHalfEven q 5 * qIntU q 7) =
      (q : R) ^ 4 * ((q : R) ^ 8 * qHalfEven q 5) * ((q : R) ^ 6 * qIntU q 7) := by ring
  have h4 : (q : R) ^ 17 * ((q : R) ^ 3 * qHalfEven q 4 * qIntU q 9) =
      (q : R) ^ 6 * ((q : R) ^ 6 * qHalfEven q 4) * ((q : R) ^ 8 * qIntU q 9) := by ring
  have hR : (q : R) ^ 17 * (qIntU q 9 * qIntU q 10) =
      ((q : R) ^ 8 * qIntU q 9) * ((q : R) ^ 9 * qIntU q 10) := by ring
  rw [mul_add, mul_add, mul_add, h1, h2, h3, h4, hR,
    qPow_mul_qIntU q (by omega : 9 - 1 ≤ 8),
    qPow_mul_qIntU q (by omega : 7 - 1 ≤ 6),
    qPow_mul_qIntU q (by omega : 10 - 1 ≤ 9),
    qPow_mul_qHalfEven q (by omega : 2 * (5 - 1) ≤ 8),
    qPow_mul_qHalfEven q (by omega : 2 * (4 - 1) ≤ 6)]
  simp only [sum_range_succ, sum_range_zero]
  ring

theorem parabolic_ind_ten_eight_lusztig_at_one :
    lusztigDeg10 (1 : ℤˣ) = 1 ∧
    lusztigDeg91 (1 : ℤˣ) = 9 ∧
    lusztigDeg82 (1 : ℤˣ) = 35 ∧
    lusztigDeg811 (1 : ℤˣ) = 36 ∧
    lusztigDeg10 (1 : ℤˣ) + 2 * lusztigDeg91 (1 : ℤˣ) +
      lusztigDeg82 (1 : ℤˣ) + lusztigDeg811 (1 : ℤˣ) = 90 := by
  unfold lusztigDeg10 lusztigDeg91 lusztigDeg82 lusztigDeg811 qHalfEven qIntU
  norm_num

end SchurWeylAndLusztigDecomposition

/-! ## §3. Division-Free `[CommRing R]` Contrast with Irreducible Specht `(6, 4)` (`#10855`) -/

section IrreducibleSpechtContrast

/-- **Division-Free Hook Defect of `S^{(6,4)}` vs `[9]_q [10]_q` (`[CommRing R]`, `0 [Field]`):**
Clearing the hook denominator `[4]_q [2]_q` of `d_q(6,4) = [10]_q [9]_q [8]_q / ([4]_q [2]_q)`
against `[9]_q [10]_q` yields `[9]_q [10]_q [4]_q ((q⁴ + q⁻⁴) - [2]_q)` over any `[CommRing R]`. -/
theorem specht_six_four_cleared_defect {R : Type*} [CommRing R] (q : Rˣ) :
    qIntU q 10 * qIntU q 9 * qIntU q 8 -
        (qIntU q 9 * qIntU q 10) * (qIntU q 4 * qIntU q 2) =
      qIntU q 9 * qIntU q 10 * qIntU q 4 *
        (((q : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 4) - qIntU q 2) := by
  rw [qIntU_eight_eq_four_mul q]
  ring

/-- Polynomial positivity factorization `q⁴ ((q⁴ + q⁻⁴) - (q + q⁻¹)) = (q⁵ - 1)(q³ - 1)` over
any `[CommRing R]`. -/
theorem qPow4_sub_qIntU2_factor {R : Type*} [CommRing R] (q : Rˣ) :
    (q : R) ^ 4 * (((q : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 4) - qIntU q 2) =
      ((q : R) ^ 5 - 1) * ((q : R) ^ 3 - 1) := by
  rw [qIntU_two, mul_sub, mul_add, mul_add, qPow_mul_qInvPow q (le_refl 4),
    Nat.sub_self, pow_zero]
  have h1 : (q : R) ^ 4 * ((q⁻¹ : Rˣ) : R) = (q : R) ^ 3 := by
    simpa using qPow_mul_qInvPow q (by norm_num : 1 ≤ 4)
  rw [h1]
  ring

/-- Positivity of `qIntU q k` for `0 < q` and `0 < k` in any strict ordered commutative ring
(`0 [Field]`). -/
theorem qIntU_pos_ordered {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : Rˣ} (hq : (0 : R) < q) {k : ℕ} (hk : 0 < k) :
    (0 : R) < qIntU q k := by
  have hqi : (0 : R) < ((q⁻¹ : Rˣ) : R) := by
    by_contra hle
    push_neg at hle
    have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le hle
    rw [Units.mul_inv] at hmul
    linarith
  unfold qIntU
  exact sum_pos (fun j _ => by positivity) ⟨0, mem_range.mpr hk⟩

/-- **Strict Ordered-Ring Obstruction (`0 [Field]`):** for `1 < q` in any strict ordered
commutative ring, the cleared hook numerator `[10]_q [9]_q [8]_q` of `S^{(6,4)}` strictly exceeds
`([9]_q [10]_q)([4]_q [2]_q)`, proving without field division that `S^{(6,4)}` never realizes
`[9]_q [10]_q` for `q > 1`, whereas `Ind_{H_8(q)}^{H_{10}(q)}(1_q)` realizes `[9]_q [10]_q`
identically by `qFactU_ten_parabolic_coset` and `parabolic_ind_ten_eight_lusztig_generic_sum`. -/
theorem specht_six_four_strict_excess {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q : Rˣ} (hq : (1 : R) < q) :
    (qIntU q 9 * qIntU q 10) * (qIntU q 4 * qIntU q 2) <
      qIntU q 10 * qIntU q 9 * qIntU q 8 := by
  have h0 : (0 : R) < q := by linarith
  have p4 := qIntU_pos_ordered h0 (k := 4) (by norm_num)
  have p9 := qIntU_pos_ordered h0 (k := 9) (by norm_num)
  have p10 := qIntU_pos_ordered h0 (k := 10) (by norm_num)
  have h5 : (0 : R) < (q : R) ^ 5 - 1 := by
    have : (1 : R) < (q : R) ^ 5 := one_lt_pow₀ hq (by norm_num)
    linarith
  have h3 : (0 : R) < (q : R) ^ 3 - 1 := by
    have : (1 : R) < (q : R) ^ 3 := one_lt_pow₀ hq (by norm_num)
    linarith
  have hdiff : (0 : R) < ((q : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 4) - qIntU q 2 := by
    by_contra hle
    push_neg at hle
    have hq4 : (0 : R) < (q : R) ^ 4 := by positivity
    have hnonpos : (q : R) ^ 4 * (((q : R) ^ 4 + ((q⁻¹ : Rˣ) : R) ^ 4) - qIntU q 2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hq4.le hle
    rw [qPow4_sub_qIntU2_factor q] at hnonpos
    have hpos : (0 : R) < ((q : R) ^ 5 - 1) * ((q : R) ^ 3 - 1) := mul_pos h5 h3
    linarith
  have hdef : (0 : R) < qIntU q 10 * qIntU q 9 * qIntU q 8 -
      (qIntU q 9 * qIntU q 10) * (qIntU q 4 * qIntU q 2) := by
    rw [specht_six_four_cleared_defect q]
    positivity
  linarith

end IrreducibleSpechtContrast

end QOU.StandardModel.AlphaEmParabolicCosetDim
