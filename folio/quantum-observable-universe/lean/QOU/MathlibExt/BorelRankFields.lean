import QOU.MathlibExt.BorelRankTheorem
import QOU.Observations.BorelPartialResolution

/-!
# Borel's rank theorem in one statement, and the K-groups of four number fields

* `KTheory.borel_rank_theorem`: Borel's formula for Quillen's K-groups of a domain `R` of
  characteristic zero that is finite over `ℤ`, and for its field of fractions, with the same `r₁`
  and `r₂`.
* `KTheory.Indecomposable`: the quotient of `K_i(R) ⊗ ℚ` by all products that have a factor of
  positive even degree. A product of two classes of positive degrees with odd total degree has such a
  factor, so for `i` odd this is the indecomposable part, whatever the products are.
* `KTheory.QuillenRankTheorem.finrank_indecomposable`: it has the same dimension as `K_i(R) ⊗ ℚ`.
* `QOU.AppendixSurreals.BorelPartialResolution.borel_partial_resolution_kGroups`: the dimensions of
  `K_3` and `K_5` for `ℚ(ζ₃) = ℚ(ζ₆)`, `ℚ(ζ₄) = ℚ(i)`, `ℚ(ζ₅)` and the field of `x⁵ - 5x - 1`.
-/

open NumberField NumberField.InfinitePlace Module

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

variable {R : Type} [CommRing R]

/-- The quotient of `K_i(R) ⊗ ℚ` by the values of given products `μ m` of `K_{2m+2}(R) ⊗ ℚ` with
spaces `W m`. -/
abbrev Indecomposable (R : Type) [CommRing R] (i : ℕ) {W : ℕ → Type} [∀ m, AddCommGroup (W m)]
    [∀ m, Module ℚ (W m)] (μ : ∀ m, QuillenK R (2 * (m + 1)) →ₗ[ℚ] W m →ₗ[ℚ] QuillenK R i) : Type :=
  QuillenK R i ⧸ Submodule.span ℚ {z | ∃ m x y, μ m x y = z}

/-- Products with a factor of positive even degree vanish rationally, so the indecomposable part has
the full dimension. -/
theorem QuillenRankTheorem.finrank_indecomposable (h : QuillenRankTheorem R) (i : ℕ) {W : ℕ → Type}
    [∀ m, AddCommGroup (W m)] [∀ m, Module ℚ (W m)]
    (μ : ∀ m, QuillenK R (2 * (m + 1)) →ₗ[ℚ] W m →ₗ[ℚ] QuillenK R i) :
    finrank ℚ (Indecomposable R i μ) = finrank ℚ (QuillenK R i) := by
  have h₀ : Submodule.span ℚ {z | ∃ m x y, μ m x y = z} = ⊥ := by
    rw [Submodule.span_eq_bot]
    rintro z ⟨m, x, y, rfl⟩
    have := h.1 (m + 1) (Nat.le_add_left _ _)
    rw [Subsingleton.elim x 0, map_zero, LinearMap.zero_apply]
  exact (Submodule.quotEquivOfEqBot _ h₀).finrank_eq

/-- `K_3(R) ⊗ ℚ` and `K_5(R) ⊗ ℚ` have dimensions `a` and `b`, and so have their indecomposable
parts. -/
def HasRanks (R : Type) [CommRing R] (a b : ℕ) : Prop :=
  (finrank ℚ (QuillenK R 3) = a ∧ finrank ℚ (QuillenK R 5) = b) ∧
    ∀ (W : ℕ → Type) [∀ m, AddCommGroup (W m)] [∀ m, Module ℚ (W m)],
      (∀ μ : ∀ m, QuillenK R (2 * (m + 1)) →ₗ[ℚ] W m →ₗ[ℚ] QuillenK R 3,
        finrank ℚ (Indecomposable R 3 μ) = a) ∧
      ∀ μ : ∀ m, QuillenK R (2 * (m + 1)) →ₗ[ℚ] W m →ₗ[ℚ] QuillenK R 5,
        finrank ℚ (Indecomposable R 5 μ) = b

theorem QuillenRankTheorem.hasRanks (h : QuillenRankTheorem R) :
    HasRanks R (ComplexHoms.pairCount R) (ComplexHoms.realCount R + ComplexHoms.pairCount R) := by
  have h₃ : finrank ℚ (QuillenK R 3) = ComplexHoms.pairCount R := (h.2 2 le_rfl).2
  have h₅ : finrank ℚ (QuillenK R 5) = ComplexHoms.realCount R + ComplexHoms.pairCount R :=
    (h.2 3 (by omega)).2
  exact ⟨⟨h₃, h₅⟩, fun W _ _ => ⟨fun μ => (h.finrank_indecomposable 3 μ).trans h₃,
    fun μ => (h.finrank_indecomposable 5 μ).trans h₅⟩⟩

end KTheory

namespace QOU.AppendixSurreals.BorelPartialResolution

open KTheory

-- Mathlib's own build setting; the `ℤ`-module structure on the unit groups is not found without it.
set_option maxSynthPendingDepth 3 in
/-- **The K-groups `K_3` and `K_5` of the four fields.** Both groups and their indecomposable parts
have the rational dimensions `1, 1` for `ℚ(ζ₃) = ℚ(ζ₆)` and `ℚ(ζ₄) = ℚ(i)`, `2, 2` for `ℚ(ζ₅)`, and
`1, 4` for the field of `x⁵ - 5x - 1`. The first clause is the dimension of the indecomposable part
of `K_{2n-1}` for every number field and every `n ≥ 2`. The signatures, the irreducibility of the quintic and the
ranks of the unit groups are part of the statement. -/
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
    _ μ).trans ((quillenRankTheorem_fraction R K).2 n hn).2, ⟨r₃, s₃, h₃⟩, ⟨r₄, s₄, h₄⟩, ⟨r₅, s₅, h₅⟩, ⟨bringQ_irreducible, bringField_finrank,
    bringField_nrRealPlaces, bringField_nrComplexPlaces, hB⟩, unit_ranks_table⟩

end QOU.AppendixSurreals.BorelPartialResolution
