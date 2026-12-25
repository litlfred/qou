import MathlibExt.MugerCentre
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.LinearAlgebra.Pi

/-!
# The restriction no-go in a concrete symmetric category

`MathlibExt.MugerCentre.comm_of_restriction` shows that a multiplicative retraction
`End(X ⊗ X) → End X` of `f ↦ f ▷ X` forces `End X` to be commutative, whatever the braiding.
This file gives a concrete instance where the no-go applies:

* `transparent_of_symmetric`: in a symmetric monoidal category every pair of objects is
  transparent (every object lies in the Müger centre).
* `V := ℚ²` in `ModuleCat ℚ` (symmetric) has non-commuting endomorphisms (`not_comm`).
* `no_restriction_V`: hence `V ⊗ V` admits no multiplicative restriction to `V`, although `V`
  is transparent to itself.

So transparency does not supply restriction.
-/

namespace MathlibExt.MugerCentre

open CategoryTheory MonoidalCategory

/-- In a symmetric category every pair of objects is transparent. -/
theorem transparent_of_symmetric {C : Type*} [Category C] [MonoidalCategory C]
    [SymmetricCategory C] (X Y : C) : Transparent X Y :=
  SymmetricCategory.symmetry X Y

namespace Example

/-- The object `ℚ²` of `ModuleCat ℚ`. -/
abbrev V : ModuleCat.{0} ℚ := ModuleCat.of ℚ (Fin 2 → ℚ)

/-- Projection onto the first coordinate. -/
noncomputable def proj0 : V ⟶ V :=
  ModuleCat.ofHom (LinearMap.single ℚ (fun _ => ℚ) 0 ∘ₗ LinearMap.proj 0)

/-- Swap of the two coordinates. -/
noncomputable def swap : V ⟶ V :=
  ModuleCat.ofHom (LinearMap.funLeft ℚ ℚ (Equiv.swap (0 : Fin 2) 1))

theorem not_comm : swap ≫ proj0 ≠ proj0 ≫ swap := by
  intro h
  have := congrArg (fun k : V ⟶ V =>
    (ModuleCat.Hom.hom k (Pi.single (1 : Fin 2) (1 : ℚ)) : Fin 2 → ℚ) (0 : Fin 2)) h
  simp [proj0, swap, LinearMap.funLeft, Equiv.swap_apply_def] at this

/-- `V` is transparent to itself. -/
theorem transparent_V : Transparent V V := transparent_of_symmetric V V

/-- No multiplicative retraction of whiskering `End(V ⊗ V) → End V` exists. -/
theorem no_restriction_V :
    ¬ ∃ r : (V ⊗ V ⟶ V ⊗ V) → (V ⟶ V),
      (∀ F G, r (F ≫ G) = r F ≫ r G) ∧ r (𝟙 _) = 𝟙 _ ∧ ∀ f : V ⟶ V, r (f ▷ V) = f := by
  rintro ⟨r, hmul, hid, hret⟩
  exact not_comm (comm_of_restriction V r hmul hid hret proj0 swap)

end Example

end MathlibExt.MugerCentre
