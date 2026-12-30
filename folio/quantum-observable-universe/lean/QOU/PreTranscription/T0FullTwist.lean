import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# Stage `T0`: the full twist on three strands acts by twists

In a braided monoidal category with a **twist** (a natural automorphism `θ` of the identity
functor, not monoidal, with the balancing axiom `θ_{X ⊗ Y} = (θ_X ⊗ θ_Y) ≫ β_{X,Y} ≫ β_{Y,X}`):

* `cyclic_braid_cube` — the composite `R_{A,B,C} ≫ R_{B,C,A} ≫ R_{C,A,B}` of the cyclic moves
  `R_{A,B,C} = α_{A,B,C} ≫ β_{A, B ⊗ C} : (A ⊗ B) ⊗ C ⟶ (B ⊗ C) ⊗ A` (the full twist
  `Δ² = (σ₁σ₂)³`) equals `(M_{A,B} ▷ C) ≫ M_{A ⊗ B, C}` with monodromies `M_{X,Y} = β_{X,Y} ≫ β_{Y,X}`
  (hexagons and Yang–Baxter);
* `full_twist_eq_twists` — it equals `((θ_A⁻¹ ⊗ θ_B⁻¹) ⊗ θ_C⁻¹) ≫ θ_{(A ⊗ B) ⊗ C}`;
* for every `f : (A ⊗ B) ⊗ C ⟶ D`, `Δ² ≫ f = ((θ_A⁻¹ ⊗ θ_B⁻¹) ⊗ θ_C⁻¹) ≫ f ≫ θ_D`: on
  `Hom((A ⊗ B) ⊗ C, D)` the full twist acts by `θ_D θ_A⁻¹ θ_B⁻¹ θ_C⁻¹`.

Mathlib has `BraidedCategory` but no twist; the twist is a hypothesis structure here.  No ring,
no `classical`, no `sorry`, no axioms.

## References

* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, Ch. I.
* [bakalovkirillov2001] B. Bakalov, A. Kirillov Jr., *Lectures on tensor categories and modular
  functors*, AMS 2001.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0FullTwist

open CategoryTheory MonoidalCategory BraidedCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- A twist: a natural automorphism of `𝟭 C` satisfying the balancing axiom. -/
structure Twist (C : Type u) [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] where
  θ : 𝟭 C ≅ 𝟭 C
  balance : ∀ X Y : C,
    θ.hom.app (X ⊗ Y) = (θ.hom.app X ⊗ₘ θ.hom.app Y) ≫ (β_ X Y).hom ≫ (β_ Y X).hom

/-- The cyclic move `(A ⊗ B) ⊗ C ⟶ (B ⊗ C) ⊗ A`. -/
def cyc (A B D : C) : (A ⊗ B) ⊗ D ⟶ (B ⊗ D) ⊗ A := (α_ A B D).hom ≫ (β_ A (B ⊗ D)).hom

/-- The monodromy `β_{X,Y} ≫ β_{Y,X}`. -/
def mono (X Y : C) : X ⊗ Y ⟶ X ⊗ Y := (β_ X Y).hom ≫ (β_ Y X).hom

theorem cyclic_braid_cube (A B D : C) :
    cyc A B D ≫ cyc B D A ≫ cyc D A B = (mono A B ▷ D) ≫ mono (A ⊗ B) D := by
  unfold cyc mono
  rw [braiding_tensor_right_hom A B D, braiding_tensor_right_hom B D A,
    braiding_tensor_left_hom A B D]
  simp only [Category.assoc, Iso.hom_inv_id_assoc, comp_whiskerRight]
  congr 1
  have yb := yang_baxter B A D
  rw [← reassoc_of% yb]
  simp

theorem full_twist_eq_twists (T : Twist C) (A B D : C) :
    cyc A B D ≫ cyc B D A ≫ cyc D A B
      = ((T.θ.inv.app A ⊗ₘ T.θ.inv.app B) ⊗ₘ T.θ.inv.app D) ≫ T.θ.hom.app ((A ⊗ B) ⊗ D) := by
  rw [cyclic_braid_cube, T.balance (A ⊗ B) D, T.balance A B]
  simp only [← Category.assoc]
  simp only [Category.assoc, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom_assoc]
  simp [mono, tensorHom_id]

/-- **The full twist acts on `Hom((A ⊗ B) ⊗ C, D)` by `θ_D θ_A⁻¹ θ_B⁻¹ θ_C⁻¹`.** -/
theorem full_twist_on_hom (T : Twist C) (A B D E : C) (f : (A ⊗ B) ⊗ D ⟶ E) :
    (cyc A B D ≫ cyc B D A ≫ cyc D A B) ≫ f
      = ((T.θ.inv.app A ⊗ₘ T.θ.inv.app B) ⊗ₘ T.θ.inv.app D) ≫ f ≫ T.θ.hom.app E := by
  rw [full_twist_eq_twists T, Category.assoc]
  congr 1
  exact (T.θ.hom.naturality f).symm

/-! ### Closed diagrams acting on objects

A closed diagram `s : 𝟙 ⟶ 𝟙` acts on every object `X` by placing it on the left. The action is
natural, and it can be moved through a tensor product on either side. -/

/-- The action of a closed diagram `s` on `X`. -/
def act (s : 𝟙_ C ⟶ 𝟙_ C) (X : C) : X ⟶ X := (λ_ X).inv ≫ (s ▷ X) ≫ (λ_ X).hom

omit [BraidedCategory C] in
theorem act_naturality (s : 𝟙_ C ⟶ 𝟙_ C) {X Y : C} (f : X ⟶ Y) :
    act s X ≫ f = f ≫ act s Y := by
  simp only [act, Category.assoc, ← leftUnitor_naturality, ← whisker_exchange_assoc,
    leftUnitor_inv_naturality_assoc]

omit [BraidedCategory C] in
theorem act_comp (s t : 𝟙_ C ⟶ 𝟙_ C) (X : C) : act s X ≫ act t X = act (s ≫ t) X := by
  simp [act]

omit [BraidedCategory C] in
theorem act_id (X : C) : act (𝟙 (𝟙_ C)) X = 𝟙 X := by simp [act]

omit [BraidedCategory C] in
theorem act_whiskerRight (s : 𝟙_ C ⟶ 𝟙_ C) (X Y : C) : act s X ▷ Y = act s (X ⊗ Y) := by
  simp [act]

theorem whiskerLeft_act (s : 𝟙_ C ⟶ 𝟙_ C) (X Y : C) : Y ◁ act s X = act s (Y ⊗ X) := by
  rw [← cancel_epi (β_ X Y).hom, ← act_naturality, ← act_whiskerRight, braiding_naturality_left]

theorem act_tensor (s t : 𝟙_ C ⟶ 𝟙_ C) (X Y : C) :
    act s X ⊗ₘ act t Y = act (s ≫ t) (X ⊗ Y) := by
  rw [tensorHom_def, act_whiskerRight, whiskerLeft_act, act_comp]

/-- **Every item of the full-twist statement.** The full twist `R_{A,B,C} ≫ R_{B,C,A} ≫ R_{C,A,B}` is
`θ` after the inverse twists; it acts on `Hom((A ⊗ B) ⊗ C, D)` by `θ_D` and the inverse twists; and
when `θ` acts on `A, B, C, D` by closed diagrams `a, b, d, e`, it acts by the closed diagram
`a⁻¹ b⁻¹ d⁻¹ e`. -/
theorem full_twist_every_item (T : Twist C) (A B D : C) :
    cyc A B D ≫ cyc B D A ≫ cyc D A B
      = ((T.θ.inv.app A ⊗ₘ T.θ.inv.app B) ⊗ₘ T.θ.inv.app D) ≫ T.θ.hom.app ((A ⊗ B) ⊗ D) ∧
    (∀ (E : C) (f : (A ⊗ B) ⊗ D ⟶ E), (cyc A B D ≫ cyc B D A ≫ cyc D A B) ≫ f
      = ((T.θ.inv.app A ⊗ₘ T.θ.inv.app B) ⊗ₘ T.θ.inv.app D) ≫ f ≫ T.θ.hom.app E) ∧
    ∀ (E : C) (a b d : 𝟙_ C ≅ 𝟙_ C) (e : 𝟙_ C ⟶ 𝟙_ C), T.θ.hom.app A = act a.hom A →
      T.θ.hom.app B = act b.hom B → T.θ.hom.app D = act d.hom D → T.θ.hom.app E = act e E →
      ∀ f : (A ⊗ B) ⊗ D ⟶ E, (cyc A B D ≫ cyc B D A ≫ cyc D A B) ≫ f
        = act (a.inv ≫ b.inv ≫ d.inv ≫ e) ((A ⊗ B) ⊗ D) ≫ f := by
  refine ⟨full_twist_eq_twists T A B D, fun E f => full_twist_on_hom T A B D E f,
    fun E a b d e ha hb hd he f => ?_⟩
  have inv : ∀ (X : C) (x : 𝟙_ C ≅ 𝟙_ C), T.θ.hom.app X = act x.hom X →
      T.θ.inv.app X = act x.inv X := fun X x hx => by
    have h1 : act x.inv X ≫ T.θ.hom.app X = 𝟙 X := by
      rw [hx, act_comp, x.inv_hom_id, act_id]
    have h2 : T.θ.hom.app X ≫ T.θ.inv.app X = 𝟙 X := T.θ.hom_inv_id_app X
    calc T.θ.inv.app X = (act x.inv X ≫ T.θ.hom.app X) ≫ T.θ.inv.app X := by
          rw [h1]; exact (Category.id_comp _).symm
      _ = act x.inv X := by rw [Category.assoc, h2]; exact Category.comp_id _
  have e1 : (T.θ.inv.app A ⊗ₘ T.θ.inv.app B) ⊗ₘ T.θ.inv.app D
      = act ((a.inv ≫ b.inv) ≫ d.inv) ((A ⊗ B) ⊗ D) := by
    rw [inv A a ha, inv B b hb, inv D d hd]
    exact (congrArg (· ⊗ₘ act d.inv D) (act_tensor a.inv b.inv A B)).trans (act_tensor _ _ _ _)
  rw [full_twist_on_hom T, e1, he]
  refine (congrArg (act ((a.inv ≫ b.inv) ≫ d.inv) ((A ⊗ B) ⊗ D) ≫ ·)
    (act_naturality e f).symm).trans ?_
  rw [← Category.assoc, act_comp]
  simp only [Category.assoc]

end QOU.PreTranscription.T0FullTwist
