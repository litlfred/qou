import MathlibExt.CategoryTheory.OddDirac
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# Stage `T2`: the odd Dirac operator of a pair, its Hodge square, and the braiding pair

Ring-level Dirac operator before any transcription functor, gauge group, dagger or Hilbert
space. The generic odd-pair machinery lives in `MathlibExt.OddDirac` and is
re-exported here; this file adds the bundled theorem and the braiding results. Everything here lives in a preadditive category `D` (hom-sets are abelian groups and
composition is bilinear); an `R`-linear category is a special case. No `Module`, `Matrix`,
`LinearMap`, `Field` or choice is used, so the file stays at stage `T2`.

* An **odd pair** on `(V₀, V₁)` is two morphisms `x₊ : V₀ ⟶ V₁` and `x₋ : V₁ ⟶ V₀`. The second is
  independent data: there is no adjoint. Its **Laplacians** are `Δ₀ = x₊ ≫ x₋` on `V₀` and
  `Δ₁ = x₋ ≫ x₊` on `V₁`.
* Given a binary bicone `b` on `(V₀, V₁)` (a biproduct presentation `V₀ ⊕ V₁`), the **odd Dirac
  operator** is `D = b.fst ≫ x₊ ≫ b.inr + b.snd ≫ x₋ ≫ b.inl`, the block matrix `[[0, x₋], [x₊, 0]]`.
  A bicone is passed explicitly instead of `HasBinaryBiproducts`, so the definition is
  computable and needs no choice.

Results:

1. `oddDirac_sq`: `D ≫ D = b.fst ≫ Δ₀ ≫ b.inl + b.snd ≫ Δ₁ ≫ b.inr` (the square is the
   block-diagonal Laplacian `Δ₀ ⊕ Δ₁`).
2. `oddDirac_anticomm_grading`: `D` is odd for the grading `γ = b.fst ≫ b.inl − b.snd ≫ b.inr`,
   that is `D ≫ γ + γ ≫ D = 0`.
3. `hodgePlus_comp_hodgeMinus`, `hodgeMinus_comp_hodgePlus`, `oddDirac_hodge_sq`: for a two-step
   complex `X₀ →d₀ X₁ →d₁ X₂` with `d₀ ≫ d₁ = 0` and a codifferential `X₂ →δ₁ X₁ →δ₀ X₀` with
   `δ₁ ≫ δ₀ = 0`, the odd pair `x₊ = [d₀, δ₁] : X₀ ⊕ X₂ ⟶ X₁`, `x₋ = [δ₀; d₁] : X₁ ⟶ X₀ ⊕ X₂` has
   `Δ₀ = (d₀ ≫ δ₀) ⊕ (δ₁ ≫ d₁)` and `Δ₁ = δ₀ ≫ d₀ + d₁ ≫ δ₁`: the Dirac square is the Hodge
   Laplacian of the complex (Eckmann 1944 for cell complexes).
4. `braidDirac_sq`, `monodromy_eq_twist_defect`, `braidDirac_sq_twist`,
   `braidDirac_sq_eq_id_iff`: in a braided category, the braiding pair
   `x₊ = β_{X,Y}`, `x₋ = β_{Y,X}` has Laplacians the two monodromies. If a twist `θ` satisfies
   the balancing axiom on `X`, `Y`, `X ⊗ Y`, `Y ⊗ X`, the monodromy is the twist defect
   `(θ_X⁻¹ ⊗ θ_Y⁻¹) ≫ θ_{X⊗Y}`. The square of the braiding Dirac operator is the identity block
   exactly when both monodromies are identities, that is when the pair is transparent.

## References

- [connes1994] Connes, *Noncommutative Geometry* (even spectral triples: an odd operator on a
  `ℤ/2`-graded space).
- [eckmann1944] Eckmann, *Harmonische Funktionen und Randwertaufgaben in einem Komplex*.
- [joyal1993] Joyal–Street, *Braided tensor categories*; [kassel1995] §XIV.3 (balancing).
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2OddDirac

open CategoryTheory CategoryTheory.Limits

universe u v

export MathlibExt.OddDirac (oddDirac grading oddDirac_sq oddDirac_anticomm_grading
  hodgePlus hodgeMinus hodgePlus_comp_hodgeMinus hodgeMinus_comp_hodgePlus oddDirac_hodge_sq)

section Hodge

variable {D : Type u} [Category.{v} D] [Preadditive D]

/-- **Theorem (square of the odd Dirac operator).** Bundles `oddDirac_sq`,
`oddDirac_anticomm_grading` and `oddDirac_hodge_sq`: the square is the block-diagonal
Laplacian, the operator is odd for the grading, and for the Hodge pair of a two-step complex with
codifferential the square is the Hodge Laplacian. -/
theorem odd_dirac_square_laplacian {V₀ V₁ : D} (b : BinaryBicone V₀ V₁) (xPlus : V₀ ⟶ V₁)
    (xMinus : V₁ ⟶ V₀) {X₀ X₁ X₂ : D} (e : BinaryBicone X₀ X₂) (c : BinaryBicone e.pt X₁)
    (d₀ : X₀ ⟶ X₁) (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) (hd : d₀ ≫ d₁ = 0)
    (hδ : δ₁ ≫ δ₀ = 0) :
    (oddDirac b xPlus xMinus ≫ oddDirac b xPlus xMinus =
        b.fst ≫ (xPlus ≫ xMinus) ≫ b.inl + b.snd ≫ (xMinus ≫ xPlus) ≫ b.inr) ∧
      (oddDirac b xPlus xMinus ≫ grading b + grading b ≫ oddDirac b xPlus xMinus = 0) ∧
      (oddDirac c (hodgePlus e d₀ δ₁) (hodgeMinus e δ₀ d₁) ≫
          oddDirac c (hodgePlus e d₀ δ₁) (hodgeMinus e δ₀ d₁) =
        c.fst ≫ (e.fst ≫ (d₀ ≫ δ₀) ≫ e.inl + e.snd ≫ (δ₁ ≫ d₁) ≫ e.inr) ≫ c.inl +
          c.snd ≫ (δ₀ ≫ d₀ + d₁ ≫ δ₁) ≫ c.inr) :=
  ⟨oddDirac_sq b xPlus xMinus, oddDirac_anticomm_grading b xPlus xMinus,
    oddDirac_hodge_sq e c d₀ d₁ δ₀ δ₁ hd hδ⟩

end Hodge

section Braiding

open MonoidalCategory

variable {D : Type u} [Category.{v} D] [Preadditive D] [MonoidalCategory D] [BraidedCategory D]

/-- **The braiding Dirac operator squares to the two monodromies.** For the odd pair
`x₊ = β_{X,Y}`, `x₋ = β_{Y,X}` on `(X ⊗ Y) ⊕ (Y ⊗ X)`. -/
theorem braidDirac_sq (X Y : D) (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) :
    oddDirac b (β_ X Y).hom (β_ Y X).hom ≫ oddDirac b (β_ X Y).hom (β_ Y X).hom =
      b.fst ≫ ((β_ X Y).hom ≫ (β_ Y X).hom) ≫ b.inl +
        b.snd ≫ ((β_ Y X).hom ≫ (β_ X Y).hom) ≫ b.inr :=
  oddDirac_sq b _ _

omit [Preadditive D] in
/-- **Monodromy as a twist defect.** If `θ_X`, `θ_Y`, `θ_{X⊗Y}` are isomorphisms obeying the
balancing axiom `θ_{X⊗Y} = (θ_X ⊗ θ_Y) ≫ β_{X,Y} ≫ β_{Y,X}`, the monodromy is
`(θ_X⁻¹ ⊗ θ_Y⁻¹) ≫ θ_{X⊗Y}`. -/
theorem monodromy_eq_twist_defect {X Y : D} (θX : X ≅ X) (θY : Y ≅ Y) (θXY : X ⊗ Y ≅ X ⊗ Y)
    (hbal : θXY.hom = (θX.hom ⊗ₘ θY.hom) ≫ (β_ X Y).hom ≫ (β_ Y X).hom) :
    (β_ X Y).hom ≫ (β_ Y X).hom = (θX.inv ⊗ₘ θY.inv) ≫ θXY.hom := by
  rw [hbal, ← Category.assoc, tensorHom_comp_tensorHom, Iso.inv_hom_id, Iso.inv_hom_id,
    id_tensorHom_id, Category.id_comp]

/-- **The braiding Dirac square through the twist.** Under the balancing axiom on both orders,
`D² = ((θ_X⁻¹ ⊗ θ_Y⁻¹) ≫ θ_{X⊗Y}) ⊕ ((θ_Y⁻¹ ⊗ θ_X⁻¹) ≫ θ_{Y⊗X})`. -/
theorem braidDirac_sq_twist {X Y : D} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) (θX : X ≅ X)
    (θY : Y ≅ Y) (θXY : X ⊗ Y ≅ X ⊗ Y) (θYX : Y ⊗ X ≅ Y ⊗ X)
    (hXY : θXY.hom = (θX.hom ⊗ₘ θY.hom) ≫ (β_ X Y).hom ≫ (β_ Y X).hom)
    (hYX : θYX.hom = (θY.hom ⊗ₘ θX.hom) ≫ (β_ Y X).hom ≫ (β_ X Y).hom) :
    oddDirac b (β_ X Y).hom (β_ Y X).hom ≫ oddDirac b (β_ X Y).hom (β_ Y X).hom =
      b.fst ≫ ((θX.inv ⊗ₘ θY.inv) ≫ θXY.hom) ≫ b.inl +
        b.snd ≫ ((θY.inv ⊗ₘ θX.inv) ≫ θYX.hom) ≫ b.inr := by
  rw [braidDirac_sq, monodromy_eq_twist_defect θX θY θXY hXY,
    monodromy_eq_twist_defect θY θX θYX hYX]

/-- **The braiding Dirac operator squares to the identity block exactly on transparent pairs**:
`D² = b.fst ≫ b.inl + b.snd ≫ b.inr` if and only if both monodromies are identities. -/
theorem braidDirac_sq_eq_id_iff (X Y : D) (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) :
    oddDirac b (β_ X Y).hom (β_ Y X).hom ≫ oddDirac b (β_ X Y).hom (β_ Y X).hom =
        b.fst ≫ b.inl + b.snd ≫ b.inr ↔
      (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y) ∧ (β_ Y X).hom ≫ (β_ X Y).hom = 𝟙 (Y ⊗ X) := by
  rw [braidDirac_sq]
  constructor
  · intro h
    have h₀ := congrArg (fun f => b.inl ≫ f ≫ b.fst) h
    have h₁ := congrArg (fun f => b.inr ≫ f ≫ b.snd) h
    simp only [Preadditive.add_comp, Category.assoc,
      BinaryBicone.inl_fst_assoc, BinaryBicone.inr_snd_assoc, BinaryBicone.inl_fst,
      BinaryBicone.inl_snd, BinaryBicone.inr_fst, BinaryBicone.inr_snd, Category.comp_id,
      Limits.comp_zero, add_zero, zero_add] at h₀ h₁
    exact ⟨h₀, h₁⟩
  · rintro ⟨h₀, h₁⟩
    rw [h₀, h₁, Category.id_comp, Category.id_comp]

/-- **Proposition (braiding Dirac operator and the twist).** Bundles `braidDirac_sq_twist` and
`braidDirac_sq_eq_id_iff`: under the balancing axiom the square of the braiding Dirac operator is
the twist defect on each block, and it is the identity block exactly on transparent pairs. -/
theorem braiding_dirac_twist_defect {X Y : D} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) (θX : X ≅ X)
    (θY : Y ≅ Y) (θXY : X ⊗ Y ≅ X ⊗ Y) (θYX : Y ⊗ X ≅ Y ⊗ X)
    (hXY : θXY.hom = (θX.hom ⊗ₘ θY.hom) ≫ (β_ X Y).hom ≫ (β_ Y X).hom)
    (hYX : θYX.hom = (θY.hom ⊗ₘ θX.hom) ≫ (β_ Y X).hom ≫ (β_ X Y).hom) :
    (oddDirac b (β_ X Y).hom (β_ Y X).hom ≫ oddDirac b (β_ X Y).hom (β_ Y X).hom =
        b.fst ≫ ((θX.inv ⊗ₘ θY.inv) ≫ θXY.hom) ≫ b.inl +
          b.snd ≫ ((θY.inv ⊗ₘ θX.inv) ≫ θYX.hom) ≫ b.inr) ∧
      (oddDirac b (β_ X Y).hom (β_ Y X).hom ≫ oddDirac b (β_ X Y).hom (β_ Y X).hom =
          b.fst ≫ b.inl + b.snd ≫ b.inr ↔
        (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y) ∧ (β_ Y X).hom ≫ (β_ X Y).hom = 𝟙 (Y ⊗ X)) :=
  ⟨braidDirac_sq_twist b θX θY θXY θYX hXY hYX, braidDirac_sq_eq_id_iff X Y b⟩

end Braiding

end QOU.PreTranscription.T2OddDirac
