import MathlibExt.PivotalTrace

/-!
# Stage `T0`: the categorical trace of a pivotal category

`categorical_trace_properties`: the right trace `MathlibExt.qTrRight` of a pivotal category
does not depend on the chosen right dual, is cyclic, is `End (𝟙_ C)`-linear, is the identity on
`End (𝟙_ C)` (so `d_𝟙 = 1`), is constant on isomorphism classes and, with a braiding, is
multiplicative.  Mathlib v4.24 has no pivotal structure or trace; those are
`MathlibExt.PivotalCategory` and `MathlibExt.qTrRight`, cited here rather than re-proved.

Stage `T0`: no ground ring, no fibre functor, no `q`, no real or complex numbers, no
`classical`, no `sorry`, no axioms.

## References

* [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. XIV.
* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Ch. I.
* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015,
  §2.10–2.11, §4.7–4.8.
* [selinger2011] P. Selinger, *A survey of graphical languages for monoidal categories*, LNP 813.
* [joyal-street1991] A. Joyal, R. Street, *The geometry of tensor calculus I*, Adv. Math. 88.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0CategoricalTrace

open CategoryTheory MonoidalCategory MathlibExt

universe v u v' u'

section Trace

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [PivotalCategory C]

open PivotalCategory

/-- **The trace does not depend on the chosen right dual.**  Compute the trace of `f` with any
other right dual `W` of `X` (an exact pairing `X ⊣ W`), closing the loop through the unique
comparison `W ≅ Xᘁ` of right duals: the result is `qTrRight f`. -/
theorem qTrRight_eq_of_exactPairing {X W : C} (P : ExactPairing X W) (f : X ⟶ X) :
    @ExactPairing.coevaluation C _ _ X W P
        ≫ ((f ≫ (pivotorApp X).hom) ▷ W)
        ≫ (_ ◁ (rightDualIso (HasRightDual.exact (X := X)) P).inv)
        ≫ ε_ (HasRightDual.rightDual X) (HasRightDual.rightDual (HasRightDual.rightDual X))
      = qTrRight f := by
  rw [← coev_comp_rightDualIso (HasRightDual.exact (X := X)) P, Category.assoc,
    ← whisker_exchange_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc, Iso.hom_inv_id,
    MonoidalCategory.whiskerLeft_id, Category.id_comp]
  rfl

/-- **The categorical trace of a pivotal category.**

1. independence of the right dual (`qTrRight_eq_of_exactPairing`);
2. cyclicity `tr(f ≫ g) = tr(g ≫ f)`;
3. `End (𝟙_ C)`-linearity `tr(s · f) = s ≫ tr f`;
4. on the unit object the trace is the identity, in particular `d_𝟙 = tr(𝟙_𝟙) = 1`;
5. isomorphic objects have equal dimensions `d_X = tr(𝟙_X)`;
6. with a braiding, `tr(f ⊗ g) = tr f ≫ tr g`, in particular `d_{X ⊗ Y} = d_X d_Y`. -/
theorem categorical_trace_properties :
    (∀ {X W : C} (P : ExactPairing X W) (f : X ⟶ X),
      @ExactPairing.coevaluation C _ _ X W P
          ≫ ((f ≫ (pivotorApp X).hom) ▷ W)
          ≫ (_ ◁ (rightDualIso (HasRightDual.exact (X := X)) P).inv)
          ≫ ε_ (HasRightDual.rightDual X) (HasRightDual.rightDual (HasRightDual.rightDual X))
        = qTrRight f) ∧
    (∀ {X Y : C} (f : X ⟶ Y) (g : Y ⟶ X), qTrRight (f ≫ g) = qTrRight (g ≫ f)) ∧
    (∀ {X : C} (s : 𝟙_ C ⟶ 𝟙_ C) (f : X ⟶ X),
      qTrRight ((λ_ X).inv ≫ (s ▷ X) ≫ (λ_ X).hom ≫ f) = s ≫ qTrRight f) ∧
    (∀ s : 𝟙_ C ⟶ 𝟙_ C, qTrRight s = s) ∧
    qTrRight (𝟙 (𝟙_ C)) = 𝟙 (𝟙_ C) ∧
    (∀ {X Y : C} (_ : X ≅ Y), qTrRight (𝟙 X) = qTrRight (𝟙 Y)) ∧
    (∀ [BraidedCategory C] {X Y : C} (f : X ⟶ X) (g : Y ⟶ Y),
      qTrRight (f ⊗ₘ g) = qTrRight f ≫ qTrRight g) ∧
    (∀ [BraidedCategory C] (X Y : C),
      qTrRight (𝟙 (X ⊗ Y)) = qTrRight (𝟙 X) ≫ qTrRight (𝟙 Y)) := by
  refine ⟨qTrRight_eq_of_exactPairing, qTrRight_comp_comm, fun s f => qTrRight_leftScalar_comp s f,
    qTrRight_unit, qTrRight_id_unit, fun e => qTrRight_id_eq_of_iso e,
    fun f g => qTrRight_tensorHom_of_braided f g, ?_⟩
  intro _ X Y
  rw [← id_tensorHom_id, qTrRight_tensorHom_of_braided]

end Trace

end QOU.PreTranscription.T0CategoricalTrace
