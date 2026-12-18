import HeckeTemperleyLieb.SeminormalRep
import HeckeTemperleyLieb.SeminormalCharacterConnector

/-!
# The trace of `σ₁` in the seminormal representation

`SeminormalCharacterConnector.sigmaOneCharacter μ q hh` is the tableau count
`|R_row|·q + |R_col|·(hh − q)`. This file proves that it *is* the Hecke character: the trace
of the seminormal matrix `SeminormalRep.genMat q 1` of `σ₁` on `S^μ`, at `hh = q − q⁻¹`.
Every standard tableau has `1` at the corner and `2` beside it or below it, so `σ₁` is
diagonal, with entry `q` on the same-row class and `-q⁻¹` on the same-column class.

This closes the gap named in the status note of `conj:symbolic-character-table`: with
`sigmaOneCharacter_eq_card_mul` it gives `χ_λ(σ₁) = |R_row|·h` for self-conjugate `λ`.

-- Ref: [hoefsmit1974] Hoefsmit, PhD thesis (UBC 1974), the seminormal form.
-/

namespace QOU.SchurWeyl.SigmaOneTrace

open QOU.Mathlib (StandardYoungTableau)
open QOU.SchurWeyl.TableauCells QOU.SchurWeyl.Seminormal
open QOU.BraidKnot.SeminormalCharacterConnector

variable {μ : YoungDiagram} {K : Type*} [Field K]

/-- The diagonal entry of `σ₁` at a same-row tableau is `q`. -/
theorem diag_of_sameRow12 (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) (hn : 2 ≤ μ.cells.card)
    (T : StandardYoungTableau μ) (hT : sameRow12 T) :
    seminormalParam q (axialDist T 1) = q := by
  have h1 : (1 : ℕ) ∈ Set.Icc 1 μ.cells.card := Set.mem_Icc.mpr ⟨le_refl 1, by omega⟩
  have h2 : (2 : ℕ) ∈ Set.Icc 1 μ.cells.card := Set.mem_Icc.mpr ⟨by norm_num, hn⟩
  obtain ⟨m1, v1⟩ := QOU.BraidKnot.SeminormalCharacterConnector.cellOf_spec T (exists_cell_entry T h1)
  obtain ⟨m2, v2⟩ := QOU.BraidKnot.SeminormalCharacterConnector.cellOf_spec T (exists_cell_entry T h2)
  set c1 := QOU.BraidKnot.SeminormalCharacterConnector.cellOf T 1
  set c2 := QOU.BraidKnot.SeminormalCharacterConnector.cellOf T 2
  have hr : c1.1 = c2.1 := hT
  have m2' : (c1.1, c2.2) ∈ μ := by rw [hr]; simpa using m2
  have v2' : T.entry c1.1 c2.2 = 1 + 1 := by rw [hr]; simpa using v2
  have hd : axialDist T 1 = 1 :=
    axialDist_of_sameRow T (by simpa using m1) m2' v1 v2'
  rw [hd, seminormalParam_one q hq hq2]

/-- The diagonal entry of `σ₁` at a same-column tableau is `-q⁻¹`. -/
theorem diag_of_sameCol12 (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) (hn : 2 ≤ μ.cells.card)
    (T : StandardYoungTableau μ) (hT : sameCol12 T) :
    seminormalParam q (axialDist T 1) = -q⁻¹ := by
  have h1 : (1 : ℕ) ∈ Set.Icc 1 μ.cells.card := Set.mem_Icc.mpr ⟨le_refl 1, by omega⟩
  have h2 : (2 : ℕ) ∈ Set.Icc 1 μ.cells.card := Set.mem_Icc.mpr ⟨by norm_num, hn⟩
  obtain ⟨m1, v1⟩ := QOU.BraidKnot.SeminormalCharacterConnector.cellOf_spec T (exists_cell_entry T h1)
  obtain ⟨m2, v2⟩ := QOU.BraidKnot.SeminormalCharacterConnector.cellOf_spec T (exists_cell_entry T h2)
  set c1 := QOU.BraidKnot.SeminormalCharacterConnector.cellOf T 1
  set c2 := QOU.BraidKnot.SeminormalCharacterConnector.cellOf T 2
  have hc : c1.2 = c2.2 := hT
  have m2' : (c2.1, c1.2) ∈ μ := by rw [hc]; simpa using m2
  have v2' : T.entry c2.1 c1.2 = 1 + 1 := by rw [hc]; simpa using v2
  have hd : axialDist T 1 = -1 :=
    axialDist_of_sameCol T (by simpa using m1) m2' v1 v2'
  rw [hd, seminormalParam_neg_one q hq hq2]

/-- **`tr(σ₁ on S^μ) = |R_row|·q + |R_col|·(−q⁻¹)`**: the trace of the seminormal matrix of
`σ₁` equals `sigmaOneCharacter μ q (q − q⁻¹)`, for every shape `μ` with at least two cells
and generic `q` (`q ≠ 0`, `q² ≠ 1`). -/
theorem trace_genMat_one (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) (hn : 2 ≤ μ.cells.card) :
    Matrix.trace (SeminormalRep.genMat (μ := μ) q 1 le_rfl hn) =
      sigmaOneCharacter μ q (q - q⁻¹) := by
  classical
  have hdiag : ∀ T : StandardYoungTableau μ,
      SeminormalRep.genMat (μ := μ) q 1 le_rfl hn T T =
        if sameRow12 T then q else -q⁻¹ := by
    intro T
    rw [SeminormalRep.genMat_diag]
    split_ifs with h
    · exact diag_of_sameRow12 q hq hq2 hn T h
    · have hc : sameCol12 T := (sameRow12_or_sameCol12 T hn).resolve_left h
      exact diag_of_sameCol12 q hq hq2 hn T hc
  rw [Matrix.trace]
  simp only [Matrix.diag, hdiag]
  rw [← rowClass_union_colClass hn, Finset.sum_union (disjoint_rowClass_colClass hn)]
  have hrow : ∀ T ∈ rowClass μ, (if sameRow12 T then q else -q⁻¹) = q := by
    intro T hT
    rw [rowClass, Finset.mem_filter] at hT
    simp [hT.2]
  have hcol : ∀ T ∈ colClass μ, (if sameRow12 T then q else -q⁻¹) = -q⁻¹ := by
    intro T hT
    rw [colClass, Finset.mem_filter] at hT
    have : ¬ sameRow12 T := fun h => not_sameRow12_and_sameCol12 T hn ⟨h, hT.2⟩
    simp [this]
  rw [Finset.sum_congr rfl hrow, Finset.sum_congr rfl hcol, Finset.sum_const, Finset.sum_const,
    sigmaOneCharacter, nsmul_eq_mul, nsmul_eq_mul]
  ring

/-- **`χ_μ(σ₁) = c_μ · h` with `c_μ ∈ ℚ(q²)`**, for every shape with at least two cells:
`c_μ = (|R_row| q² − |R_col|)/(q² − 1)`. -/
theorem trace_genMat_one_eq_coeff_mul (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1)
    (hn : 2 ≤ μ.cells.card) :
    Matrix.trace (SeminormalRep.genMat (μ := μ) q 1 le_rfl hn) =
      (((rowClass μ).card : K) * q ^ 2 - ((colClass μ).card : K)) / (q ^ 2 - 1) * (q - q⁻¹) := by
  rw [trace_genMat_one q hq hq2 hn, sigmaOneCharacter]
  have h1 : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr hq2
  field_simp
  ring

/-- **Self-conjugate shapes**: `χ_μ(σ₁) = |R_row| · h` with `2·|R_row| = #SYT(μ)`, so the
coefficient is the integer `#SYT(μ)/2` (the tabulated `1, 3, 8, 10` are
`QOU.BraidKnot.ClambdaColumn.clambda_21` … `clambda_4111`). -/
theorem trace_genMat_one_selfConj (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) (h2 : (2 : K) ≠ 0)
    (hsc : μ.transpose = μ) (hn : 2 ≤ μ.cells.card) :
    Matrix.trace (SeminormalRep.genMat (μ := μ) q 1 le_rfl hn) =
        ((rowClass μ).card : K) * (q - q⁻¹) ∧
      2 * (rowClass μ).card = Fintype.card (StandardYoungTableau μ) := by
  refine ⟨?_, two_mul_card_rowClass_eq_card hsc hn⟩
  rw [trace_genMat_one q hq hq2 hn]
  exact sigmaOneCharacter_eq_card_mul hsc hn q (q - q⁻¹) hq h2

end QOU.SchurWeyl.SigmaOneTrace
