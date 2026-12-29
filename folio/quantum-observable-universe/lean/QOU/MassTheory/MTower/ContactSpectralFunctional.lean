import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Data.Matrix.Block
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Construction B: the slot spectral functional on the nucleon contact graph (algebraic core)

Algebraic & ordered-ring core (§7c / `qou-dk7p`, owner ruling 2026-11-27: rings, never fields;
division is `Ring.inverse` with the divisors assumed units) of `QOU/MassTheory/MTower/ContactSpectralFunctional.lean`
(bean `qou-mx0b`, Construction B).

* **B1 (`det_level_blockDiag`):** `det(1 + ε (A ⊕ D)) = det(1 + εA) · det(1 + εD)` over any `[CommRing R]`.
* **B2 (`det_complete`, `det_level_complete`):** `det(a·1 − e·J) = aⁿ (a − (n+1) e)` over any `[CommRing K]` (`a` a unit).
* **B3 polynomial sub-pairwise inequalities (`triangle_poly_sub_pairwise`, `tetra_poly_sub_pairwise`,
  `four_body_poly_pos`):** over any strict ordered commutative ring (`0 < z`),
  `(1 + 3z)² < (1 + 2z)³`, `(1 + 4z)³ < (1 + 2z)⁶`, and `(1 + 3z)⁸ < (1 + 4z)³ (1 + 2z)⁶`.
* **Slot couplings (`slotEps`, `slotZ`, `slotEps_pos`, `slotZ_pos`, `slotZ_le`):** over any
  strict ordered commutative ring (`1 < q`, with `q` and `1 + ε_m s` units).

The `Real.log` and `tsum` theorems live behind the boundary in
`QOU/Transcendental/MassTheory/MTower/ContactSpectralFunctionalReal.lean`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ContactSpectralFunctional

open Matrix

/-! ### B1 — additivity over unlinked pieces (`[CommRing R]`) -/

theorem det_level_blockDiag {R : Type*} [CommRing R] {m n : Type*}
    [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (ε : R) (A : Matrix m m R) (D : Matrix n n R) :
    det (1 + ε • fromBlocks A 0 0 D) = det (1 + ε • A) * det (1 + ε • D) := by
  rw [fromBlocks_smul, ← fromBlocks_one, fromBlocks_add]
  simp only [smul_zero, add_zero]
  exact det_fromBlocks_zero₂₁ _ _ _

/-! ### B2 — the complete contact graph (`[CommRing K]`) -/

/-- `det(a·1 − e·J) = aⁿ (a − (n+1) e)` on `n + 1` vertices over any `[CommRing K]`, `a` a
unit. -/
theorem det_complete {K : Type*} [CommRing K] (n : ℕ) (a e : K) (ha : IsUnit a) :
    det (a • (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) K) - e • of (fun _ _ => (1 : K))) =
      a ^ n * (a - (n + 1) * e) := by
  have ea : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel _ ha
  have hM : a • (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) K) - e • of (fun _ _ => (1 : K)) =
      a • (1 + replicateCol Unit (fun _ => -e * Ring.inverse a) *
        replicateRow Unit (fun _ => (1 : K))) := by
    ext i j
    simp only [sub_apply (A := _), smul_apply (m := _), add_apply (A := _), mul_apply, replicateCol_apply,
      replicateRow_apply, of_apply, smul_eq_mul, Finset.univ_unique, Finset.sum_singleton]
    linear_combination e * ea
  rw [hM, det_smul, det_one_add_replicateCol_mul_replicateRow, Fintype.card_fin]
  simp only [dotProduct, one_mul, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  push_cast
  linear_combination -((n : K) + 1) * e * a ^ n * ea

/-- One slot level on `K_{n+1}`: `det(1 + ε L) = (1 + ε(s + (n+1)c))ⁿ (1 + εs)`. -/
theorem det_level_complete {K : Type*} [CommRing K] (n : ℕ) (ε s c : K)
    (hb : IsUnit (1 + ε * (s + (n + 1) * c))) :
    det ((1 + ε * (s + (n + 1) * c)) • (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) K) -
        (ε * c) • of (fun _ _ => (1 : K))) =
      (1 + ε * (s + (n + 1) * c)) ^ n * (1 + ε * s) := by
  rw [det_complete n _ _ hb]
  ring

/-! ### B3 — multiplicative polynomial inequalities (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`) -/

section OrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem triangle_poly_sub_pairwise {z : R} (hz : 0 < z) :
    (1 + 3 * z) ^ 2 < (1 + 2 * z) ^ 3 := by
  have key : (1 + 2 * z) ^ 3 - (1 + 3 * z) ^ 2 = z ^ 2 * (3 + 8 * z) := by ring
  have hpos : 0 < z ^ 2 * (3 + 8 * z) := by positivity
  linarith

theorem tetra_poly_sub_pairwise {z : R} (hz : 0 < z) :
    1 + 4 * z < (1 + 2 * z) ^ 2 := by
  have key : (1 + 2 * z) ^ 2 - (1 + 4 * z) = 4 * z ^ 2 := by ring
  have hpos : 0 < 4 * z ^ 2 := by positivity
  linarith

theorem four_body_poly_pos {z : R} (hz : 0 < z) :
    (1 + 3 * z) ^ 8 < (1 + 4 * z) ^ 3 * (1 + 2 * z) ^ 6 := by
  have key : (1 + 4 * z) ^ 3 * (1 + 2 * z) ^ 6 - (1 + 3 * z) ^ 8 =
      z ^ 3 * (8 + 138 * z + 984 * z ^ 2 + 3716 * z ^ 3 + 7848 * z ^ 4 + 8799 * z ^ 5 +
        4096 * z ^ 6) := by ring
  have hpos : 0 < z ^ 3 * (8 + 138 * z + 984 * z ^ 2 + 3716 * z ^ 3 + 7848 * z ^ 4 +
      8799 * z ^ 5 + 4096 * z ^ 6) := by positivity
  linarith

end OrderedRing

/-! ### Per-level couplings (`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`) -/

section OrderedRingCouplings

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The slot level `ε_m = q^{−(2m+1)}`. -/
noncomputable def slotEps (q : K) (m : ℕ) : K := Ring.inverse q ^ (2 * m + 1)

/-- The per-level coupling `z_m = ε_m c/(1 + ε_m s)`. -/
noncomputable def slotZ (q s c : K) (m : ℕ) : K :=
  slotEps q m * c * Ring.inverse (1 + slotEps q m * s)

/-- In a strict ordered ring the inverse of a positive unit is positive. -/
theorem inverse_pos_of_isUnit {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hu
  by_contra hn; push_neg at hn; nlinarith

theorem slotEps_pos {q : K} (hq : 1 < q) (hu : IsUnit q) (m : ℕ) : 0 < slotEps q m := by
  unfold slotEps
  have : 0 < Ring.inverse q := inverse_pos_of_isUnit (by linarith) hu
  positivity

theorem slotZ_pos {q s c : K} (hq : 1 < q) (hu : IsUnit q) (hs : 0 ≤ s) (hc : 0 < c) (m : ℕ)
    (hd : IsUnit (1 + slotEps q m * s)) : 0 < slotZ q s c m := by
  have he := slotEps_pos hq hu m
  have hi := inverse_pos_of_isUnit (by positivity : (0 : K) < 1 + slotEps q m * s) hd
  unfold slotZ
  positivity

theorem slotZ_le {q s c : K} (hq : 1 < q) (hu : IsUnit q) (hs : 0 ≤ s) (hc : 0 ≤ c) (m : ℕ)
    (hd : IsUnit (1 + slotEps q m * s)) : slotZ q s c m ≤ c * slotEps q m := by
  have he := slotEps_pos hq hu m
  have hi := inverse_pos_of_isUnit (by positivity : (0 : K) < 1 + slotEps q m * s) hd
  have ed : (1 + slotEps q m * s) * Ring.inverse (1 + slotEps q m * s) = 1 :=
    Ring.mul_inverse_cancel _ hd
  unfold slotZ
  have key := mul_le_mul_of_nonneg_left
    (by nlinarith [mul_nonneg he.le hs] : (1 : K) ≤ 1 + slotEps q m * s)
    (mul_nonneg (mul_nonneg he.le hc) hi.le)
  linear_combination key + slotEps q m * c * ed

end OrderedRingCouplings

end QOU.MassTheory.MTower.ContactSpectralFunctional
