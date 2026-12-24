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

end QOU.PreTranscription.T0FullTwist
