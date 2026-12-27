import QOU.MathlibExt.BorelRankTheorem

/-!
# Borel's rank theorem in one statement

`KTheory.borel_rank_theorem`: Borel's formula for Quillen's K-groups of a domain `R` of characteristic
zero that is finite over `ℤ`, and for its field of fractions, with the same `r₁` and `r₂`.
-/

namespace KTheory

/-- **Borel's rank theorem.** Let `R` be a domain of characteristic zero that is finite over `ℤ`, and
`K` its field of fractions. For `n ≥ 1` the spaces `K_{2n}(R) ⊗ ℚ` and `K_{2n}(K) ⊗ ℚ` are zero. For
`n ≥ 2` the spaces `K_{2n-1}(R) ⊗ ℚ` and `K_{2n-1}(K) ⊗ ℚ` have dimension `r₂` for `n` even and
`r₁ + r₂` for `n` odd, where `r₁` counts the real homomorphisms `R → ℂ` and `r₂` the conjugate
pairs of the others. -/
theorem borel_rank_theorem (R K : Type) [CommRing R] [IsNumberOrder R] [CommRing K] [Algebra R K]
    [IsFractionRing R K] :
    BorelRanks (QuillenK R) (ComplexHoms.realCount R) (ComplexHoms.pairCount R) ∧
      BorelRanks (QuillenK K) (ComplexHoms.realCount R) (ComplexHoms.pairCount R) := by
  refine ⟨quillenRankTheorem R, ?_⟩
  rw [← ComplexHoms.realCount_eq R K, ← ComplexHoms.pairCount_eq R K]
  exact quillenRankTheorem_fraction R K

end KTheory
