/-
  Figure-eight character from Young's lattice branching multiplicities.

  For any partition λ ⊢ k, the character of the figure-eight braid
  4₁ = (σ₀σ₁⁻¹)² in the irrep ρ_λ of H_k(q) is

    χ(4₁, λ) = (f^{λ/[3]} + f^{λ/[1³]} - f^{λ/[2,1]}) + f^{λ/[2,1]} · (2h² + h⁴),

  h = q - q⁻¹, where f^{λ/μ} = |SYT(λ/μ)| counts paths from μ to λ in Young's
  lattice.

  The word lives in H_3(q) ⊂ H_k(q), so the branching rule
  ρ_λ ↓ H_3 = ⊕_{μ ⊢ 3} f^{λ/μ} ρ_μ reduces the character to the three
  irreps of H_3. This file computes those three characters (the 2-dimensional
  one from explicit seminormal matrices, checked to satisfy the Hecke and braid
  relations) and assembles the formula. The branching rule itself enters as
  the hypothesis `hbranch`; for the seminormal representation it is proved
  (`figure_eight_hbranch_seminormal`, last section). That section indexes the
  generators from 1, so `σ₁σ₂⁻¹` there is the word `σ₀σ₁⁻¹` here.

  Ref: [hoefsmit1974] Hoefsmit, PhD thesis, UBC 1974.
       [leitner2026] §5.11, prop:figure-eight-branching-rule
-/

import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import HeckeTemperleyLieb.SkewSYT
import HeckeTemperleyLieb.Fig8ClassCount
import Mathlib.LinearAlgebra.Matrix.Trace

namespace QOU.BraidKnot

open QOU.Archimedean.SkewSYT (Partition skewSYTCount_pos)

/-- `f^{λ/μ}`: the number of standard Young tableaux of skew shape `λ/μ`
    (inner shape `mu` first, as in `universal-braid-branching.lean`), for
    partitions given as weakly decreasing row lengths.

    It is the library's corner-removal count
    `QOU.Archimedean.SkewSYT.skewSYTCount` (Sagan, Prop. 3.7.1) on the interval
    `μ ⊆ λ` of Young's lattice, and `0` off it (no tableau exists when `μ ⊄ λ`),
    and on lists that are not weakly decreasing.

    Until 2026-12-07 this was `opaque … := fun _ _ => 0`, so nothing about it
    could be proved and the row/column statement below was an axiom (owner card
    2026-12-07, "Restate on real definitions"; bean qou-zfhp). -/
-- Ref: [sagan2001] Proposition 3.7.1; [hoefsmit1974]
noncomputable def skewSYTCount (mu lam : List ℕ) : ℕ :=
  if h : mu.Pairwise (· ≥ ·) ∧ lam.Pairwise (· ≥ ·) then
    if Partition.contains ⟨lam, h.2⟩ ⟨mu, h.1⟩ then
      QOU.Archimedean.SkewSYT.skewSYTCount ⟨lam, h.2⟩ ⟨mu, h.1⟩
    else 0
  else 0

section Seminormal

variable {R : Type*} [Field R]

/-- `h = q - q⁻¹`, the Hecke parameter: generators satisfy `T² = h·T + 1`, with
    eigenvalues `q` and `-q⁻¹`. -/
def heckeH (q : R) : R := q - q⁻¹

/-- Seminormal matrix of `T₁` on the 2-dimensional irrep `ρ_{[2,1]}` of `H_3(q)`. -/
def semT1 (q : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -q⁻¹]

/-- Seminormal matrix of `T₂` on `ρ_{[2,1]}`: diagonal entries
    `-q⁻²/[2]_q` and `q²/[2]_q` (axial distances `∓2`), `[2]_q = q + q⁻¹`,
    off-diagonal product fixed by `det = -1`. Written with `[2]_q = (q²+1)/q`. -/
def semT2 (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-1 / (q * (q ^ 2 + 1)), 1;
     1 - q ^ 2 / (q ^ 2 + 1) ^ 2, q ^ 3 / (q ^ 2 + 1)]

/-- The inverse of a Hecke generator: `T⁻¹ = T - h·1`. -/
def semT2inv (q : R) : Matrix (Fin 2) (Fin 2) R := semT2 q - heckeH q • (1 : Matrix (Fin 2) (Fin 2) R)

/-- `T₁` satisfies the Hecke quadratic relation `T² = h T + 1`. -/
theorem semT1_hecke {q : R} (hq : q ≠ 0) :
    semT1 q * semT1 q = heckeH q • semT1 q + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [semT1, heckeH, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- `T₂` satisfies the Hecke quadratic relation `T² = h T + 1`. -/
theorem semT2_hecke {q : R} (hq : q ≠ 0) (hs : q ^ 2 + 1 ≠ 0) :
    semT2 q * semT2 q = heckeH q • semT2 q + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [semT2, heckeH, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- The braid relation `T₁ T₂ T₁ = T₂ T₁ T₂`: the two matrices define a
    representation of `H_3(q)`. -/
theorem sem_braid {q : R} (hq : q ≠ 0) (hs : q ^ 2 + 1 ≠ 0) :
    semT1 q * semT2 q * semT1 q = semT2 q * semT1 q * semT2 q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [semT1, semT2, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- `T₂ - h·1` is the inverse of `T₂`. -/
theorem semT2_mul_inv {q : R} (hq : q ≠ 0) (hs : q ^ 2 + 1 ≠ 0) :
    semT2 q * semT2inv q = 1 := by
  unfold semT2inv
  rw [Matrix.mul_sub, semT2_hecke hq hs, Matrix.mul_smul, Matrix.mul_one]
  abel

/-- Character of `(σ₀σ₁⁻¹)²` on `ρ_{[2,1]}`. -/
def fig8CharStd (q : R) : R := Matrix.trace ((semT1 q * semT2inv q) ^ 2)

/-- Character of `(σ₀σ₁⁻¹)²` on a one-dimensional irrep where every generator
    acts by the scalar `t` (and its inverse by `t - h`). -/
def fig8Char1 (q t : R) : R := (t * (t - heckeH q)) ^ 2

/-- `T₁ T₂⁻¹` on `ρ_{[2,1]}`, entry by entry. -/
theorem semT1_mul_semT2inv {q : R} (hq : q ≠ 0) (hs : q ^ 2 + 1 ≠ 0) :
    semT1 q * semT2inv q =
      !![-q ^ 4 / (q ^ 2 + 1), q;
         -(q ^ 4 + q ^ 2 + 1) / (q * (q ^ 2 + 1) ^ 2), -1 / (q ^ 2 * (q ^ 2 + 1))] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [semT1, semT2inv, semT2, heckeH, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;> ring

/-- **Base case, two-dimensional block:** `χ(4₁, [2,1]) = -1 + 2h² + h⁴`. -/
theorem fig8CharStd_eq {q : R} (hq : q ≠ 0) (hs : q ^ 2 + 1 ≠ 0) :
    fig8CharStd q = -1 + 2 * heckeH q ^ 2 + heckeH q ^ 4 := by
  rw [fig8CharStd, sq, semT1_mul_semT2inv hq hs, Matrix.mul_fin_two, Matrix.trace_fin_two]
  simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.empty_val', Matrix.cons_val_fin_one, heckeH]
  field_simp
  ring

/-- **Base case, one-dimensional blocks:** on the trivial (`t = q`) and sign
    (`t = -q⁻¹`) representations the figure-eight word acts by `1`. -/
theorem fig8Char1_trivial {q : R} (hq : q ≠ 0) : fig8Char1 q q = 1 := by
  simp [fig8Char1, heckeH, hq]

theorem fig8Char1_sign {q : R} (hq : q ≠ 0) : fig8Char1 q (-q⁻¹) = 1 := by
  rw [fig8Char1, heckeH, show -q⁻¹ - (q - q⁻¹) = -q by ring, neg_mul_neg, inv_mul_cancel₀ hq,
    one_pow]

end Seminormal

/-- **Proposition (`prop:figure-eight-branching-rule`).**

    Let `χ` be the character of `4₁ = (σ₀σ₁⁻¹)²` in `ρ_λ`. The word lies in
    `H_3(q)`, so by the branching rule (hypothesis `hbranch`) `χ` is the sum
    over `μ ⊢ 3` of `f^{λ/μ}` times the character of the word in `ρ_μ`. With
    the three base characters `1`, `1`, `-1 + 2h² + h⁴` this is

      `χ = (f^{λ/[3]} + f^{λ/[1³]} - f^{λ/[2,1]}) + f^{λ/[2,1]} (2h² + h⁴)`.

    Stated over any field with `q ≠ 0`, `q² + 1 ≠ 0`; real `q > 1` is an
    instance. -/
-- Ref: [hoefsmit1974]; [leitner2026] §5.11
theorem figure_eight_branching_rule {R : Type*} [Field R] {q : R}
    (hq : q ≠ 0) (hs : q ^ 2 + 1 ≠ 0) (lambda : List ℕ) (chi : R)
    (hbranch : chi = (skewSYTCount [3] lambda : R) * fig8Char1 q q
      + (skewSYTCount [1, 1, 1] lambda : R) * fig8Char1 q (-q⁻¹)
      + (skewSYTCount [2, 1] lambda : R) * fig8CharStd q) :
    chi = ((skewSYTCount [3] lambda : R) + (skewSYTCount [1, 1, 1] lambda : R)
          - (skewSYTCount [2, 1] lambda : R))
        + (skewSYTCount [2, 1] lambda : R) * (2 * heckeH q ^ 2 + heckeH q ^ 4) := by
  rw [hbranch, fig8Char1_trivial hq, fig8Char1_sign hq, fig8CharStd_eq hq hs]
  ring

/-- The q-correction coefficient `b_λ = f^{λ/[2,1]}` is non-negative. -/
theorem figure_eight_b_nonneg (lambda : List ℕ) :
    0 ≤ (skewSYTCount [2, 1] lambda : ℤ) := by
  -- Ref: [hoefsmit1974]
  omega

/-- **b_λ = 0 iff λ is a single row or a single column** (no `[2,1]`
    sub-diagram fits otherwise), for a partition `λ` given as weakly decreasing
    row lengths. Proved: if `[2,1] ⊆ λ` the count is positive
    (`SkewSYT.skewSYTCount_pos`), and `[2,1] ⊄ λ` says exactly that the second
    row is empty or the first row has at most one box.

    Replaces `figure_eight_b_zero_iff_row_or_col_axiom` (2026-12-07), which spoke
    about an opaque count and asserted only one direction. -/
-- Ref: [leitner2026] §5.11; [fulton1997] Proposition 3.1
theorem figure_eight_b_zero_iff_row_or_col (lam : List ℕ)
    (hlam : lam.Pairwise (· ≥ ·)) :
    skewSYTCount [2, 1] lam = 0 ↔ lam.getD 1 0 = 0 ∨ lam.getD 0 0 ≤ 1 := by
  have h21 : [2, 1].Pairwise (· ≥ ·) := by simp
  have hboth : ([2, 1] : List ℕ).Pairwise (· ≥ ·) ∧ lam.Pairwise (· ≥ ·) := ⟨h21, hlam⟩
  unfold skewSYTCount
  rw [dif_pos hboth]
  by_cases hc : Partition.contains ⟨lam, hlam⟩ ⟨[2, 1], h21⟩
  · rw [if_pos hc]
    have hpos := skewSYTCount_pos ⟨lam, hlam⟩ ⟨[2, 1], h21⟩ hc
    have h0 := hc 0
    have h1 := hc 1
    simp only [Partition.part, List.getD] at h0 h1
    simp at h0 h1
    constructor
    · intro h; omega
    · rintro (h | h)
      · simp [List.getD] at h; omega
      · simp [List.getD] at h; omega
  · rw [if_neg hc]
    simp only [true_iff]
    by_contra hrc
    push_neg at hrc
    apply hc
    intro i
    match i with
    | 0 => simp [Partition.part, List.getD] at hrc ⊢; omega
    | 1 => simp [Partition.part, List.getD] at hrc ⊢; omega
    | n + 2 => simp [Partition.part]

/-- The one-directional form the old axiom stated, now a corollary. It needs
    `λ` weakly decreasing: for `[2, 0, 1]` the count is `0` (not a partition)
    and neither alternative holds. -/
theorem row_or_col_degenerate_of_skewSYTCount_eq_zero (lambda : List ℕ) (hsorted : lambda.Pairwise (· ≥ ·)) :
    skewSYTCount [2, 1] lambda = 0 →
    (∀ i, i < lambda.length → i ≥ 1 → lambda[i]! = 0) ∨
    (lambda[0]! ≤ 1) := by
  intro h
  rcases (figure_eight_b_zero_iff_row_or_col lambda hsorted).mp h with h1 | h0
  · left
    intro i hi hi1
    have h1len : 1 < lambda.length := by omega
    have hg : lambda.getD 1 0 = lambda[1] := by
      rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h1len, Option.getD_some]
    rw [getElem!_pos lambda i hi]
    rcases Nat.lt_or_ge 1 i with hlt | hge
    · have := List.pairwise_iff_getElem.mp hsorted 1 i h1len hi hlt
      omega
    · obtain rfl : i = 1 := by omega
      omega
  · right
    cases lambda with
    | nil => simp
    | cons a t => simpa [List.getD] using h0

/-! ## The branching hypothesis, proved for the seminormal representation -/

section Seminormal

open QOU.SchurWeyl.Fig8SeminormalTrace QOU.SchurWeyl.Fig8ClassCount

/-- The chapter's `f^{λ/μ}` is the guarded corner-recursion count of `Fig8ClassCount`. -/
theorem skewSYTCount_eq_skewCount (mu lam : List ℕ) (hmu : mu.Pairwise (· ≥ ·))
    (hlam : lam.Pairwise (· ≥ ·)) : skewSYTCount mu lam = skewCount lam hlam ⟨mu, hmu⟩ := by
  unfold skewSYTCount skewCount
  rw [dif_pos ⟨hmu, hlam⟩]

/-- **`hbranch` holds for the seminormal representation.** Over a field with `q ≠ 0` and
`q⁴ ≠ 1`, for every partition `λ` of at least three, the trace of `(σ₁σ₂⁻¹)²` under
Hoefsmit's seminormal formulas `ρ_λ` for `σ₁, σ₂` (a representation of `H₃` under these
hypotheses, and of `H_n` for generic `q`) is the branching sum over `μ ⊢ 3` of `f^{λ/μ}` times the
character of the word in `ρ_μ`. The proof sorts the standard tableaux of shape `λ` by where
`1, 2, 3` sit (`Fig8SeminormalTrace.fig8Trace_eq`) and counts each class by corner recursion
(`Fig8ClassCount.fig8Trace_ofRowLens`). -/
-- Ref: [hoefsmit1974]; [sagan2001] Proposition 3.7.1
theorem figure_eight_hbranch_seminormal {R : Type*} [Field R] {q : R} (hq : q ≠ 0)
    (h4 : q ^ 4 ≠ 1) (lambda : List ℕ) (hlam : lambda.Pairwise (· ≥ ·))
    (hn : 3 ≤ (YoungDiagram.ofRowLens lambda (List.sortedGE_iff_pairwise.mpr hlam)).cells.card) :
    fig8Trace q hn = (skewSYTCount [3] lambda : R) * fig8Char1 q q
      + (skewSYTCount [1, 1, 1] lambda : R) * fig8Char1 q (-q⁻¹)
      + (skewSYTCount [2, 1] lambda : R) * fig8CharStd q := by
  have hs : q ^ 2 + 1 ≠ 0 := fun h => h4 (by linear_combination (q ^ 2 - 1) * h)
  have hu : IsUnit (1 - q ^ 4) := (sub_ne_zero.mpr (Ne.symm h4)).isUnit
  rw [fig8Trace_ofRowLens lambda hlam hq.isUnit hu hn, fig8Char1_trivial hq, fig8Char1_sign hq,
    fig8CharStd_eq hq hs, Ring.inverse_eq_inv',
    skewSYTCount_eq_skewCount [3] lambda (by decide) hlam,
    skewSYTCount_eq_skewCount [1, 1, 1] lambda (by decide) hlam,
    skewSYTCount_eq_skewCount [2, 1] lambda (by decide) hlam]
  simp only [heckeH, pRow, pCol, pHook]
  push_cast; ring

/-- **`prop:figure-eight-branching-rule` with no hypothesis**, for the seminormal
representation: `tr ρ_λ((σ₁σ₂⁻¹)²) = (f^{λ/[3]} + f^{λ/[1³]} - f^{λ/[2,1]})
+ f^{λ/[2,1]}(2h² + h⁴)` over a field with `q ≠ 0`, `q⁴ ≠ 1`. -/
-- Ref: [hoefsmit1974]; [leitner2026] §5.11
theorem figure_eight_branching_rule_seminormal {R : Type*} [Field R] {q : R} (hq : q ≠ 0)
    (h4 : q ^ 4 ≠ 1) (lambda : List ℕ) (hlam : lambda.Pairwise (· ≥ ·))
    (hn : 3 ≤ (YoungDiagram.ofRowLens lambda (List.sortedGE_iff_pairwise.mpr hlam)).cells.card) :
    fig8Trace q hn = ((skewSYTCount [3] lambda : R) + (skewSYTCount [1, 1, 1] lambda : R)
          - (skewSYTCount [2, 1] lambda : R))
        + (skewSYTCount [2, 1] lambda : R) * (2 * heckeH q ^ 2 + heckeH q ^ 4) :=
  figure_eight_branching_rule hq (fun h => h4 (by linear_combination (q ^ 2 - 1) * h)) lambda _
    (figure_eight_hbranch_seminormal hq h4 lambda hlam hn)

end Seminormal

end QOU.BraidKnot
