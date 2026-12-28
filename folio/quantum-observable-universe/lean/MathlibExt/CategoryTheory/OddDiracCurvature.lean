import MathlibExt.CategoryTheory.OddDirac

/-!
# The square of a twisted Hodge Dirac operator: Laplacian plus curvature

Generic category theory, no ring, module, matrix or choice.  `MathlibExt.OddDirac` proves that
the Hodge Dirac operator `d + δ` of a two-step complex squares to the Hodge Laplacian when
`d₀ ≫ d₁ = 0` and `δ₁ ≫ δ₀ = 0`.  A connection twisted by a field is not flat: its two-step
composite `F = d₀ ≫ d₁` is the curvature.  This file drops the flatness hypotheses.

* `hodgePlus_comp_hodgeMinus_curved`: the even Laplacian is the Hodge Laplacian plus the two
  curvature blocks, `F = d₀ ≫ d₁ : X₀ ⟶ X₂` and `F' = δ₁ ≫ δ₀ : X₂ ⟶ X₀`, which mix degrees
  `0` and `2`.
* `oddDirac_hodge_sq_curved`: `D² = (Hodge Laplacian) + (curvature blocks)` on
  `(X₀ ⊕ X₂) ⊕ X₁` (the cellular Weitzenböck / Lichnerowicz identity with a twist).
* `curvature_of_sq`, `cocurvature_of_sq`: the curvature is read off the square:
  `b.inl ≫ (x₊ ≫ x₋) ≫ b.snd = d₀ ≫ d₁` and `b.inr ≫ (x₊ ≫ x₋) ≫ b.fst = δ₁ ≫ δ₀`.
  So the square is the block-diagonal Hodge Laplacian exactly when both curvature blocks
  vanish (`sq_diagonal_iff_flat`).

On the even part `X₀ ⊕ X₂` (functions and 2-cochains), the curvature block is the cellular
form of Clifford multiplication `c(F)` by the curvature 2-form on even forms.
-/

set_option autoImplicit false

namespace MathlibExt.OddDirac

open CategoryTheory CategoryTheory.Limits

universe u v

variable {D : Type u} [Category.{v} D] [Preadditive D]

/-- **Even Laplacian of a curved Hodge pair.**  With no flatness hypothesis,
`x₊ ≫ x₋ = (d₀ ≫ δ₀) ⊕ (δ₁ ≫ d₁) + (curvature d₀ ≫ d₁ from X₀ to X₂)
+ (cocurvature δ₁ ≫ δ₀ from X₂ to X₀)`. -/
theorem hodgePlus_comp_hodgeMinus_curved {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂)
    (d₀ : X₀ ⟶ X₁) (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) :
    hodgePlus b d₀ δ₁ ≫ hodgeMinus b δ₀ d₁ =
      b.fst ≫ (d₀ ≫ δ₀) ≫ b.inl + b.snd ≫ (δ₁ ≫ d₁) ≫ b.inr
        + (b.fst ≫ (d₀ ≫ d₁) ≫ b.inr + b.snd ≫ (δ₁ ≫ δ₀) ≫ b.inl) := by
  simp only [hodgePlus, hodgeMinus, Preadditive.add_comp, Preadditive.comp_add,
    Category.assoc]
  abel

/-- **The twisted Weitzenböck identity.**  The odd Dirac operator of a curved Hodge pair
squares to the Hodge Laplacian plus the curvature blocks on the even part. -/
theorem oddDirac_hodge_sq_curved {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂)
    (c : BinaryBicone b.pt X₁) (d₀ : X₀ ⟶ X₁) (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) :
    oddDirac c (hodgePlus b d₀ δ₁) (hodgeMinus b δ₀ d₁) ≫
        oddDirac c (hodgePlus b d₀ δ₁) (hodgeMinus b δ₀ d₁) =
      c.fst ≫ (b.fst ≫ (d₀ ≫ δ₀) ≫ b.inl + b.snd ≫ (δ₁ ≫ d₁) ≫ b.inr
          + (b.fst ≫ (d₀ ≫ d₁) ≫ b.inr + b.snd ≫ (δ₁ ≫ δ₀) ≫ b.inl)) ≫ c.inl +
        c.snd ≫ (δ₀ ≫ d₀ + d₁ ≫ δ₁) ≫ c.inr := by
  rw [oddDirac_sq, hodgePlus_comp_hodgeMinus_curved b d₀ d₁ δ₀ δ₁,
    hodgeMinus_comp_hodgePlus b d₀ d₁ δ₀ δ₁]

/-- **The curvature is read off the square**: the `X₀ → X₂` block of `x₊ ≫ x₋` is `d₀ ≫ d₁`. -/
theorem curvature_of_sq {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂) (d₀ : X₀ ⟶ X₁)
    (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) :
    b.inl ≫ (hodgePlus b d₀ δ₁ ≫ hodgeMinus b δ₀ d₁) ≫ b.snd = d₀ ≫ d₁ := by
  simp only [hodgePlus, hodgeMinus, Preadditive.add_comp, Preadditive.comp_add,
    Category.assoc, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc,
    BinaryBicone.inr_snd, BinaryBicone.inl_snd,
    Limits.zero_comp, Limits.comp_zero, add_zero, zero_add, Category.comp_id]

/-- **The cocurvature is read off the square**: the `X₂ → X₀` block of `x₊ ≫ x₋` is
`δ₁ ≫ δ₀`. -/
theorem cocurvature_of_sq {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂) (d₀ : X₀ ⟶ X₁)
    (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) :
    b.inr ≫ (hodgePlus b d₀ δ₁ ≫ hodgeMinus b δ₀ d₁) ≫ b.fst = δ₁ ≫ δ₀ := by
  simp only [hodgePlus, hodgeMinus, Preadditive.add_comp, Preadditive.comp_add,
    Category.assoc, BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc,
    BinaryBicone.inr_fst, BinaryBicone.inl_fst,
    Limits.zero_comp, Limits.comp_zero, add_zero, zero_add, Category.comp_id]

/-- **The square is the Hodge Laplacian exactly when the pair is flat.** -/
theorem sq_diagonal_iff_flat {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂) (d₀ : X₀ ⟶ X₁)
    (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) :
    hodgePlus b d₀ δ₁ ≫ hodgeMinus b δ₀ d₁ =
        b.fst ≫ (d₀ ≫ δ₀) ≫ b.inl + b.snd ≫ (δ₁ ≫ d₁) ≫ b.inr
      ↔ d₀ ≫ d₁ = 0 ∧ δ₁ ≫ δ₀ = 0 := by
  constructor
  · intro h
    have h1 := curvature_of_sq b d₀ d₁ δ₀ δ₁
    have h2 := cocurvature_of_sq b d₀ d₁ δ₀ δ₁
    rw [h] at h1 h2
    simp only [Preadditive.add_comp, Category.assoc,
      BinaryBicone.inl_snd_assoc, BinaryBicone.inr_fst_assoc, BinaryBicone.inr_fst, BinaryBicone.inr_snd,
      BinaryBicone.inl_fst, BinaryBicone.inl_snd, Limits.zero_comp, Limits.comp_zero,
      add_zero, zero_add] at h1 h2
    exact ⟨h1.symm, h2.symm⟩
  · rintro ⟨hd, hδ⟩
    exact hodgePlus_comp_hodgeMinus b d₀ d₁ δ₀ δ₁ hd hδ

/-- **The curved Hodge–Dirac square.** For morphisms `d₀`, `d₁`, `δ₀`, `δ₁` with no condition on
`d₁ ∘ d₀` or `δ₀ ∘ δ₁`:
1. the square of the odd Dirac operator is the Hodge Laplacian plus the two curvature blocks on the
   even part;
2. the two blocks of the even part of the square that change the summand are the curvature
   `d₁ ∘ d₀` and the cocurvature `δ₀ ∘ δ₁`;
3. the even part is the block-diagonal Hodge Laplacian exactly when both vanish. -/
theorem curved_hodge_dirac_square {X₀ X₁ X₂ : D} (b : BinaryBicone X₀ X₂)
    (c : BinaryBicone b.pt X₁) (d₀ : X₀ ⟶ X₁) (d₁ : X₁ ⟶ X₂) (δ₀ : X₁ ⟶ X₀) (δ₁ : X₂ ⟶ X₁) :
    (oddDirac c (hodgePlus b d₀ δ₁) (hodgeMinus b δ₀ d₁) ≫
        oddDirac c (hodgePlus b d₀ δ₁) (hodgeMinus b δ₀ d₁) =
      c.fst ≫ (b.fst ≫ (d₀ ≫ δ₀) ≫ b.inl + b.snd ≫ (δ₁ ≫ d₁) ≫ b.inr
          + (b.fst ≫ (d₀ ≫ d₁) ≫ b.inr + b.snd ≫ (δ₁ ≫ δ₀) ≫ b.inl)) ≫ c.inl +
        c.snd ≫ (δ₀ ≫ d₀ + d₁ ≫ δ₁) ≫ c.inr) ∧
    (b.inl ≫ (hodgePlus b d₀ δ₁ ≫ hodgeMinus b δ₀ d₁) ≫ b.snd = d₀ ≫ d₁ ∧
      b.inr ≫ (hodgePlus b d₀ δ₁ ≫ hodgeMinus b δ₀ d₁) ≫ b.fst = δ₁ ≫ δ₀) ∧
    (hodgePlus b d₀ δ₁ ≫ hodgeMinus b δ₀ d₁ =
        b.fst ≫ (d₀ ≫ δ₀) ≫ b.inl + b.snd ≫ (δ₁ ≫ d₁) ≫ b.inr
      ↔ d₀ ≫ d₁ = 0 ∧ δ₁ ≫ δ₀ = 0) :=
  ⟨oddDirac_hodge_sq_curved b c d₀ d₁ δ₀ δ₁,
    ⟨curvature_of_sq b d₀ d₁ δ₀ δ₁, cocurvature_of_sq b d₀ d₁ δ₀ δ₁⟩,
    sq_diagonal_iff_flat b d₀ d₁ δ₀ δ₁⟩

end MathlibExt.OddDirac
