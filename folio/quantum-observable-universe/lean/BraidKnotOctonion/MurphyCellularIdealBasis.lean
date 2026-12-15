import BraidKnotOctonion.MurphyCellular

/-!
# A Murphy basis of the ideal above a shape

Bean `qou-img9`, plan §7 step 2d (owner card 2026-12-15, option A, the link of the cell module
to the Specht module): the first input to the block count.

`H^{>λ}` is spanned by the Murphy basis vectors `m_{st}` whose shape is `>_lex λ`
(`MurphyCellular.idealAbove_eq_span_image`). Those vectors are part of a basis of `H`, so they
are linearly independent, and they form a basis of `H^{>λ}` (`idealAboveBasis`). Over a ring with
the strong rank condition, so over every nonzero commutative ring,

    rank H^{>λ} = #{(ν, s, t) : ν >_lex λ, s, t standard of shape ν} = Σ_{ν >_lex λ} (f^ν)²

(`finrank_idealAbove`, stated as the cardinality of the index set).

At generic `q` this is what makes `H^{>λ}` a sum of whole Wedderburn blocks of the right total
dimension, so that `H^{≥λ} / H^{>λ}` is one block and `S^λ` its simple module.

Ring-first: any commutative ring `K`, `q` a unit.

-- Ref: [mathas1999] Mathas (1999), Thm 3.20 and Cor. 2.21; Graham–Lehrer, Invent. Math. 123
-- (1996), §3
-/

namespace QOU.BraidKnot.MurphyIdealBasis

open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.MurphySpanning (idealAbove)
open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex)
open QOU.BraidKnot.MurphyBasis (murphyBasis)
open QOU.BraidKnot.MurphyCellular

variable {n : ℕ} (K : Type*) [CommRing K] (q : K) [Invertible q]

/-- The Murphy indices whose shape lies strictly above `μ` in the lexicographic order. -/
abbrev AboveIdx (μ : PartOf (n + 1)) : Type :=
  {x : MurphyIndex (n + 1) // lexGtOn (n + 1) (shapeOf x) μ}

theorem linearIndependent_above (μ : PartOf (n + 1)) :
    LinearIndependent K (fun x : AboveIdx μ => murphyBasis (n := n) K q x.1) :=
  (murphyBasis (n := n) K q).linearIndependent.comp _ Subtype.val_injective

theorem span_above (μ : PartOf (n + 1)) :
    Submodule.span K (Set.range fun x : AboveIdx μ => murphyBasis (n := n) K q x.1)
      = idealAbove K q μ := by
  rw [idealAbove_eq_span_image]
  congr 1
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨x.1, x.2, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩

/-- **The Murphy basis of `H^{>λ}`**: the `m_{st}` of shape `>_lex λ`. -/
noncomputable def idealAboveBasis (μ : PartOf (n + 1)) :
    Module.Basis (AboveIdx μ) K (idealAbove K q μ) :=
  (Module.Basis.span (linearIndependent_above K q μ)).map
    (LinearEquiv.ofEq _ _ (span_above K q μ))

theorem idealAboveBasis_apply (μ : PartOf (n + 1)) (x : AboveIdx μ) :
    (idealAboveBasis K q μ x : QOU.Hecke.IwahoriHecke K q n) = murphyBasis (n := n) K q x.1 := by
  simp [idealAboveBasis, Module.Basis.span_apply]

/-- **`H^{>λ}` is free**, with rank the number of Murphy indices of shape `>_lex λ`. -/
theorem finrank_idealAbove [StrongRankCondition K] (μ : PartOf (n + 1)) :
    Module.finrank K (idealAbove K q μ) = Nat.card (AboveIdx μ) := by
  have : Finite (AboveIdx μ) := Subtype.finite
  have : Fintype (AboveIdx μ) := Fintype.ofFinite _
  rw [Module.finrank_eq_card_basis (idealAboveBasis K q μ), Nat.card_eq_fintype_card]

end QOU.BraidKnot.MurphyIdealBasis
