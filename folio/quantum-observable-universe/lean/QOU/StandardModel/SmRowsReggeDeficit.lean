/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.Pi

set_option autoImplicit false

/-!
# SM-36 row 33: a Regge-style weighted deficit operator over a generic commutative ring

Row 33 (`simplicialReggeDeficitAndBraidEntropyGravity`) previously carried only the cleared
polynomials `clearedCellEntropyNum` and `clearedHausdorffDimNum`. This file supplies an actual
operator: the Regge-style weighted deficit functional on a finite hinge set,
`∑ i ∈ S, w i * δ i`, together with its arity-2 form over ordered pairs of hinges.

Everything is over `[CommRing R]` (no division, no `ℝ`; base-ring convention §7c).

## What is and is not tied

* `reggeDeficit`, `reggeQuad`: genuine operators, with linearity, union-additivity, and
  (for the quadratic form) the exact polarisation identity.
* Bridge to `clearedCellEntropyNum`: **degenerate only.** `(q - 1)^2` is an instance of
  `reggeDeficit` / `reggeQuad` on a one-hinge complex with deficit `q - 1`. This is an identity
  of polynomials; it does not derive the cell entropy from any simplicial complex, nor identify
  hinge weights or deficits with the physical row-33 data. No hinge/deficit data of the
  `D[2,+;A3]` operator is supplied here, so that identification remains untied.
* `clearedHausdorffDimNum` is not tied to the Regge functional at all.
-/

namespace QOU.StandardModel.SmRowsReggeDeficit

open Finset
open QOU.StandardModel.StandardModelCompletenessAndObstructions

section Deficit

variable {ι : Type*} {R : Type*} [CommRing R]

/-- Regge-style weighted deficit: hinge weights times deficits, summed over the hinge set `S`. -/
def reggeDeficit (w δ : ι → R) (S : Finset ι) : R := ∑ i ∈ S, w i * δ i

/-- Additive in the deficits. -/
theorem reggeDeficit_add_right (w δ δ' : ι → R) (S : Finset ι) :
    reggeDeficit w (δ + δ') S = reggeDeficit w δ S + reggeDeficit w δ' S := by
  unfold reggeDeficit
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by simp [mul_add]

/-- Additive in the weights. -/
theorem reggeDeficit_add_left (w w' δ : ι → R) (S : Finset ι) :
    reggeDeficit (w + w') δ S = reggeDeficit w δ S + reggeDeficit w' δ S := by
  unfold reggeDeficit
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by simp [add_mul]

/-- Homogeneous in the deficits. -/
theorem reggeDeficit_smul_right (c : R) (w δ : ι → R) (S : Finset ι) :
    reggeDeficit w (c • δ) S = c * reggeDeficit w δ S := by
  unfold reggeDeficit
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by simp [mul_left_comm]

/-- Homogeneous in the weights. -/
theorem reggeDeficit_smul_left (c : R) (w δ : ι → R) (S : Finset ι) :
    reggeDeficit (c • w) δ S = c * reggeDeficit w δ S := by
  unfold reggeDeficit
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by simp [mul_assoc]

/-- The deficit functional as an `R`-linear map in the deficits. -/
def reggeDeficitLin (w : ι → R) (S : Finset ι) : (ι → R) →ₗ[R] R where
  toFun δ := reggeDeficit w δ S
  map_add' a b := reggeDeficit_add_right w a b S
  map_smul' c δ := by simpa using reggeDeficit_smul_right c w δ S

/-- The deficit functional as an `R`-linear map in the weights. -/
def reggeDeficitLinW (δ : ι → R) (S : Finset ι) : (ι → R) →ₗ[R] R where
  toFun w := reggeDeficit w δ S
  map_add' a b := reggeDeficit_add_left a b δ S
  map_smul' c w := by simpa using reggeDeficit_smul_left c w δ S

/-- Empty hinge set contributes zero. -/
theorem reggeDeficit_empty (w δ : ι → R) : reggeDeficit w δ (∅ : Finset ι) = 0 := by
  simp [reggeDeficit]

/-- Additivity over disjoint unions of hinge sets. -/
theorem reggeDeficit_union_of_disjoint [DecidableEq ι] (w δ : ι → R) {S T : Finset ι}
    (h : Disjoint S T) :
    reggeDeficit w δ (S ∪ T) = reggeDeficit w δ S + reggeDeficit w δ T := by
  unfold reggeDeficit
  exact Finset.sum_union h

/-- A single hinge contributes weight times deficit. -/
theorem reggeDeficit_singleton (w δ : ι → R) (i : ι) :
    reggeDeficit w δ {i} = w i * δ i := by
  simp [reggeDeficit]

/-- Second-order (arity-2) form: pair weights `W i j` against the deficit product
`δ i * δ j`, summed over ordered pairs of hinges in `S`. -/
def reggeQuad (W : ι → ι → R) (δ : ι → R) (S : Finset ι) : R :=
  ∑ i ∈ S, ∑ j ∈ S, W i j * (δ i * δ j)

/-- Cross term between two hinge sets (ordered pairs `i ∈ S`, `j ∈ T`). -/
def reggeCross (W : ι → ι → R) (δ : ι → R) (S T : Finset ι) : R :=
  ∑ i ∈ S, ∑ j ∈ T, W i j * (δ i * δ j)

theorem reggeQuad_eq_cross (W : ι → ι → R) (δ : ι → R) (S : Finset ι) :
    reggeQuad W δ S = reggeCross W δ S S := rfl

/-- Additive in the pair weights. -/
theorem reggeQuad_add_left (W W' : ι → ι → R) (δ : ι → R) (S : Finset ι) :
    reggeQuad (fun i j => W i j + W' i j) δ S = reggeQuad W δ S + reggeQuad W' δ S := by
  unfold reggeQuad
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun j _ => by ring

/-- Homogeneous of degree 1 in the pair weights. -/
theorem reggeQuad_smul_left (c : R) (W : ι → ι → R) (δ : ι → R) (S : Finset ι) :
    reggeQuad (fun i j => c * W i j) δ S = c * reggeQuad W δ S := by
  unfold reggeQuad
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => by ring

/-- Homogeneous of degree 2 in the deficits. -/
theorem reggeQuad_smul_right (c : R) (W : ι → ι → R) (δ : ι → R) (S : Finset ι) :
    reggeQuad W (c • δ) S = c ^ 2 * reggeQuad W δ S := by
  unfold reggeQuad
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => by simp only [Pi.smul_apply, smul_eq_mul]; ring

/-- Polarisation: the quadratic form is a quadratic form in the deficits, with the exact
bilinear cross term `∑ W i j * (δ i * δ' j + δ' i * δ j)`. -/
theorem reggeQuad_add_right (W : ι → ι → R) (δ δ' : ι → R) (S : Finset ι) :
    reggeQuad W (δ + δ') S =
      reggeQuad W δ S + reggeQuad W δ' S +
        ∑ i ∈ S, ∑ j ∈ S, W i j * (δ i * δ' j + δ' i * δ j) := by
  unfold reggeQuad
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun j _ => by simp only [Pi.add_apply]; ring

/-- Union decomposition of the quadratic form over disjoint hinge sets:
the two diagonal blocks plus the two off-diagonal cross blocks. -/
theorem reggeQuad_union_of_disjoint [DecidableEq ι] (W : ι → ι → R) (δ : ι → R)
    {S T : Finset ι} (h : Disjoint S T) :
    reggeQuad W δ (S ∪ T) =
      reggeQuad W δ S + reggeQuad W δ T + reggeCross W δ S T + reggeCross W δ T S := by
  unfold reggeQuad reggeCross
  rw [Finset.sum_union h]
  have e1 : ∀ i : ι, ∑ j ∈ S ∪ T, W i j * (δ i * δ j)
      = ∑ j ∈ S, W i j * (δ i * δ j) + ∑ j ∈ T, W i j * (δ i * δ j) :=
    fun i => Finset.sum_union h
  simp only [e1, Finset.sum_add_distrib]
  ring

/-- Single hinge: the quadratic form is `W i i * δ i ^ 2`. -/
theorem reggeQuad_singleton (W : ι → ι → R) (δ : ι → R) (i : ι) :
    reggeQuad W δ {i} = W i i * δ i ^ 2 := by
  simp [reggeQuad]
  ring

end Deficit

section Bridge

variable {R : Type*} [CommRing R]

/-- Degenerate bridge (the only tie): `clearedCellEntropyNum q = (q - 1)^2` is the one-hinge
`reggeDeficit` with weight `q - 1` and deficit `q - 1`. This is a polynomial identity only; no
simplicial complex data is derived. -/
theorem clearedCellEntropyNum_eq_reggeDeficit (q : R) :
    clearedCellEntropyNum q =
      reggeDeficit (fun _ : Unit => q - 1) (fun _ : Unit => q - 1) {()} := by
  unfold clearedCellEntropyNum
  rw [reggeDeficit_singleton]
  ring

/-- Same degenerate bridge through the arity-2 form: unit pair weight, deficit `q - 1`. -/
theorem clearedCellEntropyNum_eq_reggeQuad (q : R) :
    clearedCellEntropyNum q =
      reggeQuad (fun _ _ : Unit => (1 : R)) (fun _ : Unit => q - 1) {()} := by
  unfold clearedCellEntropyNum
  rw [reggeQuad_singleton]
  ring

end Bridge

end QOU.StandardModel.SmRowsReggeDeficit
