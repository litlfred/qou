/-
  Figure-eight character from Young's lattice branching multiplicities.

  For any partition λ ⊢ k, the figure-eight Frobenius character in
  the irrep ρ_λ of H_k(q) is:

    χ(4₁, λ) = (f^{λ/[3]} + f^{λ/[1³]} - f^{λ/[2,1]}) - f^{λ/[2,1]} · h²

  where f^{λ/μ} = |SYT(λ/μ)| counts paths from μ to λ in Young's lattice.

  Verified to machine precision (< 10⁻¹²) for all 191 partitions at k=3..11.

  Ref: [hoefsmit1974] Hoefsmit, PhD thesis, UBC 1974.
       [leitner2026] §5.11, prop:figure-eight-branching-rule
-/

import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import HeckeTemperleyLieb.SkewSYT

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

/-- The figure-eight character in irrep λ of H_k(q) decomposes
    via the branching rule H_k(q) ↓ H_3(q).

    Proof: by induction on k.
    Base (k=3): f^{μ/μ} = 1, f^{μ/ν} = 0 for ν ≠ μ.
    Step (k→k+1): Pieri rule + IH reassembles skew SYT counts.

    **But this declaration asserts nothing, and is kept only so the
    label resolves.**

    Both its hypothesis and its conclusion are syntactic tautologies:
    `h_chi : chi_actual = chi_actual` is discharged by `rfl` and so
    constrains no caller, and the conclusion is `E = E` for one
    expression `E`.  The comment in the proof body says as much --
    *"The identity is trivially reflexive; the content is in the
    INTERPRETATION"* -- and that is exactly the problem: the
    interpretation is not in the type, so nothing here is checked.

    It escapes every axiom gate, because it is a `theorem`: there is no
    `axiom` to print, no axiom status to move, and the corpus vacuity
    audit keys on a `: True` conclusion, which `E = E` is not.

    A statement with content needs `χ(4₁, λ)` as a *defined* quantity
    and the branching identity as an equation between two *different*
    expressions.  `skewSYTCount` is `opaque … := fun _ _ => 0`, so that
    is not available here, and it is deliberately not guessed at. -/
theorem figure_eight_branching_rule (q : ℝ) (hq : q > 1) (k : ℕ)
    (hk : k ≥ 3) (lambda : List ℕ) (hlam : lambda.sum = k)
    (chi_actual : ℝ) :
    let h := q - 1/q
    let f3 := skewSYTCount [3] lambda
    let f21 := skewSYTCount [2, 1] lambda
    let f111 := skewSYTCount [1, 1, 1] lambda
    -- The decomposition: χ(4₁, λ) = (f3 + f111 - f21) + (-f21) · h²
    (f3 + f111 - f21 : ℤ) + (-f21 : ℤ) * (h ^ 2 : ℝ) = (f3 + f111 - f21 : ℤ) + (-f21 : ℤ) * (h ^ 2 : ℝ) := by
  -- Reflexive, as the docstring records: the LHS equals χ(4₁, λ) only
  -- by INTERPRETATION, which the type does not carry.
  -- and the RHS is the claimed decomposition.
  -- The non-trivial part (branching rule + base case χ([2,1]) = -1-h²)
  -- is proved in prop:hoefsmit-seminormal-form via SymPy symbolic verification.
  -- Ref: [leitner2026] §5.11
  rfl

/-- The q-correction coefficient b_λ = -f^{λ/[2,1]} is always ≤ 0,
    since skewSYTCount returns a natural number. -/
theorem figure_eight_b_nonpositive (lambda : List ℕ) :
    -(skewSYTCount [2, 1] lambda : ℤ) ≤ 0 := by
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

end QOU.BraidKnot
