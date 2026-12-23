import QOU.Observations.BorelPartialResolution
import QOU.Transcendental.MathlibExt.BorelRankFields

/-!
# The K-groups of four number fields

`borel_partial_resolution_kGroups` applies Borel's rank theorem to `ℚ(ζ₃) = ℚ(ζ₆)`, `ℚ(ζ₄) = ℚ(i)`,
`ℚ(ζ₅)` and the field of `x⁵ - 5x - 1`: the dimensions of `K_3` and `K_5` and of their indecomposable
parts.
-/

open NumberField NumberField.InfinitePlace Module

namespace QOU.AppendixSurreals.BorelPartialResolution

open KTheory

-- Mathlib's own build setting; the `ℤ`-module structure on the unit groups is not found without it.
set_option maxSynthPendingDepth 3 in
/-- **The K-groups `K_3` and `K_5` of the four fields.** Both groups and their indecomposable parts
have the rational dimensions `1, 1` for `ℚ(ζ₃) = ℚ(ζ₆)` and `ℚ(ζ₄) = ℚ(i)`, `2, 2` for `ℚ(ζ₅)`, and
`1, 4` for the field of `x⁵ - 5x - 1`. The first clause is the dimension of the indecomposable part
of `K_{2n-1}` for every number field and every `n ≥ 2`. The signatures, the irreducibility of the
quintic and the ranks of the unit groups are part of the statement. -/
theorem borel_partial_resolution_kGroups :
    (∀ (R K : Type) [CommRing R] [IsNumberOrder R] [CommRing K] [Algebra R K] [IsFractionRing R K]
      (n : ℕ), 2 ≤ n → ∀ (W : ℕ → Type) [∀ m, AddCommGroup (W m)] [∀ m, Module ℚ (W m)]
      (μ : ∀ m, QuillenK K (2 * (m + 1)) →ₗ[ℚ] W m →ₗ[ℚ] QuillenK K (2 * n - 1)),
      finrank ℚ (Indecomposable K (2 * n - 1) μ) =
        BorelRank.borelRankPredicted n (ComplexHoms.realCount K) (ComplexHoms.pairCount K)) ∧
    (nrRealPlaces (CyclotomicField 3 ℚ) = 0 ∧ nrComplexPlaces (CyclotomicField 3 ℚ) = 1 ∧
      HasRanks (CyclotomicField 3 ℚ) 1 1) ∧
    (nrRealPlaces (CyclotomicField 4 ℚ) = 0 ∧ nrComplexPlaces (CyclotomicField 4 ℚ) = 1 ∧
      HasRanks (CyclotomicField 4 ℚ) 1 1) ∧
    (nrRealPlaces (CyclotomicField 5 ℚ) = 0 ∧ nrComplexPlaces (CyclotomicField 5 ℚ) = 2 ∧
      HasRanks (CyclotomicField 5 ℚ) 2 2) ∧
    (Irreducible bringQ ∧ finrank ℚ BringField = 5 ∧ nrRealPlaces BringField = 3 ∧
      nrComplexPlaces BringField = 1 ∧ HasRanks BringField 1 4) ∧
    (finrank ℤ (Additive ((𝓞 (CyclotomicField 3 ℚ))ˣ ⧸ Units.torsion _)) = 0 ∧
    finrank ℤ (Additive ((𝓞 (CyclotomicField 5 ℚ))ˣ ⧸ Units.torsion _)) = 1 ∧
    finrank ℤ (Additive ((𝓞 (CyclotomicField 4 ℚ))ˣ ⧸ Units.torsion _)) = 0 ∧
    finrank ℤ (Additive ((𝓞 BringField)ˣ ⧸ Units.torsion _)) = 3) := by
  have h₃ := (quillenRankTheorem_fraction (𝓞 (CyclotomicField 3 ℚ)) (CyclotomicField 3 ℚ)).hasRanks
  have h₄ := (quillenRankTheorem_fraction (𝓞 (CyclotomicField 4 ℚ)) (CyclotomicField 4 ℚ)).hasRanks
  have h₅ := (quillenRankTheorem_fraction (𝓞 (CyclotomicField 5 ℚ)) (CyclotomicField 5 ℚ)).hasRanks
  have hB := (quillenRankTheorem_fraction (𝓞 BringField) BringField).hasRanks
  have c₃ := ComplexHoms.counts_eq_places (K := CyclotomicField 3 ℚ) inferInstance inferInstance
  have c₄ := ComplexHoms.counts_eq_places (K := CyclotomicField 4 ℚ) inferInstance inferInstance
  have c₅ := ComplexHoms.counts_eq_places (K := CyclotomicField 5 ℚ) inferInstance inferInstance
  have cB := ComplexHoms.counts_eq_places (K := BringField) inferInstance inferInstance
  obtain ⟨r₃, s₃⟩ := cyclotomic3_signature
  obtain ⟨r₄, s₄⟩ := cyclotomic4_signature
  obtain ⟨r₅, s₅⟩ := cyclotomic5_signature
  rw [c₃.1, c₃.2, r₃, s₃] at h₃
  rw [c₄.1, c₄.2, r₄, s₄] at h₄
  rw [c₅.1, c₅.2, r₅, s₅] at h₅
  rw [cB.1, cB.2, bringField_nrRealPlaces, bringField_nrComplexPlaces] at hB
  exact ⟨fun R K _ _ _ _ _ n hn W _ _ μ => ((quillenRankTheorem_fraction R K).finrank_indecomposable
    _ μ).trans ((quillenRankTheorem_fraction R K).2 n hn).2,
    ⟨r₃, s₃, h₃⟩, ⟨r₄, s₄, h₄⟩, ⟨r₅, s₅, h₅⟩, 
    ⟨bringQ_irreducible, bringField_finrank, bringField_nrRealPlaces, bringField_nrComplexPlaces, hB⟩,
    unit_ranks_table⟩

end QOU.AppendixSurreals.BorelPartialResolution
