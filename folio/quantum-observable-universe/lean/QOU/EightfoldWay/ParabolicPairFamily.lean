/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.AlphaEmParabolicCosetDim

/-!
# One family for the α_EM tree and the kaon/pion core: `P_N = [N]_q [N+1]_q`

Two production rows rest on a factor of the same shape.

* The α_EM tree term is `q · [9]_q [10]_q` (`prop:em-coupling-bring-zero-mode`).
* The kaon/pion strong core is `m_K² / m_π² = [3]_q [4]_q` (`meson_qCG_3x4`).

Both are `P_N = [N]_q [N+1]_q`, at `N = 9` and `N = 3`. This file proves, over any
commutative ring `R` with a unit `q`, the facts about `P_N` that hold for **every** `N`,
so that each row's remaining premise is exactly one natural number.

1. `qIntU_succ_succ_sub` : `[N+2]_q = q^{N+1} + q^{-(N+1)} + [N]_q`.
2. `qIntU_two_mul_succ` : `[2N+2]_q = [N+1]_q · (q^{N+1} + q^{-(N+1)})`.
3. `sum_qIntU_even_eq_pairProduct` (all `N`) : `∑_{m=1}^{N} [2m]_q = [N]_q [N+1]_q`.
   This is the quantum Clebsch–Gordan count for `V_N ⊗ V_{N+1}`. The corpus had it only
   at `N = 9` (`em_carrier_product_clebsch_gordan`) and `N = 3` (`meson_qCG_3x4`).
4. `pairProduct_parabolic` (all `N`) : `[N+1]_q! = [N-1]_q! · P_N`, the index of
   `H_{N-1}(q) ⊂ H_{N+1}(q)`, and `pairProduct_sym2` : `[2]_q · dim_q Sym²_q V_N = P_N`.
5. `pairProduct_at_one` : `P_N(1) = N(N+1)`, and `pairProduct_index_injective` : the
   classical value fixes `N`.

## What this does and does not settle

It puts the two selections in one family. Inside the family, choosing `N` is the same
as choosing the integer `N(N+1)` (`90` for α_EM, `12` for the kaon/pion core). Nothing
here derives `N = 9` or `N = 3`; the 2026-11-27 audit's result that no meson label
total gives `12` stands. The relation `9 = 3²` between the two indices is **not**
claimed: no theorem in this file relates them.

No measured value, no real number and no transcendental constant appears.

-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
-- Ref: [leitner2026] prop:meson-qcg-fusion-identity
-- Ref: [kassel1995] C. Kassel, Quantum Groups, GTM 155, Springer 1995, §VII.7 (Clebsch–Gordan for U_q(sl₂))
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.ParabolicPairFamily

open Finset
open QOU.StandardModel.AlphaEmParabolicCosetDim

variable {R : Type*} [CommRing R]

/-- The pair product `P_N = [N]_q [N+1]_q`. -/
def pairProduct (q : Rˣ) (N : ℕ) : R := qIntU q N * qIntU q (N + 1)

/-- Mirror step `[n+1]_q = q^{-n} + q · [n]_q`, from `qIntU_succ` at `q⁻¹`. -/
theorem qIntU_succ' (q : Rˣ) (n : ℕ) :
    qIntU q (n + 1) = ((q⁻¹ : Rˣ) : R) ^ n + (q : R) * qIntU q n := by
  have h := qIntU_succ q⁻¹ n
  rw [qIntU_inv, qIntU_inv, inv_inv] at h
  exact h

/-- `[N+2]_q = q^{N+1} + q^{-(N+1)} + [N]_q`. -/
theorem qIntU_succ_succ_sub (q : Rˣ) (N : ℕ) :
    qIntU q (N + 2) =
      (q : R) ^ (N + 1) + ((q⁻¹ : Rˣ) : R) ^ (N + 1) + qIntU q N := by
  have h1 := qIntU_succ q (N + 1)
  have h2 := qIntU_succ' q N
  have hu : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := by rw [Units.inv_mul]
  rw [h1, h2]
  calc (q : R) ^ (N + 1) + ((q⁻¹ : Rˣ) : R) *
        (((q⁻¹ : Rˣ) : R) ^ N + (q : R) * qIntU q N)
      = (q : R) ^ (N + 1) + ((q⁻¹ : Rˣ) : R) ^ (N + 1) +
          (((q⁻¹ : Rˣ) : R) * (q : R)) * qIntU q N := by ring
    _ = _ := by rw [hu, one_mul]

/-- `[2N+2]_q = [N+1]_q · (q^{N+1} + q^{-(N+1)})`. -/
theorem qIntU_two_mul_succ (q : Rˣ) (N : ℕ) :
    qIntU q (2 * N + 2) =
      qIntU q (N + 1) * ((q : R) ^ (N + 1) + ((q⁻¹ : Rˣ) : R) ^ (N + 1)) := by
  unfold qIntU QStep.qIntSym
  rw [show 2 * N + 2 = (N + 1) + (N + 1) by omega, add_comm ((q : R) ^ (N + 1)), sum_range_add,
    mul_add, sum_mul, sum_mul]
  congr 1
  · refine sum_congr rfl fun j hj => ?_
    have hj : j < N + 1 := mem_range.mp hj
    rw [show N + 1 + (N + 1) - 1 - j = (N + 1 - 1 - j) + (N + 1) by omega, pow_add]
    ring
  · refine sum_congr rfl fun j hj => ?_
    have hj : j < N + 1 := mem_range.mp hj
    rw [show N + 1 + (N + 1) - 1 - (N + 1 + j) = N + 1 - 1 - j by omega, pow_add]
    ring

/-- **Quantum Clebsch–Gordan count for every `N`:** `∑_{m=1}^{N} [2m]_q = [N]_q [N+1]_q`. -/
theorem sum_qIntU_even_eq_pairProduct (q : Rˣ) (N : ℕ) :
    ∑ m ∈ range N, qIntU q (2 * m + 2) = pairProduct q N := by
  induction N with
  | zero => simp [pairProduct, qIntU]
  | succ n ih =>
    rw [sum_range_succ, ih, qIntU_two_mul_succ]
    unfold pairProduct
    rw [show n + 1 + 1 = n + 2 by omega, qIntU_succ_succ_sub]
    ring

/-- **Parabolic index for every `N`:** `[N+2]_q! = [N]_q! · P_{N+1}`, the index of
`H_N(q) ⊂ H_{N+2}(q)`. -/
theorem pairProduct_parabolic (q : Rˣ) (N : ℕ) :
    qFactU q (N + 2) = qFactU q N * pairProduct q (N + 1) :=
  qFactU_succ_succ q N

/-- `[2]_q · dim_q Sym²_q V_N = P_N` for every `N`. -/
theorem pairProduct_sym2 (q : Rˣ) (N : ℕ) :
    qIntU q 2 * qSym2Dim q N = pairProduct q N :=
  two_mul_qSym2Dim q N

/-- Classical value `P_N(1) = N(N+1)`. -/
theorem pairProduct_at_one (N : ℕ) :
    pairProduct (1 : Rˣ) N = ((N * (N + 1) : ℕ) : R) := by
  simp [pairProduct, Nat.cast_mul]

/-- The classical value fixes the index: `N(N+1) = M(M+1)` forces `N = M`. -/
theorem pairProduct_index_injective {N M : ℕ} (h : N * (N + 1) = M * (M + 1)) : N = M := by
  rcases lt_trichotomy N M with hlt | heq | hgt
  · exfalso
    have : N * (N + 1) < M * (M + 1) := Nat.mul_lt_mul'' hlt (by omega)
    omega
  · exact heq
  · exfalso
    have : M * (M + 1) < N * (N + 1) := Nat.mul_lt_mul'' hgt (by omega)
    omega

/-- In characteristic zero, equal classical values of `P_N` and `P_M` force `N = M`. -/
theorem pairProduct_at_one_injective [CharZero R] {N M : ℕ}
    (h : pairProduct (1 : Rˣ) N = pairProduct (1 : Rˣ) M) : N = M := by
  rw [pairProduct_at_one, pairProduct_at_one, Nat.cast_inj] at h
  exact pairProduct_index_injective h

/-- The α_EM tree factor is `P_9`: `[9]_q [10]_q = ∑_{m=1}^{9} [2m]_q`, value `90` at `q = 1`. -/
theorem alphaEm_tree_is_P9 (q : Rˣ) :
    qIntU q 9 * qIntU q 10 = ∑ m ∈ range 9, qIntU q (2 * m + 2) ∧
    pairProduct (1 : Rˣ) 9 = (90 : R) := by
  refine ⟨(sum_qIntU_even_eq_pairProduct q 9).symm, ?_⟩
  rw [pairProduct_at_one]
  norm_num

/-- The kaon/pion core is `P_3`: `[3]_q [4]_q = [2]_q + [4]_q + [6]_q`, value `12` at `q = 1`. -/
theorem mesonCore_is_P3 (q : Rˣ) :
    qIntU q 3 * qIntU q 4 = qIntU q 2 + qIntU q 4 + qIntU q 6 ∧
    pairProduct (1 : Rˣ) 3 = (12 : R) := by
  refine ⟨?_, ?_⟩
  · have h := (sum_qIntU_even_eq_pairProduct q 3).symm
    simp only [pairProduct, sum_range_succ, sum_range_zero, zero_add] at h
    rw [h]
  · rw [pairProduct_at_one]
    norm_num

/-- The two rows are distinct members of the family: `P_3 ≠ P_9` classically (`12 ≠ 90`). -/
theorem mesonCore_ne_alphaEm_tree [CharZero R] :
    pairProduct (1 : Rˣ) 3 ≠ pairProduct (1 : Rˣ) 9 := by
  intro h
  exact absurd (pairProduct_at_one_injective (R := R) h) (by norm_num)

/-- **The parabolic pair family `P_N = [N]_q [N+1]_q`, all items**, over a commutative ring `R`
and a unit `q`:
(1) `P_N` is the sum of the first `N` even `q`-integers;
(2) `[N+2]_q! = [N]_q! P_{N+1}` and `[2]_q dim_q Sym² V_N = P_N`;
(3) `P_N = N(N+1)` at `q = 1`, and the index is determined by this number, also in a ring of
characteristic zero;
(4) the two members `P_9` and `P_3`, with their values `90` and `12` at `q = 1`, which differ in
characteristic zero. -/
theorem parabolic_pair_family (q : Rˣ) :
    (∀ N : ℕ, ∑ m ∈ range N, qIntU q (2 * (m + 1)) = qIntU q N * qIntU q (N + 1)) ∧
    ((∀ N : ℕ, qFactU q (N + 2) = qFactU q N * (qIntU q (N + 1) * qIntU q (N + 2))) ∧
      (∀ N : ℕ, qIntU q 2 * qSym2Dim q N = qIntU q N * qIntU q (N + 1))) ∧
    ((∀ N : ℕ, qIntU (1 : Rˣ) N * qIntU (1 : Rˣ) (N + 1) = ((N * (N + 1) : ℕ) : R)) ∧
      (∀ N M : ℕ, N * (N + 1) = M * (M + 1) → N = M) ∧
      (∀ [CharZero R], ∀ N M : ℕ, qIntU (1 : Rˣ) N * qIntU (1 : Rˣ) (N + 1) =
        qIntU (1 : Rˣ) M * qIntU (1 : Rˣ) (M + 1) → N = M)) ∧
    ((qIntU q 9 * qIntU q 10 = ∑ m ∈ range 9, qIntU q (2 * (m + 1)) ∧
        qIntU (1 : Rˣ) 9 * qIntU (1 : Rˣ) 10 = (90 : R)) ∧
      (qIntU q 3 * qIntU q 4 = qIntU q 2 + qIntU q 4 + qIntU q 6 ∧
        qIntU (1 : Rˣ) 3 * qIntU (1 : Rˣ) 4 = (12 : R)) ∧
      (∀ [CharZero R], qIntU (1 : Rˣ) 3 * qIntU (1 : Rˣ) 4 ≠
        qIntU (1 : Rˣ) 9 * qIntU (1 : Rˣ) 10)) :=
  ⟨sum_qIntU_even_eq_pairProduct q, ⟨pairProduct_parabolic q, pairProduct_sym2 q⟩,
    ⟨pairProduct_at_one, fun _ _ h => pairProduct_index_injective h,
      fun _ _ h => pairProduct_at_one_injective h⟩,
    alphaEm_tree_is_P9 q, mesonCore_is_P3 q, mesonCore_ne_alphaEm_tree⟩

end QOU.EightfoldWay.ParabolicPairFamily
