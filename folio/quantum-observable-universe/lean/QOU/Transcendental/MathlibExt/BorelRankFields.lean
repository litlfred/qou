import QOU.MathlibExt.BorelRankTheorem

/-!
# Borel's rank theorem in one statement, and the indecomposable part

* `KTheory.borel_rank_theorem`: Borel's formula for Quillen's K-groups of a domain `R` of
  characteristic zero that is finite over `ℤ`, and for its field of fractions, with the same `r₁`
  and `r₂`.
* `KTheory.Indecomposable`: the quotient of `K_i(R) ⊗ ℚ` by all products that have a factor of
  positive even degree. A product of two classes of positive degrees with odd total degree has such a
  factor, so for `i` odd this is the indecomposable part, whatever the products are.
* `KTheory.QuillenRankTheorem.finrank_indecomposable`: it has the same dimension as `K_i(R) ⊗ ℚ`.
-/

open Module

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
