import QOU.PreTranscription.T0TwistJetOrders

/-!
# Stage `T0`: the categorical centre, scalar action of `End(𝟙)`, and twists as a torsor
(candidate, scope (a), nothing wired; no `sorry`, no axioms beyond Mathlib)

Pre-transcription (no chosen basis, no ring other than `End(𝟙)`) restatement of the data that,
post-transcription, one reads off a Cartan subalgebra.

* `Centre C := End(𝟭 C)` — natural endomorphisms of the identity functor (post-transcription:
  the centre `Z(U)` of the algebra; the quadratic Casimir and the twist live here).
  `centre_comm`: it is commutative, for any category, from naturality alone.
* `scalarAct s X : X ⟶ X` — the action of `s ∈ End(𝟙)` on `X` through `𝟙 ⊗ X ≅ X`; it is natural
  (`scalarAct_natural`), multiplicative, and `scalarCentre s : Centre` restricts on `𝟙` to `s`.
* `IsMonoidalAut g` — a *grading*: a natural automorphism of `𝟭` with `g_{X⊗Y} = g_X ⊗ g_Y`
  (post-transcription: the torus / universal-grading characters; the weight lattice is its
  character group).  Proved: `g_𝟙 = 𝟙`, closed under composition, commutes with the braiding.
* **Twists form a torsor under gradings**: `Twist.mulAut` (a twist times a grading is a twist) and
  `ratio_isMonoidal` (the quotient of two twists is a grading).  So the *choice* of `θ` is exactly
  a choice in `Aut^⊗(𝟭)`, and the Casimir exponential carries no further freedom.

## References
* [etingof2015] Etingof–Gelaki–Nikshych–Ostrik, *Tensor categories*, §8.10 (twists), §4.14.
* [kassel1995] Kassel, *Quantum groups*, XIV (ribbon categories).
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0CentreWeights

open CategoryTheory MonoidalCategory BraidedCategory
open QOU.PreTranscription.T0FullTwist QOU.PreTranscription.T0TwistJetOrders

universe v u

variable {C : Type u} [Category.{v} C]

/-- The categorical centre ring: natural endomorphisms of the identity functor. -/
abbrev Centre (C : Type u) [Category.{v} C] := (𝟭 C ⟶ 𝟭 C)

/-- **The categorical centre is commutative**, for any category. -/
theorem centre_comm (a b : Centre C) (X : C) :
    a.app X ≫ b.app X = b.app X ≫ a.app X := by
  have h := a.naturality (b.app X)
  simpa using h.symm

section Monoidal

variable [MonoidalCategory C]

/-- Action of `s ∈ End(𝟙)` on `X`, through `𝟙 ⊗ X ≅ X`. -/
def scalarAct (s : 𝟙_ C ⟶ 𝟙_ C) (X : C) : X ⟶ X :=
  (λ_ X).inv ≫ (s ▷ X) ≫ (λ_ X).hom

theorem scalarAct_comp (s t : 𝟙_ C ⟶ 𝟙_ C) (X : C) :
    scalarAct (s ≫ t) X = scalarAct s X ≫ scalarAct t X := by
  simp [scalarAct]

theorem scalarAct_id (X : C) : scalarAct (𝟙 (𝟙_ C)) X = 𝟙 X := by
  simp [scalarAct]

/-- `scalarAct s` is natural in `X`. -/
theorem scalarAct_natural (s : 𝟙_ C ⟶ 𝟙_ C) {X Y : C} (f : X ⟶ Y) :
    f ≫ scalarAct s Y = scalarAct s X ≫ f := by
  unfold scalarAct
  rw [reassoc_of% (leftUnitor_inv_naturality f), reassoc_of% (whisker_exchange s f),
    leftUnitor_naturality]
  simp

/-- `scalarAct s` as an element of the categorical centre. -/
def scalarCentre (s : 𝟙_ C ⟶ 𝟙_ C) : Centre C where
  app X := scalarAct s X
  naturality X Y f := by simpa using scalarAct_natural s f

/-- Evaluation of the centre on the unit object. -/
def evalUnit (a : Centre C) : 𝟙_ C ⟶ 𝟙_ C := a.app (𝟙_ C)

/-- The scalar action restricts to `s` on the unit: `ev ∘ scalarCentre = id`. -/
theorem evalUnit_scalarCentre (s : 𝟙_ C ⟶ 𝟙_ C) : evalUnit (scalarCentre s) = s := by
  have h := rightUnitor_naturality s
  rw [← unitors_equal] at h
  show (λ_ (𝟙_ C)).inv ≫ s ▷ 𝟙_ C ≫ (λ_ (𝟙_ C)).hom = s
  rw [h]; simp

/-- `End(𝟙)` is commutative (Eckmann–Hilton), so the scalar ring is a commutative monoid. -/
theorem endUnit_comm (s t : 𝟙_ C ⟶ 𝟙_ C) : s ≫ t = t ≫ s := by
  have h := centre_comm (scalarCentre s) (scalarCentre t) (𝟙_ C)
  have e : ∀ u : 𝟙_ C ⟶ 𝟙_ C, (scalarCentre u).app (𝟙_ C) = u := evalUnit_scalarCentre
  rwa [e, e] at h

/-! ### Gradings: monoidal natural automorphisms of the identity -/

/-- A **grading**: a natural automorphism of the identity functor with `g_{X ⊗ Y} = g_X ⊗ g_Y`.
(Post-transcription: an element of the torus / a character of the universal grading group.) -/
structure Grading (C : Type u) [Category.{v} C] [MonoidalCategory C] where
  g : 𝟭 C ≅ 𝟭 C
  mono_tensor : ∀ X Y : C, g.hom.app (X ⊗ Y) = g.hom.app X ⊗ₘ g.hom.app Y

/-- A grading is trivial on the unit. -/
theorem Grading.unit (G : Grading C) : G.g.hom.app (𝟙_ C) = 𝟙 _ := by
  have hb := G.mono_tensor (𝟙_ C) (𝟙_ C)
  have hn := G.g.hom.naturality (λ_ (𝟙_ C)).hom
  simp only [Functor.id_map, Functor.id_obj] at hn
  rw [hb] at hn
  simp only [Functor.id_obj] at hn
  rw [tensorHom_def, Category.assoc, leftUnitor_naturality, unitors_equal,
    rightUnitor_naturality_assoc] at hn
  have h2 : (ρ_ (𝟙_ C)).hom ≫ G.g.hom.app (𝟙_ C) ≫ G.g.hom.app (𝟙_ C)
      = (ρ_ (𝟙_ C)).hom ≫ G.g.hom.app (𝟙_ C) := by simpa using hn.symm
  have h3 := (cancel_epi (ρ_ (𝟙_ C)).hom).1 h2
  have h4 : G.g.hom.app (𝟙_ C) ≫ G.g.hom.app (𝟙_ C) = 𝟙 _ ≫ G.g.hom.app (𝟙_ C) := by
    simpa using h3
  exact (cancel_mono (G.g.hom.app (𝟙_ C))).1 (by simpa using h4)

/-- Gradings compose. -/
def Grading.comp (G H : Grading C) : Grading C where
  g := G.g ≪≫ H.g
  mono_tensor X Y := by
    simp [G.mono_tensor, H.mono_tensor, tensorHom_comp_tensorHom]

variable [BraidedCategory C]

/-- A grading commutes with the braiding. -/
theorem Grading.braiding_comm (G : Grading C) (X Y : C) :
    (G.g.hom.app X ⊗ₘ G.g.hom.app Y) ≫ (β_ X Y).hom
      = (β_ X Y).hom ≫ (G.g.hom.app Y ⊗ₘ G.g.hom.app X) :=
  braiding_naturality _ _

/-- A grading commutes with the monodromy. -/
theorem Grading.comm_mono (G : Grading C) (X Y : C) :
    (G.g.hom.app X ⊗ₘ G.g.hom.app Y) ≫ mono X Y = mono X Y ≫ (G.g.hom.app X ⊗ₘ G.g.hom.app Y) :=
  mono_comm_tensorHom _ _

/-! ### Twists form a torsor under gradings -/

/-- A twist times a grading is a twist. -/
def Twist.mulGrading (T : Twist C) (G : Grading C) : Twist C where
  θ := T.θ ≪≫ G.g
  balance X Y := by
    have h := T.balance X Y
    have hm := G.comm_mono X Y
    simp only [Iso.trans_hom, NatTrans.comp_app]
    rw [G.mono_tensor, h, ← tensorHom_comp_tensorHom]
    simp only [Category.assoc]
    congr 1
    simp [mono] at hm ⊢

/-- The quotient of two twists is a grading:
`θ'_{X⊗Y} ∘ θ_{X⊗Y}⁻¹ = (θ'_X ∘ θ_X⁻¹) ⊗ (θ'_Y ∘ θ_Y⁻¹)`. -/
def Twist.ratio (T T' : Twist C) : Grading C where
  g := T.θ.symm ≪≫ T'.θ
  mono_tensor X Y := by
    have key : T'.θ.hom.app (X ⊗ Y) = T.θ.hom.app (X ⊗ Y) ≫
        ((T.θ.inv.app X ≫ T'.θ.hom.app X) ⊗ₘ (T.θ.inv.app Y ≫ T'.θ.hom.app Y)) := by
      have hc : ((β_ X Y).hom ≫ (β_ Y X).hom) ≫
          ((T.θ.inv.app X ≫ T'.θ.hom.app X) ⊗ₘ (T.θ.inv.app Y ≫ T'.θ.hom.app Y))
          = ((T.θ.inv.app X ≫ T'.θ.hom.app X) ⊗ₘ (T.θ.inv.app Y ≫ T'.θ.hom.app Y)) ≫
            ((β_ X Y).hom ≫ (β_ Y X).hom) :=
        (mono_comm_tensorHom _ _).symm
      rw [T'.balance X Y, T.balance X Y, Category.assoc, hc]
      simp only [← Category.assoc, tensorHom_comp_tensorHom]
      simp
    simp only [Iso.trans_hom, Iso.symm_hom, NatTrans.comp_app, Functor.id_obj]
    rw [key]
    simp

end Monoidal

end QOU.PreTranscription.T0CentreWeights
