/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.CategoryTheory.Monoidal.Preadditive
import MathlibExt.PivotalDuality

/-!
# MathlibExt.PivotalTrace — cyclicity and the trace calculus of a pivotal category

[`PivotalDuality.lean`](PivotalDuality.lean) defines the right and left quantum traces `qTrRight`,
`qTrLeft` of an endomorphism in a pivotal category.  This file proves the standard trace calculus
(EGNO, *Tensor Categories*, §4.7; Turaev, *Quantum invariants*, Ch. I §1).

## Main statements

* `qTrRight_comp_comm`, `qTrLeft_comp_comm` — **cyclicity**, `tr(f ≫ g) = tr(g ≫ f)` for
  `f : X ⟶ Y`, `g : Y ⟶ X`.  Slide `g` round the loop: dinaturality of the transported evaluation
  (`pivEv_dinat`), interchange, and Mathlib's `coevaluation_comp_rightAdjointMate`.  The left trace
  follows through the left/right swap `qTrRight (fᘁ) = qTrLeft f`.
* `qTrRight_conj`, `qTrLeft_conj`, `qTrRight_id_eq_of_iso`, `qTrLeft_id_eq_of_iso` — invariance
  under conjugation by an isomorphism; isomorphic objects have equal dimensions `tr(𝟙)`.
* `qTrRight_id_unit`, `qTrRight_unit` — on the unit object the right trace is the identity:
  `tr_R(c) = c` for `c : 𝟙 ⟶ 𝟙`, so `dim_R(𝟙) = 1`.  This is `pivScalar_eq_id`.
* `qTrRight_leftScalar_comp`, `qTrRight_leftScalar_mul` — a scalar acting on `X` from the
  **left** (through `λ_`) factors out of the right trace.
* `qTrRight_tensorHom` — **the trace of a tensor product, in general**:
  `tr_R(f ⊗ g) = tr_R((X ◁ tr_R g) ≫ f)` (read through `ρ_`).  The scalar `tr_R g` lands *inside*
  the loop of `f`, acting on `X` from the **right**.
* `qTrRight_tensorHom_of_scalar_central`, `qTrRight_tensorHom_of_braided` — **multiplicativity**
  `tr_R(f ⊗ g) = tr_R f · tr_R g` when the two actions of `End (𝟙_ C)` on `X` agree, in particular
  in any braided pivotal category (`rightScalar_eq_leftScalar_of_braided`, naturality of `β_{X,𝟙}`).
* `qTrRightAddHom`, `qTrLeftAddHom` and `qTrRight_add`/`_zero`/`_neg`/`_sub` (and `qTrLeft_…`) —
  for `[Preadditive C] [MonoidalPreadditive C]` both traces are additive group homomorphisms
  `End X →+ End (𝟙_ C)`.

## Multiplicativity needs a hypothesis

Without a braiding (or a simple unit), `tr_R(f ⊗ g) = tr_R f · tr_R g` is **false**: in the pivotal
multifusion category of bimodules over `k × k`, with `X = e₁ A e₂` and `Y = e₂ A e₁`, one has
`dim_R X · dim_R Y = 0` while `dim_R (X ⊗ Y) = dim_R(e₁ A e₁) ≠ 0` — the left and right actions of
`End 𝟙 = k × k` on `X` differ.  EGNO state the product formula in tensor categories, where
`End 𝟙 = k`.  `qTrRight_tensorHom` is the hypothesis-free form; the central-scalar and braided
corollaries are where it becomes a product.

## What Mathlib v4.24 lacks

Mathlib has no pivotal structure and no quantum trace (`Monoidal/Rigid/Basic.lean`, "Future work");
the mate calculus used here (`rightAdjointMate`, `coevaluation_comp_rightAdjointMate`,
`comp_rightAdjointMate`) is Mathlib's.  The dimension forms in terms of `qDimPivotalRight` are in
`BraidKnotOctonion/PivotalTraceBridge.lean`.

## References

* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS Math. Surveys
  and Monographs 205 (2015), §4.7 (traces, Prop. 4.7.3) and §4.8.
* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Ch. I.
* [barrett-westbury1999] J. W. Barrett, B. W. Westbury, *Spherical categories*, Adv. Math. 143
  (1999).
* [bakalov-kirillov2001] B. Bakalov, A. Kirillov Jr., *Lectures on tensor categories and modular
  functors*, AMS 2001, Ch. 2.
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [PivotalCategory C]

open PivotalCategory

/-- The right trace, written through the transported evaluation `pivEv`. -/
theorem qTrRight_eq_pivEv {X : C} (f : X ⟶ X) :
    qTrRight f = η_ X (HasRightDual.rightDual X) ≫ (f ▷ (HasRightDual.rightDual X)) ≫ pivEv X := by
  rw [qTrRight, pivEv, comp_whiskerRight, Category.assoc]

/-- **Cyclicity of the right trace**: `tr_R(f ≫ g) = tr_R(g ≫ f)`. -/
theorem qTrRight_comp_comm {X Y : C} (f : X ⟶ Y) (g : Y ⟶ X) :
    qTrRight (f ≫ g) = qTrRight (g ≫ f) := by
  rw [qTrRight_eq_pivEv, qTrRight_eq_pivEv, comp_whiskerRight, comp_whiskerRight,
    Category.assoc, ← pivEv_dinat, ← whisker_exchange_assoc, coevaluation_comp_rightAdjointMate_assoc,
    Category.assoc]

/-- **Cyclicity of the left trace**, through the left/right swap. -/
theorem qTrLeft_comp_comm {X Y : C} (f : X ⟶ Y) (g : Y ⟶ X) :
    qTrLeft (f ≫ g) = qTrLeft (g ≫ f) := by
  rw [← qTrRight_rightAdjointMate, ← qTrRight_rightAdjointMate, comp_rightAdjointMate,
    comp_rightAdjointMate, qTrRight_comp_comm]

/-- **Invariance under conjugation** by an isomorphism. -/
theorem qTrRight_conj {X Y : C} (e : X ≅ Y) (f : Y ⟶ Y) :
    qTrRight (e.hom ≫ f ≫ e.inv) = qTrRight f := by
  rw [qTrRight_comp_comm, Category.assoc, Iso.inv_hom_id, Category.comp_id]

/-- **Invariance under conjugation** by an isomorphism, for the left trace. -/
theorem qTrLeft_conj {X Y : C} (e : X ≅ Y) (f : Y ⟶ Y) :
    qTrLeft (e.hom ≫ f ≫ e.inv) = qTrLeft f := by
  rw [qTrLeft_comp_comm, Category.assoc, Iso.inv_hom_id, Category.comp_id]

/-- **Isomorphic objects have the same right dimension** `tr_R(𝟙)`. -/
theorem qTrRight_id_eq_of_iso {X Y : C} (e : X ≅ Y) : qTrRight (𝟙 X) = qTrRight (𝟙 Y) := by
  rw [← e.hom_inv_id, qTrRight_comp_comm, e.inv_hom_id]

/-- **Isomorphic objects have the same left dimension** `tr_L(𝟙)`. -/
theorem qTrLeft_id_eq_of_iso {X Y : C} (e : X ≅ Y) : qTrLeft (𝟙 X) = qTrLeft (𝟙 Y) := by
  rw [← e.hom_inv_id, qTrLeft_comp_comm, e.inv_hom_id]

/-! ### The unit object -/

/-- **The right dimension of the unit is `1`**: `tr_R(𝟙_{𝟙}) = 𝟙`.  This is `pivScalar_eq_id`. -/
theorem qTrRight_id_unit : qTrRight (𝟙 (𝟙_ C)) = 𝟙 (𝟙_ C) := by
  rw [qTrRight_eq_pivEv, id_whiskerRight, Category.id_comp, ← pivScalar_eq_id]
  unfold pivScalar unitCoev
  monoidal

/-- A scalar acting on the left of `X` (through `λ_`) leaves the loop of the right trace: it lies
in the outer region.  `tr_R(c·f) = c · tr_R(f)`. -/
theorem qTrRight_leftScalar_comp {X : C} (c : 𝟙_ C ⟶ 𝟙_ C) (f : X ⟶ X) :
    qTrRight ((λ_ X).inv ≫ (c ▷ X) ≫ (λ_ X).hom ≫ f) = c ≫ qTrRight f := by
  rw [qTrRight_eq_pivEv, qTrRight_eq_pivEv]
  calc _ = (λ_ (𝟙_ C)).inv ≫ ((𝟙_ C) ◁ η_ X (HasRightDual.rightDual X)
          ≫ c ▷ (X ⊗ HasRightDual.rightDual X))
          ⊗≫ ((f ▷ HasRightDual.rightDual X) ≫ pivEv X) := by monoidal
    _ = (λ_ (𝟙_ C)).inv ≫ (c ▷ 𝟙_ C ≫ (𝟙_ C) ◁ η_ X (HasRightDual.rightDual X))
          ⊗≫ ((f ▷ HasRightDual.rightDual X) ≫ pivEv X) := by rw [whisker_exchange]
    _ = (c ≫ (λ_ (𝟙_ C)).inv) ≫ (𝟙_ C) ◁ η_ X (HasRightDual.rightDual X)
          ⊗≫ ((f ▷ HasRightDual.rightDual X) ≫ pivEv X) := by
        rw [unitors_inv_equal, rightUnitor_inv_naturality]; monoidal
    _ = _ := by monoidal

/-- **The trace on the unit is the identity**: for a scalar `c : 𝟙 ⟶ 𝟙`, `tr_R(c) = c`. -/
theorem qTrRight_unit (c : 𝟙_ C ⟶ 𝟙_ C) : qTrRight c = c := by
  have h := qTrRight_leftScalar_comp c (𝟙 (𝟙_ C))
  rw [qTrRight_id_unit, Category.comp_id, Category.comp_id, unitors_inv_equal, unitors_equal,
    ← rightUnitor_inv_naturality_assoc, Iso.inv_hom_id, Category.comp_id] at h
  exact h

/-- **Scalar compatibility** in the ring `End (𝟙_ C)`: a scalar acting through `λ_` on `X`
multiplies the right trace, in the commutative monoid (a commutative ring when `C` is
preadditive) `End (𝟙_ C)`. -/
theorem qTrRight_leftScalar_mul {X : C} (c : End (𝟙_ C)) (f : X ⟶ X) :
    End.of (qTrRight ((λ_ X).inv ≫ (c.asHom ▷ X) ≫ (λ_ X).hom ≫ f)) =
      c * End.of (qTrRight f) := by
  rw [qTrRight_leftScalar_comp, mul_comm]; rfl

/-! ### The tensor product -/

/-- **The trace of a tensor product**, in general: the trace of `g` is a scalar, and it ends up
*inside* the loop of `f`, acting on `X` from the right (through `ρ_`).
`tr_R(f ⊗ g) = tr_R(f ∘ (X ◁ tr_R g))`.  Without a braiding the right and the left actions of
`End (𝟙_ C)` on `X` need not agree, so this is as far as multiplicativity goes in general. -/
theorem qTrRight_tensorHom {X Y : C} (f : X ⟶ X) (g : Y ⟶ Y) :
    qTrRight (f ⊗ₘ g) = qTrRight ((ρ_ X).inv ≫ (X ◁ qTrRight g) ≫ (ρ_ X).hom ≫ f) := by
  have hco := coev_comp_rightDualIso (HasRightDual.exact (X := X ⊗ Y))
    (tensorExactPairing X (HasRightDual.rightDual X) Y (HasRightDual.rightDual Y))
  have hc : @ExactPairing.coevaluation C _ _ _ _
      (tensorExactPairing X (HasRightDual.rightDual X) Y (HasRightDual.rightDual Y))
      = η_ X (HasRightDual.rightDual X) ⊗≫ X ◁ η_ Y (HasRightDual.rightDual Y)
          ▷ (HasRightDual.rightDual X) ⊗≫ 𝟙 _ := rfl
  rw [hc] at hco
  rw [qTrRight_eq_pivEv, pivEv_tensor, ← whisker_exchange_assoc]
  simp only [tensorRightDualIso]
  rw [reassoc_of% hco, qTrRight_eq_pivEv, qTrRight_eq_pivEv]
  calc _ = η_ X (HasRightDual.rightDual X)
          ⊗≫ X ◁ (η_ Y (HasRightDual.rightDual Y) ≫ g ▷ (HasRightDual.rightDual Y))
            ▷ (HasRightDual.rightDual X)
          ⊗≫ ((f ▷ (Y ⊗ HasRightDual.rightDual Y) ≫ X ◁ pivEv Y) ▷ (HasRightDual.rightDual X))
          ⊗≫ pivEv X := by rw [tensorHom_def']; monoidal
    _ = η_ X (HasRightDual.rightDual X)
          ⊗≫ X ◁ (η_ Y (HasRightDual.rightDual Y) ≫ g ▷ (HasRightDual.rightDual Y))
            ▷ (HasRightDual.rightDual X)
          ⊗≫ ((X ◁ pivEv Y ≫ f ▷ 𝟙_ C) ▷ (HasRightDual.rightDual X))
          ⊗≫ pivEv X := by rw [← whisker_exchange]
    _ = _ := by monoidal

/-- **Multiplicativity of the trace when the scalars act centrally on `X`**: if the right and
left actions of `End (𝟙_ C)` on `X` agree, `tr_R(f ⊗ g) = tr_R(f) · tr_R(g)`. -/
theorem qTrRight_tensorHom_of_scalar_central {X Y : C}
    (hX : ∀ c : 𝟙_ C ⟶ 𝟙_ C,
      (ρ_ X).inv ≫ (X ◁ c) ≫ (ρ_ X).hom = (λ_ X).inv ≫ (c ▷ X) ≫ (λ_ X).hom)
    (f : X ⟶ X) (g : Y ⟶ Y) :
    qTrRight (f ⊗ₘ g) = qTrRight f ≫ qTrRight g := by
  rw [qTrRight_tensorHom, reassoc_of% (hX (qTrRight g)), qTrRight_leftScalar_comp, endUnit_comm]

omit [RightRigidCategory C] [PivotalCategory C] in
/-- **In a braided category the two actions of a scalar agree**: `X ◁ c` and `c ▷ X`, read
through the unitors, are the same endomorphism of `X` (naturality of `β_{X,𝟙}`). -/
theorem rightScalar_eq_leftScalar_of_braided [BraidedCategory C] (X : C) (c : 𝟙_ C ⟶ 𝟙_ C) :
    (ρ_ X).inv ≫ (X ◁ c) ≫ (ρ_ X).hom = (λ_ X).inv ≫ (c ▷ X) ≫ (λ_ X).hom := by
  rw [← braiding_leftUnitor X, BraidedCategory.braiding_naturality_right_assoc]
  have h : (ρ_ X).inv ≫ (β_ X (𝟙_ C)).hom = (λ_ X).inv := by
    rw [Iso.inv_comp_eq, ← braiding_leftUnitor X]; simp
  rw [reassoc_of% h]

/-- **Multiplicativity of the trace in a braided pivotal category**:
`tr_R(f ⊗ g) = tr_R(f) · tr_R(g)` (EGNO Prop. 4.7.3, for a braided pivotal category; no
compatibility between braiding and pivotal structure is needed). -/
theorem qTrRight_tensorHom_of_braided [BraidedCategory C] {X Y : C} (f : X ⟶ X) (g : Y ⟶ Y) :
    qTrRight (f ⊗ₘ g) = qTrRight f ≫ qTrRight g :=
  qTrRight_tensorHom_of_scalar_central (rightScalar_eq_leftScalar_of_braided X) f g

/-! ### Linearity -/

section Linear

variable [Preadditive C] [MonoidalPreadditive C]

/-- **The right trace is additive**, as a group homomorphism `End X →+ End (𝟙_ C)`. -/
noncomputable def qTrRightAddHom (X : C) : (X ⟶ X) →+ (𝟙_ C ⟶ 𝟙_ C) where
  toFun := qTrRight
  map_zero' := by simp [qTrRight_eq_pivEv]
  map_add' f g := by
    simp [qTrRight_eq_pivEv, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp,
      Preadditive.comp_add]

/-- **The left trace is additive**, as a group homomorphism `End X →+ End (𝟙_ C)`. -/
noncomputable def qTrLeftAddHom (X : C) : (X ⟶ X) →+ (𝟙_ C ⟶ 𝟙_ C) where
  toFun := qTrLeft
  map_zero' := by simp [qTrLeft]
  map_add' f g := by
    simp [qTrLeft, MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp,
      Preadditive.comp_add]

theorem qTrRight_add {X : C} (f g : X ⟶ X) : qTrRight (f + g) = qTrRight f + qTrRight g :=
  (qTrRightAddHom X).map_add f g

theorem qTrRight_zero (X : C) : qTrRight (0 : X ⟶ X) = 0 :=
  (qTrRightAddHom X).map_zero

theorem qTrRight_neg {X : C} (f : X ⟶ X) : qTrRight (-f) = -qTrRight f :=
  (qTrRightAddHom X).map_neg f

theorem qTrRight_sub {X : C} (f g : X ⟶ X) : qTrRight (f - g) = qTrRight f - qTrRight g :=
  (qTrRightAddHom X).map_sub f g

theorem qTrLeft_add {X : C} (f g : X ⟶ X) : qTrLeft (f + g) = qTrLeft f + qTrLeft g :=
  (qTrLeftAddHom X).map_add f g

theorem qTrLeft_zero (X : C) : qTrLeft (0 : X ⟶ X) = 0 :=
  (qTrLeftAddHom X).map_zero

theorem qTrLeft_neg {X : C} (f : X ⟶ X) : qTrLeft (-f) = -qTrLeft f :=
  (qTrLeftAddHom X).map_neg f

theorem qTrLeft_sub {X : C} (f g : X ⟶ X) : qTrLeft (f - g) = qTrLeft f - qTrLeft g :=
  (qTrLeftAddHom X).map_sub f g

end Linear

end MathlibExt
