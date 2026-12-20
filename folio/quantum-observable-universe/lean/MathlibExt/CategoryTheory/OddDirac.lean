import Mathlib.CategoryTheory.Preadditive.Biproducts

/-!
# The odd Dirac operator of a pair in a preadditive category

Generic category theory, no ring, module, matrix or choice. An **odd pair** on `(V₀, V₁)` is two
morphisms `x₊ : V₀ ⟶ V₁` and `x₋ : V₁ ⟶ V₀` (no adjoint relation). Given a biproduct presentation
`b : BinaryBicone V₀ V₁` (passed explicitly, so everything is computable), the **odd Dirac
operator** is `oddDirac b x₊ x₋ = b.fst ≫ x₊ ≫ b.inr + b.snd ≫ x₋ ≫ b.inl`.

* `oddDirac_sq`: `D ≫ D = b.fst ≫ (x₊ ≫ x₋) ≫ b.inl + b.snd ≫ (x₋ ≫ x₊) ≫ b.inr`.
* `oddDirac_anticomm_grading`: `D ≫ γ + γ ≫ D = 0` for `γ = b.fst ≫ b.inl − b.snd ≫ b.inr`.
* `hodgePlus_comp_hodgeMinus`, `hodgeMinus_comp_hodgePlus`, `oddDirac_hodge_sq`: for a two-step
  complex `d₀ ≫ d₁ = 0` with codifferential `δ₁ ≫ δ₀ = 0`, the pair `([d₀, δ₁], [δ₀; d₁])` has
  Laplacians `(d₀ ≫ δ₀) ⊕ (δ₁ ≫ d₁)` and `δ₀ ≫ d₀ + d₁ ≫ δ₁` (Hodge Laplacian).

Used by `QOU.PreTranscription.T2OddDirac` (stage `T2`) and
`MathlibExt.Electrical.CellDiracBridge` (the matrix realisation on a cell complex).

## References

- [connes1994] Connes, *Noncommutative Geometry* (odd operators on `ℤ/2`-graded spaces).
- [eckmann1944] Eckmann, *Harmonische Funktionen und Randwertaufgaben in einem Komplex*.
-/

set_option autoImplicit false

namespace MathlibExt.OddDirac

open CategoryTheory CategoryTheory.Limits

universe u v

section OddPair

variable {D : Type u} [Category.{v} D] [Preadditive D]

/-- **Odd Dirac operator of an odd pair** `x₊ : V₀ ⟶ V₁`, `x₋ : V₁ ⟶ V₀` on a biproduct
presentation `b` of `V₀ ⊕ V₁`: the block matrix `[[0, x₋], [x₊, 0]]`. -/
def oddDirac {V₀ V₁ : D} (b : BinaryBicone V₀ V₁) (xPlus : V₀ ⟶ V₁) (xMinus : V₁ ⟶ V₀) :
    b.pt ⟶ b.pt :=
  b.fst ≫ xPlus ≫ b.inr + b.snd ≫ xMinus ≫ b.inl

/-- The `ℤ/2`-grading `γ = id_{V₀} ⊕ (−id_{V₁})` read through the bicone. -/
def grading {V₀ V₁ : D} (b : BinaryBicone V₀ V₁) : b.pt ⟶ b.pt :=
  b.fst ≫ b.inl - b.snd ≫ b.inr

/-- **The square of the odd Dirac operator is the block-diagonal Laplacian**
`D² = Δ₀ ⊕ Δ₁` with `Δ₀ = x₊ ≫ x₋` and `Δ₁ = x₋ ≫ x₊`. -/
theorem oddDirac_sq {V₀ V₁ : D} (b : BinaryBicone V₀ V₁) (xPlus : V₀ ⟶ V₁)
    (xMinus : V₁ ⟶ V₀) :
    oddDirac b xPlus xMinus ≫ oddDirac b xPlus xMinus =
      b.fst ≫ (xPlus ≫ xMinus) ≫ b.inl + b.snd ≫ (xMinus ≫ xPlus) ≫ b.inr := by
  simp only [oddDirac, Preadditive.add_comp, Preadditive.comp_add, Category.assoc,
    BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc, BinaryBicone.inl_fst_assoc,
    BinaryBicone.inl_snd_assoc, Limits.zero_comp, Limits.comp_zero, zero_add, add_zero]
  exact add_comm _ _

/-- **The odd Dirac operator is odd**: it anticommutes with the grading. -/
theorem oddDirac_anticomm_grading {V₀ V₁ : D} (b : BinaryBicone V₀ V₁) (xPlus : V₀ ⟶ V₁)
    (xMinus : V₁ ⟶ V₀) :
    oddDirac b xPlus xMinus ≫ grading b + grading b ≫ oddDirac b xPlus xMinus = 0 := by
  simp only [oddDirac, grading, Preadditive.add_comp, Preadditive.comp_add,
    Preadditive.sub_comp, Preadditive.comp_sub, Category.assoc,
    BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc, BinaryBicone.inl_fst_assoc,
    BinaryBicone.inl_snd_assoc, Limits.zero_comp, Limits.comp_zero]
  abel

end OddPair

section Hodge

variable {D : Type u} [Category.{v} D] [Preadditive D]

/-- The even-to-odd map `x₊ = [d₀, δ₁] : X₀ ⊕ X₂ ⟶ X₁` of a two-step complex with codifferential. -/
def hodgePlus {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂) (d₀ : X₀ ⟶ X₁) (δ₁ : X₂ ⟶ X₁) :
    b.pt ⟶ X₁ :=
  b.fst ≫ d₀ + b.snd ≫ δ₁

/-- The odd-to-even map `x₋ = [δ₀; d₁] : X₁ ⟶ X₀ ⊕ X₂`. -/
def hodgeMinus {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂) (δ₀ : X₁ ⟶ X₀) (d₁ : X₁ ⟶ X₂) :
    X₁ ⟶ b.pt :=
  δ₀ ≫ b.inl + d₁ ≫ b.inr

/-- **Even Laplacian of the Hodge pair**: `x₊ ≫ x₋ = (d₀ ≫ δ₀) ⊕ (δ₁ ≫ d₁)`. The cross terms are
`d₀ ≫ d₁ = 0` and `δ₁ ≫ δ₀ = 0`. -/
theorem hodgePlus_comp_hodgeMinus {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂) (d₀ : X₀ ⟶ X₁)
    (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) (hd : d₀ ≫ d₁ = 0) (hδ : δ₁ ≫ δ₀ = 0) :
    hodgePlus b d₀ δ₁ ≫ hodgeMinus b δ₀ d₁ =
      b.fst ≫ (d₀ ≫ δ₀) ≫ b.inl + b.snd ≫ (δ₁ ≫ d₁) ≫ b.inr := by
  have hd' : b.fst ≫ d₀ ≫ d₁ ≫ b.inr = 0 := by
    rw [← Category.assoc d₀, hd, Limits.zero_comp, Limits.comp_zero]
  have hδ' : b.snd ≫ δ₁ ≫ δ₀ ≫ b.inl = 0 := by
    rw [← Category.assoc δ₁, hδ, Limits.zero_comp, Limits.comp_zero]
  simp only [hodgePlus, hodgeMinus, Preadditive.add_comp, Preadditive.comp_add,
    Category.assoc, hd', hδ', add_zero, zero_add]

/-- **Odd Laplacian of the Hodge pair**: `x₋ ≫ x₊ = δ₀ ≫ d₀ + d₁ ≫ δ₁`, the middle-degree Hodge
Laplacian (no hypothesis on `d` or `δ` is needed here). -/
theorem hodgeMinus_comp_hodgePlus {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂) (d₀ : X₀ ⟶ X₁)
    (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) :
    hodgeMinus b δ₀ d₁ ≫ hodgePlus b d₀ δ₁ = δ₀ ≫ d₀ + d₁ ≫ δ₁ := by
  simp only [hodgePlus, hodgeMinus, Preadditive.add_comp, Preadditive.comp_add,
    Category.assoc, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc,
    BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc,
    Limits.zero_comp, Limits.comp_zero, add_zero, zero_add]

/-- **The square of the Hodge Dirac operator `d + δ` is the Hodge Laplacian.** On
`(X₀ ⊕ X₂) ⊕ X₁` the odd Dirac operator of the Hodge pair squares to
`((d₀ ≫ δ₀) ⊕ (δ₁ ≫ d₁)) ⊕ (δ₀ ≫ d₀ + d₁ ≫ δ₁)`. -/
theorem oddDirac_hodge_sq {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂) (c : BinaryBicone b.pt X₁)
    (d₀ : X₀ ⟶ X₁) (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) (hd : d₀ ≫ d₁ = 0)
    (hδ : δ₁ ≫ δ₀ = 0) :
    oddDirac c (hodgePlus b d₀ δ₁) (hodgeMinus b δ₀ d₁) ≫
        oddDirac c (hodgePlus b d₀ δ₁) (hodgeMinus b δ₀ d₁) =
      c.fst ≫ (b.fst ≫ (d₀ ≫ δ₀) ≫ b.inl + b.snd ≫ (δ₁ ≫ d₁) ≫ b.inr) ≫ c.inl +
        c.snd ≫ (δ₀ ≫ d₀ + d₁ ≫ δ₁) ≫ c.inr := by
  rw [oddDirac_sq, hodgePlus_comp_hodgeMinus b d₀ d₁ δ₀ δ₁ hd hδ,
    hodgeMinus_comp_hodgePlus b d₀ d₁ δ₀ δ₁]

end Hodge

section OffDiagonal
variable {D : Type u} [Category.{v} D] [Preadditive D]

/-- **An endomorphism with zero diagonal blocks is an odd Dirac operator.** If `b` is a
biproduct presentation (`fst ≫ inl + snd ≫ inr = 𝟙`) and `f` has no `V₀ → V₀` or `V₁ → V₁`
block, then `f` is the odd Dirac operator of its two off-diagonal blocks. -/
theorem eq_oddDirac_of_offDiagonal {V₀ V₁ : D} (b : BinaryBicone V₀ V₁)
    (htot : b.fst ≫ b.inl + b.snd ≫ b.inr = 𝟙 b.pt) (f : b.pt ⟶ b.pt)
    (h₀ : b.inl ≫ f ≫ b.fst = 0) (h₁ : b.inr ≫ f ≫ b.snd = 0) :
    f = oddDirac b (b.inl ≫ f ≫ b.snd) (b.inr ≫ f ≫ b.fst) := by
  have hf : f = (b.fst ≫ b.inl + b.snd ≫ b.inr) ≫ f ≫ (b.fst ≫ b.inl + b.snd ≫ b.inr) := by
    rw [htot, Category.id_comp, Category.comp_id]
  have e₀ : ∀ {Z : D} (g : V₀ ⟶ Z), b.inl ≫ f ≫ b.fst ≫ g = 0 := fun g => by
    rw [← Category.assoc f, ← Category.assoc, h₀, zero_comp]
  have e₁ : ∀ {Z : D} (g : V₁ ⟶ Z), b.inr ≫ f ≫ b.snd ≫ g = 0 := fun g => by
    rw [← Category.assoc f, ← Category.assoc, h₁, zero_comp]
  conv_lhs => rw [hf]
  simp only [oddDirac, Preadditive.add_comp, Preadditive.comp_add,
    Category.assoc, e₀, e₁, comp_zero, add_zero, zero_add]
  abel

end OffDiagonal

end MathlibExt.OddDirac
