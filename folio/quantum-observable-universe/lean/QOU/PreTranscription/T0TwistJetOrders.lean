import QOU.PreTranscription.T0FullTwist
import Mathlib.Tactic.Ring
import Mathlib.CategoryTheory.Monoidal.CoherenceLemmas

/-!
# Stage `T0`: the ribbon twist, order by order (candidate, scope (a), nothing wired)

Ring-free statements about a twist `θ` on a braided monoidal category, with no ring `R`:

* order 0: `θ` itself (a natural automorphism of the identity);
* order 1 (defect from multiplicativity): `θ_{X ⊗ Y}` differs from `θ_X ⊗ θ_Y` by exactly the
  monodromy `M_{X,Y}`; this is the categorical shadow of "Δ(C) = C⊗1 + 1⊗C + monodromy generator"
  and is only a shadow, since no exponential / Casimir is available without a ring;
* the monodromy commutes with `θ_X ⊗ θ_Y` (naturality of the braiding), so the defect may be
  written on either side.
No `sorry`, no axioms beyond Mathlib.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0TwistJetOrders

open CategoryTheory MonoidalCategory BraidedCategory
open QOU.PreTranscription.T0FullTwist

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The monodromy commutes with `f ⊗ g` (naturality of the braiding, twice). -/
theorem mono_comm_tensorHom {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') :
    (f ⊗ₘ g) ≫ mono X' Y' = mono X Y ≫ (f ⊗ₘ g) := by
  unfold mono
  simp only [Category.assoc]
  rw [braiding_naturality_assoc, braiding_naturality]

/-- The twist defect on a tensor product may be read with the monodromy on either side. -/
theorem balance_swap (T : Twist C) (X Y : C) :
    T.θ.hom.app (X ⊗ Y) = mono X Y ≫ (T.θ.hom.app X ⊗ₘ T.θ.hom.app Y) := by
  rw [T.balance X Y, ← mono_comm_tensorHom]
  rfl

/-- Order-1 defect, solved for the monodromy: `M_{X,Y} = (θ_X ⊗ θ_Y)⁻¹ ≫ θ_{X ⊗ Y}`. -/
theorem mono_eq_defect (T : Twist C) (X Y : C) :
    mono X Y = (T.θ.inv.app X ⊗ₘ T.θ.inv.app Y) ≫ T.θ.hom.app (X ⊗ Y) := by
  rw [T.balance X Y]
  simp only [← Category.assoc, tensorHom_comp_tensorHom, Iso.inv_hom_id_app]
  simp [mono, tensorHom_id]


/-- The braiding of the unit with itself is the identity. -/
theorem braiding_unit_unit : (β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 _ := by
  have h := braiding_leftUnitor (𝟙_ C)
  rw [← unitors_equal] at h
  exact (cancel_mono (λ_ (𝟙_ C)).hom).1 (by simpa using h)

/-- **A twist is trivial on the unit** (the singlet carries no twist): `θ_𝟙 = 𝟙`, from balancing. -/
theorem twist_unit (T : Twist C) : T.θ.hom.app (𝟙_ C) = 𝟙 _ := by
  have hb := T.balance (𝟙_ C) (𝟙_ C)
  have hn := T.θ.hom.naturality (λ_ (𝟙_ C)).hom
  simp only [Functor.id_map, Functor.id_obj] at hn
  rw [hb, braiding_unit_unit] at hn
  simp only [Category.comp_id, Functor.id_obj] at hn
  rw [tensorHom_def, Category.assoc, leftUnitor_naturality, unitors_equal,
    rightUnitor_naturality_assoc] at hn
  have h2 : (ρ_ (𝟙_ C)).hom ≫ 𝟙 _ ≫ T.θ.hom.app (𝟙_ C)
      = (ρ_ (𝟙_ C)).hom ≫ T.θ.hom.app (𝟙_ C) ≫ T.θ.hom.app (𝟙_ C) := by
    simpa using hn
  have h3 := (cancel_epi (ρ_ (𝟙_ C)).hom).1 h2
  have h4 : 𝟙 _ ≫ T.θ.hom.app (𝟙_ C) = T.θ.hom.app (𝟙_ C) ≫ T.θ.hom.app (𝟙_ C) := h3
  exact (cancel_mono (T.θ.hom.app (𝟙_ C))).1 h4.symm

/-- **Singlet-channel twist (N30 meson reading, ring-free).** For any map `f : X ⊗ Y ⟶ 𝟙` into the
unit (a singlet channel), the monodromy acts on it as the inverse product of the twists:
`M_{X,Y} ≫ f = (θ_X⁻¹ ⊗ θ_Y⁻¹) ≫ f`.  In a ring-linear setting this is the scalar
`θ_𝟙 / (θ_X θ_Y)`; here it is stated with no scalar. -/
theorem mono_on_singlet (T : Twist C) {X Y : C} (f : X ⊗ Y ⟶ 𝟙_ C) :
    mono X Y ≫ f = (T.θ.inv.app X ⊗ₘ T.θ.inv.app Y) ≫ f := by
  have hn := T.θ.hom.naturality f
  simp only [Functor.id_map, Functor.id_obj] at hn
  simp only [twist_unit T] at hn
  rw [mono_eq_defect T X Y, Category.assoc, ← hn]
  exact congrArg _ (Category.comp_id f)

/-- **Order 2 (flatness, ring-free).** On a triple, the monodromy of `X` with `Y` and the monodromy of
`X ⊗ Y` with `Z` commute: the two pure-braid generators of the 3-strand full twist commute. -/
theorem mono_pair_commute (X Y Z : C) :
    (mono X Y ▷ Z) ≫ mono (X ⊗ Y) Z = mono (X ⊗ Y) Z ≫ (mono X Y ▷ Z) := by
  have h := mono_comm_tensorHom (mono X Y) (𝟙 Z)
  simpa [tensorHom_id] using h

/-- Order 2: the full twist `Δ²` therefore equals the product in either order, and commutes with
`mono X Y ▷ Z`. -/
theorem full_twist_commutes_mono (X Y Z : C) :
    (cyc X Y Z ≫ cyc Y Z X ≫ cyc Z X Y) ≫ (mono X Y ▷ Z)
      = (mono X Y ▷ Z) ≫ (cyc X Y Z ≫ cyc Y Z X ≫ cyc Z X Y) := by
  rw [cyclic_braid_cube]
  simp only [Category.assoc]
  rw [← mono_pair_commute X Y Z]

/-- Integer spin data: with `a = 2 j₁`, `b = 2 j₂` and Casimir exponent `c(m) = m (m+2) / 2`, the
twist defect on the top Clebsch–Gordan component `m = a + b` is `a b` (`= 4 j₁ j₂`). Doubled to
avoid halves. -/
theorem sl2_defect_top (a b : ℤ) :
    (a + b) * (a + b + 2) - a * (a + 2) - b * (b + 2) = 2 * (a * b) := by ring

/-- On the bottom component `m = a - b` the defect is `-b (a + 2)` (doubled: `-2 b (a+2)`). -/
theorem sl2_defect_bottom (a b : ℤ) :
    (a - b) * (a - b + 2) - a * (a + 2) - b * (b + 2) = -2 * (b * (a + 2)) := by ring

end QOU.PreTranscription.T0TwistJetOrders
