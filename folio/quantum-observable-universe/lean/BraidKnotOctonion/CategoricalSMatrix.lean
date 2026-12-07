/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.PivotalTrace
import BraidKnotOctonion.SphericalDualDimension
import BraidKnotOctonion.KeystoneRibbonCategory
import BraidKnotOctonion.TwistedQuantumDimension

/-!
# QOU.MathlibExt.CategoricalSMatrix — the modular S-matrix as the trace of the double braiding

In a braided right-rigid category with a pivotal structure, the (unnormalised) **S-matrix entry**
of two objects is the quantum trace of the double braiding (monodromy) on `X ⊗ Y`:

  `sMatrix X Y = tr_R(β_{Y,X} ∘ β_{X,Y}) : 𝟙 ⟶ 𝟙`

(Bakalov–Kirillov, *Lectures on tensor categories and modular functors*, Def. 3.1.1;
Turaev, *Quantum invariants*, §II.1; EGNO, *Tensor Categories*, §8.13).  It is a scalar in the
commutative monoid `End (𝟙_ C)` (`MathlibExt.endUnitCommMonoid`), a commutative ring when `C` is
preadditive (`MathlibExt.endUnitCommRing`).  No ground field is chosen.

## Main statements (no hypothesis beyond the classes in the variable block)

* `sMatrix_tensorUnit_right`, `sMatrix_tensorUnit_left` — **the unit row and column are the
  pivotal quantum dimension**: `S_{X,𝟙} = S_{𝟙,X} = dim_R(X)`.  The double braiding with the unit
  is the identity (Mathlib's `braiding_tensorUnit_left/right`), and trace cyclicity
  (`MathlibExt.qTrRight_id_eq_of_iso`, from `MathlibExt.qTrRight_comp_comm`) moves the trace of
  `𝟙_{X ⊗ 𝟙}` back to `X`.
* `qDimPivotalRight_tensorUnit` — `dim_R(𝟙) = 𝟙` (`MathlibExt.qTrRight_id_unit`); hence
  `sMatrix_tensorUnit_tensorUnit : S_{𝟙,𝟙} = 𝟙`.
* `sMatrix_comm` — **symmetry** `S_{X,Y} = S_{Y,X}`: cyclicity applied to the two braidings.
* `sMatrix_congr_iso` — **invariance under isomorphism** in both arguments: braiding naturality
  conjugates one monodromy into the other, and the trace is conjugation invariant
  (`MathlibExt.qTrRight_conj`).

## The bridge to the RT input (`KeystoneRibbonMTCInput`)

`RibbonMTCInput`'s vacuum row is `S_{0λ} = catQDim λ / D`, built from the **twistless** braided
closure `qDimObj`.  The unit row of `sMatrix` is the **pivotal** dimension.  Under the ribbon
pivotal structure `pivotalOfRibbon` (pivotor `θ ≫ drinfeldIso`) the two differ by the twist, and
this file says exactly by how much:

* `qTrRight_eq_qTrWith_twist` — `tr_R(f) = qTrWith X Xᘁ (f ≫ θ_X)`: the pivotal trace is the
  braided closure of `f` composed with the twist.
* `sMatrix_tensorUnit_right_eq_qDimTwisted` — `S_{X,𝟙} = qDimTwistedWith X Xᘁ` (unconditional).
* `sMatrix_tensorUnit_right_eq_scalar_qDimObj` — **if `θ_X` is the scalar `c ∈ End 𝟙` acting on
  `X`** (the situation for a simple object), then `S_{X,𝟙} = c · qDimObj X`.  So the twistless
  `qDimObj` is **not** the pivotal unit row in a genuinely twisted ribbon category; it is the unit
  row divided by the twist eigenvalue.
* `sMatrix_tensorUnit_right_eq_qDimObj_of_twist_id` — equality with `qDimObj X` **when `θ_X = 𝟙`**,
  and `RibbonMTCInput.vacuumRow_S0_eq_sMatrix_of_twist_id`: under that hypothesis on the label's
  simple object, `S_{0λ} = evalUnit(sMatrix 𝟙 (S λ)) / D`.  The hypothesis is in the statement
  because it is needed: without it the RT vacuum row and the categorical S-matrix row differ by `θ_λ`.

## Non-vacuity: symmetric categories

* `sMatrix_eq_mul_of_symmetric` — in a symmetric right-rigid category (balanced by
  `BalancedCategory.ofSymmetric`, `θ = 𝟙`) the monodromy is trivial and `S_{X,Y} = dim X · dim Y`,
  with `dim = qDimObj` (`sMatrix_eq_qDimObj_mul_of_symmetric`); multiplicativity is
  `MathlibExt.qTrRight_tensorHom_of_braided`.  The S-matrix of a symmetric category is therefore an
  outer product (rank at most one) — the classical reason a symmetric fusion category with more than
  one simple object is not modular (not formalised here).

## What Mathlib v4.24 lacks, and what is still open here

Mathlib has braided, symmetric and rigid monoidal categories but no pivotal structure, quantum
trace, twist, ribbon category or S-matrix; those come from `MathlibExt.PivotalCategory`,
`MathlibExt.PivotalDuality`, `MathlibExt.PivotalTrace`, `MathlibExt.Ribbon` and the
`BraidKnotOctonion` files imported above.  Not proved here: **modularity** (invertibility of the
S-matrix over the simple objects of a semisimple category — Mathlib has no fusion categories), the
Verlinde formula, and `S² = dim · C`.  The normalisation by `D` lives in `RibbonMTCInput`.

## References

* [bakalov-kirillov2001] B. Bakalov, A. Kirillov Jr., *Lectures on tensor categories and modular
  functors*, AMS 2001, Ch. 2 and Def. 3.1.1.
* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994,
  Ch. I and §II.1.
* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015,
  §§4.7–4.8, 8.13.
* [barrett-westbury1999] J. W. Barrett, B. W. Westbury, *Spherical categories*, Adv. Math. 143
  (1999).
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory
open MathlibExt.PivotalCategory

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C]

section Pivotal

variable [PivotalCategory C]

/-- **The categorical S-matrix entry** `S_{X,Y}`: the right quantum trace of the double braiding
(monodromy) `β_{Y,X} ∘ β_{X,Y}` on `X ⊗ Y` (Bakalov–Kirillov Def. 3.1.1). -/
noncomputable def sMatrix (X Y : C) : 𝟙_ C ⟶ 𝟙_ C :=
  qTrRight ((β_ X Y).hom ≫ (β_ Y X).hom)

omit [RightRigidCategory C] [PivotalCategory C] in
/-- The double braiding with the unit on the right is the identity. -/
theorem monodromy_tensorUnit_right (X : C) :
    (β_ X (𝟙_ C)).hom ≫ (β_ (𝟙_ C) X).hom = 𝟙 _ := by
  simp [braiding_tensorUnit_right, braiding_tensorUnit_left]

omit [RightRigidCategory C] [PivotalCategory C] in
/-- The double braiding with the unit on the left is the identity. -/
theorem monodromy_tensorUnit_left (Y : C) :
    (β_ (𝟙_ C) Y).hom ≫ (β_ Y (𝟙_ C)).hom = 𝟙 _ := by
  simp [braiding_tensorUnit_right, braiding_tensorUnit_left]

omit [BraidedCategory C] in
/-- **The right dimension of the unit is `1`**, read as a pivotal dimension
(`MathlibExt.qTrRight_id_unit`). -/
theorem qDimPivotalRight_tensorUnit : qDimPivotalRight (𝟙_ C) = 𝟙 _ := by
  rw [← qTrRight_id, qTrRight_id_unit]

/-- **Unit column: `S_{X,𝟙} = dim_R(X)`.** -/
theorem sMatrix_tensorUnit_right (X : C) : sMatrix X (𝟙_ C) = qDimPivotalRight X := by
  rw [sMatrix, monodromy_tensorUnit_right, qTrRight_id_eq_of_iso (ρ_ X), qTrRight_id]

/-- **Unit row: `S_{𝟙,Y} = dim_R(Y)`.** -/
theorem sMatrix_tensorUnit_left (Y : C) : sMatrix (𝟙_ C) Y = qDimPivotalRight Y := by
  rw [sMatrix, monodromy_tensorUnit_left, qTrRight_id_eq_of_iso (λ_ Y), qTrRight_id]

/-- **Vacuum entry: `S_{𝟙,𝟙} = 1`.** -/
theorem sMatrix_tensorUnit_tensorUnit : sMatrix (𝟙_ C) (𝟙_ C) = 𝟙 _ := by
  rw [sMatrix_tensorUnit_left, qDimPivotalRight_tensorUnit]

/-- **Symmetry of the S-matrix**: `S_{X,Y} = S_{Y,X}`, by trace cyclicity — the trace of
`β_{Y,X} ∘ β_{X,Y}` on `X ⊗ Y` equals that of `β_{X,Y} ∘ β_{Y,X}` on `Y ⊗ X`. -/
theorem sMatrix_comm (X Y : C) : sMatrix X Y = sMatrix Y X := by
  rw [sMatrix, sMatrix, qTrRight_comp_comm]

omit [RightRigidCategory C] [PivotalCategory C] in
/-- Braiding naturality, twice: the monodromy is natural in both arguments. -/
theorem monodromy_naturality {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') :
    ((β_ X Y).hom ≫ (β_ Y X).hom) ≫ (f ⊗ₘ g) = (f ⊗ₘ g) ≫ (β_ X' Y').hom ≫ (β_ Y' X').hom := by
  rw [Category.assoc, ← BraidedCategory.braiding_naturality, ← Category.assoc,
    ← BraidedCategory.braiding_naturality, Category.assoc]

/-- **The S-matrix is invariant under isomorphism** in both arguments. -/
theorem sMatrix_congr_iso {X X' Y Y' : C} (e : X ≅ X') (e' : Y ≅ Y') :
    sMatrix X Y = sMatrix X' Y' := by
  rw [sMatrix, sMatrix, ← qTrRight_conj (tensorIso e e')]
  congr 1
  rw [tensorIso_hom, tensorIso_inv, ← Category.assoc (e.hom ⊗ₘ e'.hom), ← monodromy_naturality,
    Category.assoc]
  simp

end Pivotal

/-! ### The ribbon pivotal structure, and the bridge to `qDimObj` -/

section Balanced

variable [BalancedCategory C]

/-- **Under `pivotalOfRibbon` the right trace is the twisted braided closure**:
`tr_R(f) = η ≫ ((f ≫ θ_X) ▷ Xᘁ) ≫ β ≫ ε`.  `drinfeldIso` converts the evaluation of `Xᘁ ⊣ Xᘁᘁ`
into the swapped evaluation (`rightDualIso_hom_evaluation`). -/
theorem qTrRight_eq_qTrWith_twist {X : C} (f : X ⟶ X) :
    qTrRight f = qTrWith X ((X : C)ᘁ) (f ≫ BalancedCategory.twist X) := by
  show η_ X ((X : C)ᘁ) ≫ ((f ≫ BalancedCategory.twist X ≫ (drinfeldIso X).hom) ▷ ((X : C)ᘁ))
        ≫ ε_ ((X : C)ᘁ) (((X : C)ᘁ : C)ᘁ) = _
  rw [← Category.assoc f, comp_whiskerRight, Category.assoc, drinfeldIso,
    rightDualIso_hom_evaluation]
  rfl

/-- **Unit column under the ribbon pivotal structure: the twisted dimension**, unconditionally. -/
theorem sMatrix_tensorUnit_right_eq_qDimTwisted (X : C) :
    sMatrix X (𝟙_ C) = qDimTwistedWith X ((X : C)ᘁ) := by
  rw [sMatrix_tensorUnit_right, qDimPivotalRight_eq_qDimTwistedWith]

omit [RightRigidCategory C] [BalancedCategory C] in
/-- The braided closure of a scalar `c ∈ End 𝟙` acting on `A` is `c` times the twistless
dimension. -/
theorem qTrWith_scalar (A B : C) [ExactPairing A B] (c : 𝟙_ C ⟶ 𝟙_ C) :
    qTrWith A B ((λ_ A).inv ≫ (c ▷ A) ≫ (λ_ A).hom) = c ≫ qDimWith A B := by
  have h1 : ((λ_ A).inv ≫ (c ▷ A) ≫ (λ_ A).hom) ▷ B
      = (λ_ (A ⊗ B)).inv ≫ (c ▷ (A ⊗ B)) ≫ (λ_ (A ⊗ B)).hom := by
    simp only [comp_whiskerRight, leftUnitor_inv_whiskerRight, leftUnitor_whiskerRight,
      Category.assoc]
    rw [← associator_inv_naturality_left_assoc, Iso.inv_hom_id_assoc]
  have h2 : ∀ {Z : C} (g : 𝟙_ C ⟶ Z), g ≫ (λ_ Z).inv ≫ (c ▷ Z) ≫ (λ_ Z).hom = c ≫ g := by
    intro Z g
    rw [leftUnitor_inv_naturality_assoc, whisker_exchange_assoc, leftUnitor_naturality,
      unitors_inv_equal, unitors_equal, rightUnitor_naturality_assoc, Iso.inv_hom_id_assoc]
  simp only [qTrWith, qDimWith, h1, Category.assoc]
  rw [reassoc_of% (h2 (η_ A B))]

/-- **Unit column when the twist of `X` is a scalar `c`** (as it is on a simple object):
`S_{X,𝟙} = c · qDimObj X`.  The twistless `qDimObj` is the unit column divided by the twist
eigenvalue, not the unit column itself. -/
theorem sMatrix_tensorUnit_right_eq_scalar_qDimObj (X : C) (c : 𝟙_ C ⟶ 𝟙_ C)
    (h : BalancedCategory.twist X = (λ_ X).inv ≫ (c ▷ X) ≫ (λ_ X).hom) :
    sMatrix X (𝟙_ C) = c ≫ QOU.BraidKnot.RibbonMTC.qDimObj X := by
  rw [sMatrix_tensorUnit_right, ← qTrRight_id, qTrRight_eq_qTrWith_twist, Category.id_comp, h,
    qTrWith_scalar]
  rfl

/-- **Unit column equals the twistless `qDimObj` when `θ_X = 𝟙`.**  The hypothesis is needed;
see `sMatrix_tensorUnit_right_eq_scalar_qDimObj` for what holds without it. -/
theorem sMatrix_tensorUnit_right_eq_qDimObj_of_twist_id (X : C)
    (h : BalancedCategory.twist X = 𝟙 X) :
    sMatrix X (𝟙_ C) = QOU.BraidKnot.RibbonMTC.qDimObj X := by
  rw [sMatrix_tensorUnit_right_eq_qDimTwisted, qDimTwistedWith_eq_qDimWith_of_twist_id _ _ h]
  rfl

/-- The same for the unit row. -/
theorem sMatrix_tensorUnit_left_eq_qDimObj_of_twist_id (Y : C)
    (h : BalancedCategory.twist Y = 𝟙 Y) :
    sMatrix (𝟙_ C) Y = QOU.BraidKnot.RibbonMTC.qDimObj Y := by
  rw [sMatrix_comm, sMatrix_tensorUnit_right_eq_qDimObj_of_twist_id Y h]

end Balanced

/-! ### Non-vacuity: in a symmetric category the S-matrix has rank one -/

section Symmetric

variable {D : Type*} [Category D] [MonoidalCategory D] [SymmetricCategory D]
  [RightRigidCategory D]

/-- **In a symmetric category `S_{X,Y} = dim X · dim Y`** (pivotal structure `pivotalOfRibbon`
from the trivial balancing `BalancedCategory.ofSymmetric`). -/
theorem sMatrix_eq_mul_of_symmetric (X Y : D) :
    sMatrix X Y = qDimPivotalRight X ≫ qDimPivotalRight Y := by
  rw [sMatrix, SymmetricCategory.symmetry, ← id_tensorHom_id, qTrRight_tensorHom_of_braided, qTrRight_id,
    qTrRight_id]

/-- The same with the twistless `qDimObj` of the RT input: in a symmetric category the twist is
trivial, so the two dimensions agree and `S_{X,Y} = qDimObj X · qDimObj Y`. -/
theorem sMatrix_eq_qDimObj_mul_of_symmetric (X Y : D) :
    sMatrix X Y = QOU.BraidKnot.RibbonMTC.qDimObj X ≫ QOU.BraidKnot.RibbonMTC.qDimObj Y := by
  rw [sMatrix_eq_mul_of_symmetric, ← sMatrix_tensorUnit_right, ← sMatrix_tensorUnit_right,
    sMatrix_tensorUnit_right_eq_qDimObj_of_twist_id X rfl,
    sMatrix_tensorUnit_right_eq_qDimObj_of_twist_id Y rfl]

end Symmetric

end QOU.MathlibExt

namespace QOU.BraidKnot.RibbonMTC.RibbonMTCInput

open CategoryTheory MonoidalCategory
open _root_.MathlibExt QOU.MathlibExt

variable {ι C R : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [BalancedCategory C] [Field R] (H : RibbonMTCInput ι C R)

/-- **The RT vacuum row is the categorical S-matrix row, when the label's twist is trivial**:
`S_{0λ} = evalUnit(S_{𝟙, S λ}) / D` for `θ_{S λ} = 𝟙`.  Without the hypothesis the two differ by
the twist eigenvalue (`sMatrix_tensorUnit_right_eq_scalar_qDimObj`). -/
theorem vacuumRow_S0_eq_sMatrix_of_twist_id (lam : ι)
    (h : BalancedCategory.twist (H.S lam) = 𝟙 _) :
    H.toVerlindeVacuumRow.S0 lam = H.evalUnit (sMatrix (𝟙_ C) (H.S lam)) / H.D := by
  rw [vacuumRow_S0_eq_catQDim, sMatrix_tensorUnit_left_eq_qDimObj_of_twist_id _ h]
  rfl

end QOU.BraidKnot.RibbonMTC.RibbonMTCInput
