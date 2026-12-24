/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.TangentSimplicial

/-!
# The cosimplicial identities, and the cosimplicial group of iterated tangent groups

* `CosimplicialIdentities X δ σ`: the cosimplicial identities for objects `X n`, cofaces
  `δ n i : X n ⟶ X (n + 1)` (`i ≤ n + 1`) and codegeneracies `σ n j : X (n + 1) ⟶ X n` (`j ≤ n`).
* `CategoryTheory.Comonad.cosimplicialIdentities`: in the opposite category, the iterates
  `Gⁿ⁺¹ X` of a comonad satisfy them, with cofaces `Gⁱ(ε)` and codegeneracies `Gʲ(δ)`.
* `TangentAlgebra.tangentGroup_cosimplicial`: the iterated tangent groups. The opposite of the
  category of commutative Hopf algebras is the category of affine group schemes. For `A = 𝒪(G)`,
  the object `n` is `Tⁿ⁺¹ G`, the cofaces are the maps `Tⁱ` of zero sections, and the
  codegeneracies are the maps `Tʲ` of the addition of tangent vectors `T²X → TX`.
* `TangentAlgebra.tangentGroup_coaugmentation`: the zero section `G → TG` equalises the two
  cofaces `TG → T²G`.

Indices are natural numbers with the range as a hypothesis; the identities are stated in this
explicit form and are not assembled into Mathlib's `CosimplicialObject`.
-/

open CategoryTheory Opposite

universe u v

/-- The cosimplicial identities. The names of the maps follow the order of functions:
`coface_coface` is `δʲ⁺¹ δⁱ = δⁱ δʲ` for `i ≤ j`. -/
structure CosimplicialIdentities {𝒞 : Type u} [Category.{v} 𝒞] (X : ℕ → 𝒞)
    (δ : ∀ n : ℕ, ℕ → (X n ⟶ X (n + 1))) (σ : ∀ n : ℕ, ℕ → (X (n + 1) ⟶ X n)) : Prop where
  /-- `δʲ⁺¹ δⁱ = δⁱ δʲ` for `i ≤ j`. -/
  coface_coface : ∀ n i j, i ≤ j → j ≤ n + 1 →
    δ n i ≫ δ (n + 1) (j + 1) = δ n j ≫ δ (n + 1) i
  /-- `σʲ σⁱ = σⁱ σʲ⁺¹` for `i ≤ j`. -/
  codegen_codegen : ∀ n i j, i ≤ j → j ≤ n →
    σ (n + 1) i ≫ σ n j = σ (n + 1) (j + 1) ≫ σ n i
  /-- `σʲ⁺¹ δⁱ = δⁱ σʲ` for `i ≤ j`. -/
  codegen_coface_of_le : ∀ n i j, i ≤ j → j ≤ n →
    δ (n + 1) i ≫ σ (n + 1) (j + 1) = σ n j ≫ δ n i
  /-- `σʲ δʲ = 1`. -/
  codegen_coface_self : ∀ n j, j ≤ n → δ n j ≫ σ n j = 𝟙 _
  /-- `σʲ δʲ⁺¹ = 1`. -/
  codegen_coface_succ : ∀ n j, j ≤ n → δ n (j + 1) ≫ σ n j = 𝟙 _
  /-- `σʲ δⁱ⁺² = δⁱ⁺¹ σʲ` for `j ≤ i`. -/
  codegen_coface_of_ge : ∀ n i j, j ≤ i → i ≤ n →
    δ (n + 1) (i + 2) ≫ σ (n + 1) j = σ n j ≫ δ n (i + 1)

namespace CategoryTheory.Comonad

variable {𝒞 : Type u} [Category.{v} 𝒞]

/-- **The iterates of a comonad are cosimplicial in the opposite category.** -/
theorem cosimplicialIdentities (G : Comonad 𝒞) (X : 𝒞) :
    CosimplicialIdentities (fun n => op (G.iter X (n + 1)))
      (fun n i => (G.face X (n + 1) i).op) (fun n j => (G.degen X n j).op) where
  coface_coface n i j hij hj := congrArg Quiver.Hom.op (face_face (n + 1) i j hij hj)
  codegen_codegen n i j hij hj := congrArg Quiver.Hom.op (degen_degen n i j hij hj)
  codegen_coface_of_le n i j hij hj := congrArg Quiver.Hom.op (degen_face_of_le n i j hij hj)
  codegen_coface_self n j hj := congrArg Quiver.Hom.op (degen_face_self n j hj)
  codegen_coface_succ n j hj := congrArg Quiver.Hom.op (degen_face_succ n j hj)
  codegen_coface_of_ge n i j hij hi := congrArg Quiver.Hom.op (degen_face_of_ge n i j hij hi)

end CategoryTheory.Comonad

namespace TangentAlgebra

variable (R : Type u) [CommRing R]

/-- **The iterated tangent groups form a cosimplicial group.** In the opposite of the category of
commutative Hopf algebras, the objects `Tⁿ⁺¹(A)` with cofaces `Tⁱ(r)` and codegeneracies
`Tʲ(lift₂)` satisfy the cosimplicial identities. -/
theorem tangentGroup_cosimplicial (A : CommHopf.{u, v} R) :
    CosimplicialIdentities (fun n => op ((tangentComonad R).iter A (n + 1)))
      (fun n i => ((tangentComonad R).face A (n + 1) i).op)
      (fun n j => ((tangentComonad R).degen A n j).op) :=
  (tangentComonad R).cosimplicialIdentities A

/-- The zero section `G → TG` equalises the two cofaces `TG → T²G`. -/
theorem tangentGroup_coaugmentation (A : CommHopf.{u, v} R) :
    ((tangentComonad R).face A 0 0).op ≫ ((tangentComonad R).face A 1 0).op =
      ((tangentComonad R).face A 0 0).op ≫ ((tangentComonad R).face A 1 1).op :=
  congrArg Quiver.Hom.op
    (Comonad.face_face (G := tangentComonad R) (X := A) 0 0 0 le_rfl le_rfl).symm

end TangentAlgebra
