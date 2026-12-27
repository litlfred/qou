import CompactQuantumMetrics.OqMatQdet
import QOU.StandardModel.NucleonCovariantAxial
import MathlibExt.TensorChannelLegs

/-!
# `QOU.StandardModel.StrandFrameSpin`: the second leg of the frame coaction as a spin

The frame coaction of a strand `V` has matrix coefficients `x i j` in the function algebra. The leg
`i` carries isospin. This file studies the leg `j`, over any commutative ring.

The two general statements below are in `MathlibExt/TensorChannelLegs.lean`.

**Backwards.** Let `S` be an extra factor of a strand and let `v` be fixed by the exchange
"`σ` on isospin, `s` on `S`". Then on the part of `v` in the channel `σ = a`, the map `s` acts by
`a⁻¹` (`TensorProduct.channel_inverse`). So if `v` meets both channels `q` and `-q⁻¹`, `s` has both eigenvalues
`q⁻¹` and `-q`; a factor of rank one, where `s` is a scalar, forces `[2] = 0` (`TensorProduct.rank_one_excluded`).

**Forwards.** The product of the function algebra already has this exchange: crossing the isospin
legs of two coefficients equals crossing their second legs (`cross_isospin_eq_cross_spin`, the FRT
relation). So a product of three coefficients kills the two mixed channels of the doublet block
(`read_uw`, `read_wu`) and sends both others to one element, `qdet * x 1 1` (`read_uu`, `read_ww`).
The nucleon `u ⊗ u + [3] w ⊗ w` goes to `2 q [2] [3] • qdet * x 1 1` (`read_nucleon`): isospin one
half and second leg one half. On the whole block the product is the pairing with that nucleon
(`read_block_eq_form`).

**Independence.** Operators acting through the two legs commute (`Coalgebra.legs_commute`). The central element
`-1` acts by `-1` on each generator and on `qdet * x i j` (`neg_one_x`, `neg_one_qdet_mul`).

That the second leg is ordinary spin is a reading. It is not proved here.
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrandFrameSpin

open QOU.AlgebraicSubstrate.OqMat QOU.StandardModel.NucleonCovariantAxial

variable {R : Type*} [CommRing R]

section Forwards

variable {q : Rˣ}

/-- The crossing on `Rⁿ ⊗ Rⁿ` (eigenvalues `q`, `-q⁻¹`), as a matrix. -/
def cross (q : Rˣ) {n : ℕ} (i k a b : Fin n) : R :=
  if i = k then (if a = i ∧ b = k then (q : R) else 0)
  else (if a = k ∧ b = i then 1 else 0) + if i < k ∧ a = i ∧ b = k then skein q else 0

/-- Crossing the isospin legs `i, k` of `x i j * x k l`, written out. -/
theorem sum_cross_left {n : ℕ} (i k : Fin n) {B : Type*} [Ring B] [Algebra R B]
    (f : Fin n → Fin n → B) :
    ∑ a, ∑ b, cross q i k a b • f a b =
      if i = k then (q : R) • f i k else f k i + if i < k then skein q • f i k else 0 := by
  by_cases h : i = k
  · subst h
    simp [cross, ite_and, ite_smul, Finset.sum_ite_eq']
  · by_cases h' : i < k <;>
      simp [cross, h, h', ite_and, ite_smul, add_smul, Finset.sum_add_distrib, Finset.sum_ite_eq']

/-- **The exchange comes with the product.** Crossing the isospin legs of two matrix coefficients
equals crossing their second legs. -/
theorem cross_isospin_eq_cross_spin {n : ℕ} (i k j l : Fin n) :
    ∑ a, ∑ b, cross q i k a b • (x R q n a j * x R q n b l) =
      ∑ a, ∑ b, cross q j l a b • (x R q n i a * x R q n k b) := by
  have e := q.inv_mul
  rw [sum_cross_left, sum_cross_left]
  rcases lt_trichotomy i k with h | h | h <;> rcases lt_trichotomy j l with h' | h' | h'
  · simp only [h.ne, h'.ne, h, h', if_true, if_false]
    rw [x_anti h h']
  · subst h'
    simp only [h.ne, h, if_true, if_false]
    rw [x_col h]
    simp only [skein]
    match_scalars
    linear_combination -e
  · simp only [h.ne, h'.ne', h, h'.not_gt, if_true, if_false, add_zero]
    rw [x_diag h h', skein]
  · subst h
    simp only [h'.ne, h', if_true, if_false]
    rw [x_row h']
    simp only [skein]
    match_scalars
    linear_combination e
  · subst h; subst h'; simp
  · subst h
    simp only [h'.ne', h'.not_gt, if_true, if_false, add_zero]
    rw [x_row h']
  · simp only [h.ne', h.not_gt, h'.ne, h', if_true, if_false, add_zero]
    rw [x_diag h h', x_anti h h', skein]
  · subst h'
    simp only [h.ne', h.not_gt, if_true, if_false, add_zero]
    rw [x_col h]
  · simp only [h.ne', h.not_gt, h'.ne', h'.not_gt, if_false, add_zero]
    rw [x_anti h h']

/-- The label of strand `k` when strand `s` carries the lowered label. -/
def label (s k : Fin 3) : Fin 2 := if s = k then 0 else 1

/-- A vector of the block (second leg ⊗ isospin), read in the algebra by multiplying the three
matrix coefficients in order. -/
noncomputable def read (P : Fin 3 → Fin 3 → R) : OqMat R q 2 :=
  ∑ s, ∑ t, P s t • (x R q 2 (label t 0) (label s 0) * x R q 2 (label t 1) (label s 1) *
    x R q 2 (label t 2) (label s 2))

section Words

local notation "a" => x R q 2 0 0
local notation "b" => x R q 2 0 1
local notation "c" => x R q 2 1 0
local notation "d" => x R q 2 1 1

theorem db : d * b = ((q⁻¹ : Rˣ) : R) • (b * d) := by
  rw [x_col (i := 0) (k := 1) (j := 1) (by decide), smul_smul, q.inv_mul, one_smul]
theorem dc : d * c = ((q⁻¹ : Rˣ) : R) • (c * d) := by
  rw [x_row (i := 1) (j := 0) (l := 1) (by decide), smul_smul, q.inv_mul, one_smul]
theorem cb : c * b = b * c := (x_anti (i := 0) (k := 1) (j := 1) (l := 0) (by decide) (by decide)).symm
theorem da : d * a = a * d - skein q • (b * c) := by
  rw [x_diag (i := 0) (k := 1) (j := 0) (l := 1) (by decide) (by decide), skein]; abel

theorem bdc : b * d * c = ((q⁻¹ : Rˣ) : R) • (b * c * d) := by
  rw [mul_assoc, dc, mul_smul_comm, mul_assoc]
theorem cdb : c * d * b = ((q⁻¹ : Rˣ) : R) • (b * c * d) := by
  rw [mul_assoc, db, mul_smul_comm, ← mul_assoc, cb]
theorem dad : d * a * d = a * d * d - skein q • (b * c * d) := by
  rw [da, sub_mul, smul_mul_assoc]
theorem dbc : d * b * c = ((q⁻¹ : Rˣ) : R) ^ 2 • (b * c * d) := by
  rw [db, smul_mul_assoc, bdc, smul_smul, sq]
theorem dcb : d * c * b = ((q⁻¹ : Rˣ) : R) ^ 2 • (b * c * d) := by
  rw [mul_assoc, cb, ← mul_assoc, dbc]
theorem dda : d * d * a =
    a * d * d - (skein q * (1 + ((q⁻¹ : Rˣ) : R) ^ 2)) • (b * c * d) := by
  rw [mul_assoc, da, mul_sub, ← mul_assoc, dad, mul_smul_comm, ← mul_assoc, dbc]
  module

/-- `read` in the ordered words `a d d` and `b c d`. -/
theorem read_eq (P : Fin 3 → Fin 3 → R) : read (q := q) P =
    (P 0 0 + P 1 1 + P 2 2) • (a * d * d) +
      (P 0 1 + P 1 0 + ((q⁻¹ : Rˣ) : R) * (P 0 2 + P 2 0) + ((q⁻¹ : Rˣ) : R) ^ 2 * (P 1 2 + P 2 1)
        - skein q * P 1 1 - skein q * (1 + ((q⁻¹ : Rˣ) : R) ^ 2) * P 2 2) • (b * c * d) := by
  simp only [read, Fin.sum_univ_three, label, Fin.isValue, reduceIte, Fin.reduceEq]
  rw [cb, bdc, cdb, dad, dbc, dcb, dda]
  module

theorem qdet_mul_d : qdet2 (R := R) q * d = a * d * d - (q : R) • (b * c * d) := by
  rw [qdet2, sub_mul, smul_mul_assoc]

/-- The mixed channel vanishes. -/
theorem read_uw : read (q := q) (fun s t => uVec q s * wVec q t) = 0 := by
  have e := q.mul_inv
  rw [read_eq]
  match_scalars <;> simp only [uVec, wVec, two, skein] <;> grind

/-- The other mixed channel vanishes. -/
theorem read_wu : read (q := q) (fun s t => wVec q s * uVec q t) = 0 := by
  have e := q.mul_inv
  rw [read_eq]
  match_scalars <;> simp only [uVec, wVec, two, skein] <;> grind

/-- The `u ⊗ u` channel. -/
theorem read_uu : read (q := q) (fun s t => uVec q s * uVec q t) =
    ((q : R) * two q * three q) • (qdet2 q * d) := by
  have e := q.mul_inv
  rw [read_eq, qdet_mul_d]
  match_scalars <;> simp only [uVec, two, three, skein] <;> grind

/-- The `w ⊗ w` channel. -/
theorem read_ww : read (q := q) (fun s t => wVec q s * wVec q t) =
    ((q : R) * two q) • (qdet2 q * d) := by
  have e := q.mul_inv
  rw [read_eq, qdet_mul_d]
  match_scalars <;> simp only [wVec, two, skein] <;> grind

/-- **The nucleon in the function algebra.** -/
theorem read_nucleon : read (q := q) (nucleon q) =
    (2 * (q : R) * two q * three q) • (qdet2 q * d) := by
  have h : read (q := q) (nucleon q) = read (q := q) (fun s t => uVec q s * uVec q t) +
      three q • read (q := q) (fun s t => wVec q s * wVec q t) := by
    simp only [read_eq, nucleon, block]
    module
  rw [h, read_uu, read_ww]
  module

/-- `read` on the whole doublet block. -/
theorem read_block (x' y' z' t' : R) : read (q := q) (block q x' y' z' t') =
    ((q : R) * two q * (three q * x' + t')) • (qdet2 q * d) := by
  have h : read (q := q) (block q x' y' z' t') =
      x' • read (q := q) (fun s t => uVec q s * uVec q t) +
      y' • read (q := q) (fun s t => uVec q s * wVec q t) +
      z' • read (q := q) (fun s t => wVec q s * uVec q t) +
      t' • read (q := q) (fun s t => wVec q s * wVec q t) := by
    simp only [read_eq, block]
    module
  rw [h, read_uu, read_uw, read_wu, read_ww]
  module

/-- **The product reads the block against the nucleon.** Up to the factor `q [2] [3]`, `read` is the
pairing with the mirror-fixed nucleon state, times one fixed element. -/
theorem read_block_eq_form (x' y' z' t' : R) :
    ((q : R) * two q * three q) • read (q := q) (block q x' y' z' t') =
      form (nucleon q) (block q x' y' z' t') • (qdet2 q * d) := by
  have e := q.mul_inv
  rw [read_block, smul_smul]
  congr 1
  simp only [form, nucleon, block, uVec, wVec, two, three, Fin.sum_univ_three]
  grind

end Words

/-- The algebra map `x i j ↦ -x i j`: the central element `-1`, acting through either leg. -/
noncomputable def negOne (q : Rˣ) (n : ℕ) : OqMat R q n →ₐ[R] OqMat R q n :=
  lift (fun i j => -x R q n i j)
    { row := fun h => by simp only [neg_mul_neg]; exact x_row h
      col := fun h => by simp only [neg_mul_neg]; exact x_col h
      anti := fun h h' => by simp only [neg_mul_neg]; exact x_anti h h'
      diag := fun h h' => by simp only [neg_mul_neg]; exact x_diag h h' }

theorem neg_one_x {n : ℕ} (i j : Fin n) : negOne q n (x R q n i j) = -x R q n i j := lift_x _ _ i j

/-- `-1` acts by `-1` on the nucleon multiplet `qdet * x i j`, so both of its legs are half-integer. -/
theorem neg_one_qdet_mul (i j : Fin 2) :
    negOne q 2 (qdet2 q * x R q 2 i j) = -(qdet2 q * x R q 2 i j) := by
  simp [qdet2, neg_one_x]

end Forwards

end QOU.StandardModel.StrandFrameSpin

#print axioms QOU.StandardModel.StrandFrameSpin.cross_isospin_eq_cross_spin
#print axioms QOU.StandardModel.StrandFrameSpin.read_nucleon
#print axioms QOU.StandardModel.StrandFrameSpin.read_block_eq_form
#print axioms QOU.StandardModel.StrandFrameSpin.neg_one_qdet_mul
