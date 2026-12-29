import Mathlib.Combinatorics.Young.YoungDiagram

/-!
# Wenzl's `(k, l)`-diagrams

* `IsKLDiagram`: a Young diagram with at most `k` rows and `λ_1 - λ_k ≤ l - k`.
* `isKLDiagram_iff`: the same without subtraction, `λ_1 + k ≤ λ_k + l`.
* `isKLDiagram_two_iff`: for `k = 2`, at most two rows and `λ_1 - λ_2 ≤ l - 2`.

They label the simple modules of the semisimple quotient of the Hecke algebra of type `A` at a
primitive `l`-th root of unity in Wenzl's paper.

-- Ref: [wenzl1988] Definition 2.4
-/

set_option autoImplicit false

namespace MathlibExt

/-- A Young diagram `λ` is a `(k, l)`-diagram if it has at most `k` rows and `λ_1 - λ_k ≤ l - k`.
The row `λ_i` of the source has the index `i - 1`. The source assumes `1 ≤ k ≤ l - 1`. -/
structure IsKLDiagram (k l : ℕ) (lam : YoungDiagram) : Prop where
  rows : lam.colLen 0 ≤ k
  width : (lam.rowLen 0 : ℤ) - lam.rowLen (k - 1) ≤ (l : ℤ) - k

/-- **Wenzl's `(k, l)`-diagrams**, without subtraction. "At most `k` rows" says that the row `k + 1`
is empty.

Cited result: wenzl1988#definition:2.4 -/
theorem isKLDiagram_iff {k l : ℕ} {lam : YoungDiagram} :
    IsKLDiagram k l lam ↔ lam.rowLen k = 0 ∧ lam.rowLen 0 + k ≤ lam.rowLen (k - 1) + l := by
  have h : lam.colLen 0 ≤ k ↔ lam.rowLen k = 0 := by
    rw [← not_iff_not, not_le, ← YoungDiagram.mem_iff_lt_colLen, YoungDiagram.mem_iff_lt_rowLen]
    omega
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h.1 h1, by omega⟩
  · rintro ⟨h1, h2⟩; exact ⟨h.2 h1, by omega⟩

/-- For two rows, with natural subtraction: the form in which the diagrams at level `l - 2` of
`SU(2)` are listed. -/
theorem isKLDiagram_two_iff {l : ℕ} (hl : 2 ≤ l) {lam : YoungDiagram} :
    IsKLDiagram 2 l lam ↔ lam.colLen 0 ≤ 2 ∧ lam.rowLen 0 - lam.rowLen 1 ≤ l - 2 := by
  constructor
  · rintro ⟨h1, h2⟩
    simp only [Nat.add_one_sub_one] at h2
    exact ⟨h1, by omega⟩
  · rintro ⟨h1, h2⟩
    refine ⟨h1, ?_⟩
    simp only [Nat.add_one_sub_one]
    omega

end MathlibExt
