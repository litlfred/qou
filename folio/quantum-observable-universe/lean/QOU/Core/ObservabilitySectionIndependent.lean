import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Preadditive.Basic

/-!
# Observability does not depend on the aether section

A section `q` of the aether line bundle contributes only a differential `d_q` on a fixed object
`Ω` of the base category `C`. It changes no object, morphism, tensor product or braiding of `C`.
The adjoint object `Ad(A)` is built from the Hopf structure of the fixed algebra `A`, so it is one
object of `C` for every section. Observability is the vanishing of `Hom(𝟙, Ad(A))`. That space is
a morphism space of `C` itself, so observability over one section is observability over every
section.

Scope: `C` is fixed. A category that itself varies with `q`, such as a root-of-unity truncation,
is not covered.
-/

namespace QOU.ObservabilitySection

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C]

/-- The datum a section contributes: a square-zero differential on a fixed object `Ω` of `C`. -/
structure DifferentialLayer [Preadditive C] (Ω : C) where
  /-- The differential `d_q`. -/
  d : Ω ⟶ Ω
  /-- `d_q ∘ d_q = 0`. -/
  d_sq : d ≫ d = 0

/-- Morphisms of `C_q`, the category `C` equipped with the layer `L`. The layer adds structure on
`Ω` and does not change the morphisms of `C`. -/
def LayerHom [Preadditive C] {Ω : C} (_L : DifferentialLayer Ω) (X Y : C) : Type v := X ⟶ Y

/-- Observability over the layer `L`: every morphism `𝟙 ⟶ Ad(A)` of `C_q` is zero. -/
def Observable [MonoidalCategory C] [Preadditive C] {Ω : C} (L : DifferentialLayer Ω) (AdA : C) : Prop :=
  ∀ f : LayerHom L (𝟙_ C) AdA, f = (0 : 𝟙_ C ⟶ AdA)

/-- The morphism spaces of `C_{q₁}` and `C_{q₂}` are the same space. -/
theorem layerHom_eq [Preadditive C] {Ω : C} (L₁ L₂ : DifferentialLayer Ω) (X Y : C) :
    LayerHom L₁ X Y = LayerHom L₂ X Y := rfl

/-- **Observability is section-independent.** For a family of layers indexed by the aether
sections `S` and any two sections `q₁ q₂`, observability over `q₁` is observability over `q₂`.
The section `q = 1` is one of them. -/
theorem observable_section_independent [MonoidalCategory C] [Preadditive C] {Ω : C} {S : Type*} (D : S → DifferentialLayer Ω)
    (AdA : C) (q₁ q₂ : S) : Observable (D q₁) AdA ↔ Observable (D q₂) AdA :=
  Iff.rfl

end QOU.ObservabilitySection
