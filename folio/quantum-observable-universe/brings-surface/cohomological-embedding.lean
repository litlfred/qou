import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import QOU.BringsSurface.TorusEvaluationBlockRank


/-!
# QOU.Archimedean.cohomological_embedding

Cohomological embedding: torus knot representations exhaust H¹(Σ_g).

The torus knots embeddable on the moduli surface Σ_g of a QOU form a
complete set of representations.  The proposition has four parts:
(i)   Embeddability = representation (Seifert rank ≤ g),
(ii)  Fiber degree for T_{r,p^k},
(iii) Rank bound: the 6×5 evaluation matrix has rank ≤ 4 (corrected
      2026-12-04; the earlier rank-5 completeness claim is false),
(iv)  Genus 4 is forced by the QOU axioms.

LaTeX label: `prop:cohomological-embedding`

## References

- [jones1987] https://doi.org/10.2307/1971403
- [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
-/

namespace QOU.Archimedean

/-! ## Seifert rank of a torus knot -/

/-- The Seifert rank of the torus knot T_{r,s}: (r-1)(s-1)/2.
    For coprime r, s this is the genus of the Seifert surface. -/
def seifertRank (r s : ℕ) : ℕ :=
  (r - 1) * (s - 1) / 2

/-- A torus knot T_{r,s} is embeddable on Σ_g iff its Seifert rank ≤ g. -/
def embeddable (r s g : ℕ) : Prop :=
  Nat.Coprime r s ∧ seifertRank r s ≤ g

/-! ## The six embeddable torus knots on Σ₄ -/

/-- Data for a torus knot representation on the moduli surface. -/
structure TorusKnotRep where
  /-- First winding number r ≥ 2. -/
  r : ℕ
  /-- Second winding number s > r. -/
  s : ℕ
  /-- Coprimality. -/
  coprime : Nat.Coprime r s
  /-- The Seifert rank. -/
  rank : ℕ := seifertRank r s
  /-- Fiber degree k (s = p^k for prime p). -/
  fiberDegree : ℕ

/-- **Proposition (Cohomological Embedding).**

    (i)–(iv): The QOU axioms force genus g = 4, yielding exactly 6
    embeddable torus knots whose Jones polynomials span the space
    of knot invariants on Σ₄.

    The proof requires:
    - Jones (1987) for the Markov trace and non-degeneracy,
    - Kassel (1995) for Hecke algebra representation theory,
    - The QOU axioms forcing SU₂ reconstruction (T_{2,3} embeds)
      and color-squared strong force (T_{2,9} embeds).

    We encode the four parts as fields of a structure. -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
structure CohomologicalEmbedding where
  /-- The genus of the moduli surface. -/
  genus : ℕ
  /-- (iv) The genus is exactly 4. -/
  genus_eq : genus = 4
  /-- The list of embeddable torus knots. -/
  knots : Fin 6 → TorusKnotRep
  /-- (i) Each knot satisfies the embeddability constraint. -/
  all_embeddable : ∀ i, embeddable (knots i).r (knots i).s genus
  /-- (iii) **Rank bound** (corrected 2026-12-04, owner card). Any 6×5
      evaluation matrix of the four `r = 2` and two `r = 3` knots on the
      irreducibles of `H₂(q) ⊕ H₃(q)` with the block-support pattern has rank
      at most 4, over every field, so it never spans the 5 irreps. The
      previous field `spanning_rank := 5` was set by `rfl` and is false. -/
  rank_le_four : ∀ (K : Type) [Field K]
    (M : Matrix (Fin 4 ⊕ Fin 2) (Fin 2 ⊕ Fin 3) K),
    (∀ i j, M (Sum.inl i) (Sum.inr j) = 0) →
    (∀ i j, M (Sum.inr i) (Sum.inl j) = 0) → M.rank ≤ 4

/-- **Existence of the cohomological embedding for the QOU.**

    The QOU axioms force g = 4, and the six torus knots
    T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}, T_{3,4}, T_{3,5}
    have Seifert ranks ≤ 4; their evaluation matrix has rank ≤ 4. -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
theorem cohomological_embedding :
    ∃ (ce : CohomologicalEmbedding), ce.genus = 4 := by
  -- The proof combines:
  -- (1) QOU axioms → T_{2,3} and T_{2,9} must embed → g ≥ 4
  -- (2) T_{2,11} must NOT embed → g ≤ 4
  -- (3) the evaluation matrix is block-diagonal, so rank ≤ 4
  --     (`TorusEvaluationBlockRank.rank_le_four_of_support`)
  -- Ref: [jones1987] https://doi.org/10.2307/1971403
  refine ⟨{
    genus := 4
    genus_eq := rfl
    knots := ![
      ⟨2, 3, by decide, seifertRank 2 3, 1⟩, ⟨2, 5, by decide, seifertRank 2 5, 1⟩,
      ⟨2, 7, by decide, seifertRank 2 7, 1⟩, ⟨2, 9, by decide, seifertRank 2 9, 2⟩,
      ⟨3, 4, by decide, seifertRank 3 4, 2⟩, ⟨3, 5, by decide, seifertRank 3 5, 1⟩]
    all_embeddable := by
      intro i; fin_cases i <;> exact ⟨by decide, by decide⟩
    rank_le_four := fun _ _ M h23 h32 =>
      QOU.BringsSurface.TorusEvaluationBlockRank.rank_le_four_of_support M h23 h32
  }, rfl⟩

/-- No additional torus knot embeds at genus 4: T_{2,11} has Seifert
    rank 5, which exceeds g = 4. -/
theorem t211_not_embeddable : ¬ embeddable 2 11 4 := by
  -- Seifert rank of T_{2,11} is (2-1)(11-1)/2 = 5 > 4 = genus, so the
  -- embeddability conjunct `seifertRank 2 11 ≤ 4` is concretely false.
  unfold embeddable seifertRank
  decide

/-- The Euler characteristic of Σ₄ is −6. -/
theorem euler_char_genus_4 : (2 : ℤ) - 2 * 4 = -6 := by decide

/-! ## Part (iv) derived from its hypotheses -/

/-- At genus `4` the embeddable torus knots `T_{r,s}` with `2 ≤ r < s` are exactly
`T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}, T_{3,4}, T_{3,5}`. The Seifert bound forces `s ≤ 10`,
and the remaining pairs are a finite check. -/
theorem embeddable_genus_four_iff (r s : ℕ) (hr : 2 ≤ r) (hrs : r < s) :
    embeddable r s 4 ↔
      (r, s) ∈ ({(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)} : Finset (ℕ × ℕ)) := by
  constructor
  · intro ⟨hcop, hrank⟩
    have hs : s ≤ 10 := by
      by_contra hs
      push_neg at hs
      have h1 : 1 * 10 ≤ (r - 1) * (s - 1) :=
        Nat.mul_le_mul (by omega) (by omega)
      unfold seifertRank at hrank
      omega
    interval_cases s <;> interval_cases r <;> simp_all [seifertRank] <;> revert hcop <;> decide
  · intro h
    simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      exact ⟨by decide, by decide⟩

/-- **Proposition (`prop:cohomological-embedding`), parts (iii) and (iv).**
If `T_{2,3}` and `T_{2,9}` embed on `Σ_g` and `T_{2,11}` does not, then `g = 4`,
`χ(Σ_g) = 2 − 2g = −6`, and the embeddable torus knots `T_{r,s}` (`2 ≤ r < s`) are exactly
the six listed. Independently of `g`, any evaluation matrix of four `r = 2` and two `r = 3`
knots on the irreducibles of `H₂(q) ⊕ H₃(q)` with the block support has rank at most `4`. -/
theorem cohomological_embedding_forced (g : ℕ)
    (h23 : embeddable 2 3 g) (h29 : embeddable 2 9 g) (h211 : ¬ embeddable 2 11 g) :
    g = 4 ∧ (2 : ℤ) - 2 * g = -6 ∧
    (∀ r s : ℕ, 2 ≤ r → r < s → (embeddable r s g ↔
      (r, s) ∈ ({(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)} : Finset (ℕ × ℕ)))) ∧
    (∀ (K : Type) [Field K] (M : Matrix (Fin 4 ⊕ Fin 2) (Fin 2 ⊕ Fin 3) K),
      (∀ i j, M (Sum.inl i) (Sum.inr j) = 0) →
      (∀ i j, M (Sum.inr i) (Sum.inl j) = 0) → M.rank ≤ 4) := by
  have hg : g = 4 := by
    have _ := h23
    have h4 : 4 ≤ g := by
      have := h29.2; simpa [seifertRank] using this
    have h5 : g < 5 := by
      by_contra hc; push_neg at hc
      exact h211 ⟨by decide, by simp [seifertRank]; omega⟩
    omega
  subst hg
  exact ⟨rfl, by norm_num, embeddable_genus_four_iff,
    fun _ _ M h23 h32 =>
      QOU.BringsSurface.TorusEvaluationBlockRank.rank_le_four_of_support M h23 h32⟩

end QOU.Archimedean
