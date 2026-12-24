/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Basis
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Dual basis, handle element and genus sums of a weighted block trace

Let `A = ∏_i M_{d_i}(R)` over a commutative ring `R`, with the weighted trace
`τ(x) = Σ_i c_i · tr(x_i)`, where every weight `c_i` is a **unit** of `R`. This file
computes the Frobenius-algebra data of `(A, τ)`:

* `wTr_unit_mul_dualUnit_same`, `wTr_unit_mul_dualUnit_ne`: the matrix units `E^i_{ab}` and
  `E^{i∨}_{ab} := c_i⁻¹ E^i_{ba}` are dual bases for `τ(xy)`;
* `handle_eq`: the **handle element** `h = Σ_{i,a,b} E^i_{ab} E^{i∨}_{ab}` (the image of the
  Casimir under multiplication) is `h_i = d_i c_i⁻¹ · 1` on block `i`. So the Schur element
  of block `i` is `c_i⁻¹`, and `h_i = d_i s_i` (Geck–Pfeiffer, Thm 7.2.6 shape);
* `handle_mul_comm`: `h` is central;
* `isUnit_handle`: `h` is a unit as soon as every `d_i` is a unit of `R`. A Frobenius algebra
  with invertible handle element is separable (special after rescaling the form);
* `wTr_handle_pow`: `τ(h^g) = Σ_i c_i d_i (d_i c_i⁻¹)^g`. In the 2D open TQFT of `(A, τ)`
  this is the genus-`g` amplitude: `g = 0` is `τ(1)`, `g = 1` is `Σ d_i² = dim A`.

Everything is over a commutative ring with the weights as units, so no field is needed
(AGENTS.md §7c). Over a field, `wTr` is `MathlibExt.weightedTrace` and `unit` is
`MathlibExt.blockUnit`, definitionally.

Ref: [geckpfeiffer2000] §7.1–7.2 (symmetrizing traces, dual bases, Schur elements);
[kock2004] §2.3 (Frobenius algebras, handle element, genus).
-/

namespace MathlibExt.WeightedTraceCasimir

open Matrix

variable {R : Type*} [CommRing R]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {J : ι → Type*} [∀ i, Fintype (J i)] [∀ i, DecidableEq (J i)]

/-- The weighted block trace `Σ_i c_i tr(x_i)`. -/
def wTr (c : ι → R) (x : ∀ i, Matrix (J i) (J i) R) : R :=
  ∑ i, c i * (x i).trace

/-- The matrix unit `E^i_{ab}` of block `i`. -/
def unit (i : ι) (a b : J i) : ∀ j, Matrix (J j) (J j) R :=
  Pi.single i (Matrix.single a b (1 : R))

/-- The dual matrix unit `E^{i∨}_{ab} = c_i⁻¹ E^i_{ba}`. -/
def dualUnit (c : ι → Rˣ) (i : ι) (a b : J i) : ∀ j, Matrix (J j) (J j) R :=
  Pi.single i (Matrix.single b a ((↑(c i)⁻¹ : Rˣ) : R))

omit [∀ i, DecidableEq (J i)] in
/-- The weighted trace of a single-block element. -/
theorem wTr_single (c : ι → R) (i : ι) (M : Matrix (J i) (J i) R) :
    wTr (J := J) c (Pi.single i M) = c i * M.trace := by
  rw [wTr, Finset.sum_eq_single i]
  · rw [Pi.single_eq_same]
  · intro j _ hji
    rw [Pi.single_eq_of_ne hji, Matrix.trace_zero, mul_zero]
  · intro h; exact absurd (Finset.mem_univ i) h

omit [Fintype ι] in
theorem unit_mul_dualUnit_same (c : ι → Rˣ) (i : ι) (a b a' b' : J i) :
    unit (R := R) i a b * dualUnit c i a' b'
      = Pi.single i (Matrix.single a b (1 : R) * Matrix.single b' a' ((↑(c i)⁻¹ : Rˣ) : R)) := by
  rw [unit, dualUnit, ← Pi.single_mul]

omit [Fintype ι] in
theorem unit_mul_dualUnit_ne (c : ι → Rˣ) {i i' : ι} (h : i ≠ i') (a b : J i) (a' b' : J i') :
    unit (R := R) i a b * dualUnit c i' a' b' = 0 := by
  funext j
  rw [Pi.mul_apply, Pi.zero_apply, unit, dualUnit]
  rcases eq_or_ne j i with rfl | hji
  · rw [Pi.single_eq_of_ne h, mul_zero]
  · rw [Pi.single_eq_of_ne hji, zero_mul]

/-- **Dual bases, same block**: `τ(E^i_{ab} E^{i∨}_{a'b'}) = δ_{aa'} δ_{bb'}`. -/
theorem wTr_unit_mul_dualUnit_same (c : ι → Rˣ) (i : ι) (a b a' b' : J i) :
    wTr (fun j => (c j : R)) (unit i a b * dualUnit c i a' b')
      = if a = a' ∧ b = b' then 1 else 0 := by
  rw [unit_mul_dualUnit_same, wTr_single]
  rcases eq_or_ne b b' with rfl | hb
  · rw [Matrix.single_mul_single_same, one_mul]
    rcases eq_or_ne a a' with rfl | ha
    · simp
    · rw [Matrix.trace_single_eq_of_ne _ _ _ ha]; simp [ha]
  · rw [Matrix.single_mul_single_of_ne (h := hb), Matrix.trace_zero]; simp [hb]

/-- **Dual bases, different blocks**: the pairing is zero. -/
theorem wTr_unit_mul_dualUnit_ne (c : ι → Rˣ) {i i' : ι} (h : i ≠ i') (a b : J i)
    (a' b' : J i') :
    wTr (fun j => (c j : R)) (unit i a b * dualUnit c i' a' b') = 0 := by
  rw [unit_mul_dualUnit_ne c h, wTr]
  simp

/-- **The handle element** `h = Σ_{i,a,b} E^i_{ab} E^{i∨}_{ab}`. -/
def handle (c : ι → Rˣ) : ∀ j, Matrix (J j) (J j) R :=
  ∑ i, ∑ a : J i, ∑ b : J i, unit i a b * dualUnit c i a b

omit [Fintype ι] [DecidableEq ι] in
theorem sum_single_diag_eq (j : ι) (u : R) :
    ∑ a : J j, (Matrix.single a a u : Matrix (J j) (J j) R) = u • (1 : Matrix (J j) (J j) R) := by
  ext x y
  rw [Matrix.sum_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
  rcases eq_or_ne x y with rfl | hxy
  · rw [Finset.sum_eq_single x, Matrix.single_apply_same, if_pos rfl, mul_one]
    · intro b _ hb
      simp [Matrix.single, hb]
    · intro h; exact absurd (Finset.mem_univ x) h
  · rw [if_neg hxy, mul_zero]
    refine Finset.sum_eq_zero fun a _ => ?_
    rcases eq_or_ne a x with rfl | hax
    · simp [Matrix.single, hxy]
    · simp [Matrix.single, hax]

/-- **The handle element is `d_i c_i⁻¹` on block `i`.** -/
theorem handle_eq (c : ι → Rˣ) :
    handle (J := J) c
      = fun j => ((Fintype.card (J j) : R) * ((↑(c j)⁻¹ : Rˣ) : R)) • (1 : Matrix (J j) (J j) R) := by
  have hterm : ∀ (i : ι) (a b : J i), unit (R := R) i a b * dualUnit c i a b
      = Pi.single i (Matrix.single a a ((↑(c i)⁻¹ : Rˣ) : R)) := by
    intro i a b
    rw [unit_mul_dualUnit_same, Matrix.single_mul_single_same, one_mul]
  funext j
  rw [handle]
  simp only [Finset.sum_apply, hterm]
  rw [Finset.sum_eq_single j]
  · simp only [Pi.single_eq_same, Finset.sum_const, Finset.card_univ]
    rw [← Finset.smul_sum, sum_single_diag_eq, ← Nat.cast_smul_eq_nsmul R, smul_smul]
  · intro i _ hij
    simp [Pi.single_eq_of_ne' hij]
  · intro h; exact absurd (Finset.mem_univ j) h

/-- **The handle element is central.** -/
theorem handle_mul_comm (c : ι → Rˣ) (x : ∀ j, Matrix (J j) (J j) R) :
    handle c * x = x * handle c := by
  rw [handle_eq]
  funext j
  simp only [Pi.mul_apply, smul_mul_assoc, one_mul, mul_smul_comm, mul_one]

/-- **The handle element is a unit when every block size is a unit of `R`.** Then the
Frobenius algebra `(A, τ)` is separable. Over a field of characteristic zero every
`d_i ≥ 1` is a unit. -/
theorem isUnit_handle (c : ι → Rˣ) (hd : ∀ j, IsUnit (Fintype.card (J j) : R)) :
    IsUnit (handle (J := J) c) := by
  rw [handle_eq]
  have hr : ∀ j, IsUnit ((Fintype.card (J j) : R) * ((↑(c j)⁻¹ : Rˣ) : R)) := fun j =>
    (hd j).mul (Units.isUnit _)
  refine isUnit_iff_exists.mpr ⟨fun j => (((hr j).unit⁻¹ : Rˣ) : R) • (1 : Matrix (J j) (J j) R),
    ?_, ?_⟩
  · funext j
    rw [Pi.mul_apply, Pi.one_apply, smul_mul_smul_comm, one_mul, IsUnit.mul_val_inv, one_smul]
  · funext j
    rw [Pi.mul_apply, Pi.one_apply, smul_mul_smul_comm, one_mul, IsUnit.val_inv_mul, one_smul]

/-- **The handle element to the power `g`.** -/
theorem handle_pow (c : ι → Rˣ) (g : ℕ) :
    handle (J := J) c ^ g
      = fun j => ((Fintype.card (J j) : R) * ((↑(c j)⁻¹ : Rˣ) : R)) ^ g
          • (1 : Matrix (J j) (J j) R) := by
  rw [handle_eq]
  funext j
  rw [Pi.pow_apply, smul_pow, one_pow]

/-- **Genus-`g` sum**: `τ(h^g) = Σ_i c_i d_i (d_i c_i⁻¹)^g`. At `g = 0` it is `τ(1)`; at
`g = 1` it is `Σ_i d_i²`. -/
theorem wTr_handle_pow (c : ι → Rˣ) (g : ℕ) :
    wTr (fun j => (c j : R)) (handle (J := J) c ^ g)
      = ∑ i, (c i : R) * (Fintype.card (J i) : R)
          * ((Fintype.card (J i) : R) * ((↑(c i)⁻¹ : Rˣ) : R)) ^ g := by
  rw [handle_pow, wTr]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Matrix.trace_smul, Matrix.trace_one, smul_eq_mul]
  ring

/-- **Genus one is the dimension**: `τ(h) = Σ_i d_i²`. -/
theorem wTr_handle (c : ι → Rˣ) :
    wTr (fun j => (c j : R)) (handle (J := J) c)
      = ∑ i, (Fintype.card (J i) : R) * (Fintype.card (J i) : R) := by
  have := wTr_handle_pow (J := J) c 1
  rw [pow_one] at this
  rw [this]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hu : (c i : R) * ((↑(c i)⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  linear_combination ((Fintype.card (J i) : R) * (Fintype.card (J i) : R)) * hu

/-! ## Dual-basis expansion (the master formula with `G⁻¹` made explicit) -/

/-- **Pairing with a dual unit reads off a matrix entry**: `τ(x · E^{i∨}_{ab}) = (x_i)_{ab}`. -/
theorem wTr_mul_dualUnit (c : ι → Rˣ) (x : ∀ j, Matrix (J j) (J j) R) (i : ι) (a b : J i) :
    wTr (fun j => (c j : R)) (x * dualUnit c i a b) = x i a b := by
  have hx : x * dualUnit c i a b
      = Pi.single i (x i * Matrix.single b a ((↑(c i)⁻¹ : Rˣ) : R)) := by
    funext j
    rw [Pi.mul_apply, dualUnit]
    rcases eq_or_ne j i with rfl | hji
    · rw [Pi.single_eq_same, Pi.single_eq_same]
    · rw [Pi.single_eq_of_ne hji, Pi.single_eq_of_ne hji, mul_zero]
  rw [hx, wTr_single, Matrix.trace_mul_single, MulOpposite.smul_eq_mul_unop,
    MulOpposite.unop_op, ← mul_assoc]
  rw [mul_right_comm, Units.mul_inv, one_mul]

/-- **Every element is its dual-basis expansion**:
`x = Σ_{i,a,b} τ(x · E^{i∨}_{ab}) · E^i_{ab}`. This is `T^∨ = Σ x_i^* (G⁻¹)_{ij} b_j` with the
inverse Gram written out: `G⁻¹` sends `E^i_{ab}` to `c_i⁻¹ E^i_{ba}`. -/
theorem eq_sum_wTr_mul_dualUnit (c : ι → Rˣ) (x : ∀ j, Matrix (J j) (J j) R) :
    x = ∑ i, ∑ a : J i, ∑ b : J i,
      wTr (fun j => (c j : R)) (x * dualUnit c i a b) • unit (J := J) i a b := by
  simp_rw [wTr_mul_dualUnit]
  funext j
  simp only [Finset.sum_apply, Pi.smul_apply, unit]
  rw [Finset.sum_eq_single j]
  · simp only [Pi.single_eq_same, Matrix.smul_single, smul_eq_mul, mul_one]
    exact Matrix.matrix_eq_sum_single (x j)
  · intro i _ hij
    simp [Pi.single_eq_of_ne' hij]
  · intro h; exact absurd (Finset.mem_univ j) h

end MathlibExt.WeightedTraceCasimir
