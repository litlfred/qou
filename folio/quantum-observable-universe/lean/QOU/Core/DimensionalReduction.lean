import QOU.Core.DerivationInstanton

/-!
# The connection of four derivations, reduced along one of them

`DerivationInstanton.selfDual_iff` gives the self-duality equations for `∇ = ∑ₘ Dₘ ⊗ dxₘ`. If
`D₀ = S + Φ` and `S` commutes with `D₁, D₂, D₃`, so that nothing depends on the direction of `S`,
they become the Bogomolny equation `F = -⋆₃ DΦ` for `D₁, D₂, D₃` and the endomorphism `Φ`
(`connection_selfDual_iff_bogomolny`). The same reduction in a Lie ring, the opposite orientation,
a solution with constant field, and the case of a closed base are in `MathlibExt.BogomolnyReduction`.
-/

set_option autoImplicit false

namespace QOU.DimensionalReduction

open CategoryTheory MonoidalCategory Limits DerivationInstanton

universe u v

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [BraidedCategory C] [HasFiniteBiproducts C] {fh : FrobeniusHopfData C}

omit [MonoidalCategory C] [MonoidalPreadditive C] [BraidedCategory C] [HasFiniteBiproducts C] in
/-- One component of the reduction, for endomorphisms of an object. -/
lemma comm_add_eq_iff {X : C} {S D : X ⟶ X} (Φ : X ⟶ X)
    (hS : DerivationInstanton.comm S D = 0) (F : X ⟶ X) :
    DerivationInstanton.comm (S + Φ) D = F ↔ F = -DerivationInstanton.comm D Φ := by
  have h : DerivationInstanton.comm (S + Φ) D = -DerivationInstanton.comm D Φ := by
    rw [← sub_eq_zero, ← hS]
    simp only [DerivationInstanton.comm, Preadditive.comp_add, Preadditive.add_comp]
    abel
  rw [h, eq_comm]

/-- The Hodge star fixes the curvature of `∇ = ∑ₘ Dₘ ⊗ dxₘ`, with `D₀ = S + Φ` and `S` commuting
with `D₁, D₂, D₃`, exactly when `[D₂, D₃] = -[D₁, Φ]`, `[D₃, D₁] = -[D₂, Φ]` and
`[D₁, D₂] = -[D₃, Φ]`. -/
theorem connection_selfDual_iff_bogomolny (D : Fin 4 → (fh.obj ⟶ fh.obj))
    (hD : ∀ m, IsDer fh (D m)) (S Φ : fh.obj ⟶ fh.obj) (h0 : D 0 = S + Φ)
    (hS : ∀ i : Fin 3, comm S (D i.succ) = 0) :
    (connection D hD).curvature wedge 0 ≫ fh.obj ◁ (hodge C).star =
        (connection D hD).curvature wedge 0 ↔
      comm (D 2) (D 3) = -comm (D 1) Φ ∧ comm (D 3) (D 1) = -comm (D 2) Φ ∧
        comm (D 1) (D 2) = -comm (D 3) Φ := by
  rw [selfDual_iff, h0]
  exact and_congr (comm_add_eq_iff Φ (hS 0) _)
    (and_congr (comm_add_eq_iff Φ (hS 1) _) (comm_add_eq_iff Φ (hS 2) _))

end QOU.DimensionalReduction
