import QOU.Core.QDifferentialGeometry
import QOU.Core.DiracPowerExpansion
import QOU.PreTranscription.T2OddDirac

/-!
# QOU.CategoricalDiracOddPair — the two-term Dirac operator and the odd pair

Importable home for the link between the two readings of the categorical Dirac operator.

* `CategoricalDirac.reebTerm`: the Reeb term `ι_ξ∇ = ∇ ≫ (A ◁ ι) ≫ μ : A ⟶ A`.
* `CategoricalDirac.reebTerm_eq_even_laplacian`: the Reeb term is the `A`-block of the square of
  the odd Dirac operator of the pair `(∇, (A ◁ ι) ≫ μ)` (`MathlibExt.OddDirac.oddDirac_sq`), i.e.
  the even Laplacian `x₊ ≫ x₋` of that pair.
* `CategoricalDiracOperatorWithContraction.reeb_eq_even_laplacian`: the same for the Reeb term of
  any categorical Dirac operator with its interior product.
* `CategoricalDiracOperator.dirac_eq_twoTerm`: in the `R`-algebra `End A`, the Dirac morphism is
  the two-term operator `QOU.DiracPowerExpansion.twoTerm q⁻¹ (1 − q⁻¹) N P`, so the power
  expansions of `QOU.DiracPowerExpansion` apply to it (`dirac_sq`).

Until 2026-12-19 the first two lived only in the content-block file
`categorical-dirac-operator-exists.lean`, which no library module can import, and
`QOU.DiracPowerExpansion` was tied to no categorical declaration (audit
`docs/audits/2026-12-19-dirac-operator-usage-audit.md` §3.2).

Generic `R`, no transcription functor, no dagger (§7c; owner ruling 2026-12-10).

## References

- [leitner2026] dynamics-of-the-vacuum/categorical-dirac-operator
- [connes1994] Noncommutative Geometry
-/

set_option autoImplicit false

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

section

variable {R : Type*} [CommRing R]
    {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear R C]

/-- The Reeb term `ι_ξ∇ = μ ∘ (1_A ⊗ ι_ξ) ∘ ∇ : A → A` of a connection, for an
interior product `ι_ξ : Ω¹ → A`. -/
def CategoricalDirac.reebTerm {fh : FrobeniusHopfData C}
    (connection : CategoricalConnection C fh) (iota : connection.Omega1 ⟶ fh.obj) :
    fh.obj ⟶ fh.obj :=
  connection.nabla ≫ (fh.obj ◁ iota) ≫ fh.mul

/-- **The Reeb term is the even Laplacian of an odd pair.** For any biproduct presentation
`b` of `A ⊕ (A ⊗ Ω¹)`, the `A`-block of the square of the odd Dirac operator of the pair
`(∇, (1_A ⊗ ι) ≫ μ)` is the Reeb term `∇ ≫ (1_A ⊗ ι) ≫ μ`. -/
theorem CategoricalDirac.reebTerm_eq_even_laplacian {fh : FrobeniusHopfData C}
    (connection : CategoricalConnection C fh) (iota : connection.Omega1 ⟶ fh.obj)
    (b : CategoryTheory.Limits.BinaryBicone fh.obj (fh.obj ⊗ connection.Omega1)) :
    b.inl ≫ (QOU.PreTranscription.T2OddDirac.oddDirac b connection.nabla
        ((fh.obj ◁ iota) ≫ fh.mul) ≫
      QOU.PreTranscription.T2OddDirac.oddDirac b connection.nabla
        ((fh.obj ◁ iota) ≫ fh.mul)) ≫ b.fst =
      CategoricalDirac.reebTerm connection iota := by
  rw [QOU.PreTranscription.T2OddDirac.oddDirac_sq]
  simp only [CategoryTheory.Preadditive.add_comp, CategoryTheory.Category.assoc,
    CategoryTheory.Limits.BinaryBicone.inl_fst_assoc, CategoryTheory.Limits.BinaryBicone.inl_fst,
    CategoryTheory.Limits.BinaryBicone.inr_fst, CategoryTheory.Category.comp_id,
    CategoryTheory.Limits.comp_zero, add_zero]
  rfl

/-- **The Reeb term of a categorical Dirac operator with contraction is an even Laplacian.**
For `D` with interior product `ι` and any biproduct presentation `b` of `A ⊕ (A ⊗ Ω¹)`,
`D.reeb` is the `A`-block of the square of the odd Dirac operator of `(∇, (1_A ⊗ ι) ≫ μ)`. -/
theorem CategoricalDiracOperatorWithContraction.reeb_eq_even_laplacian
    {fh : FrobeniusHopfData C} (D : CategoricalDiracOperatorWithContraction R C fh)
    (b : CategoryTheory.Limits.BinaryBicone fh.obj (fh.obj ⊗ D.connection.Omega1)) :
    D.reeb = b.inl ≫ (QOU.PreTranscription.T2OddDirac.oddDirac b D.connection.nabla
        ((fh.obj ◁ D.iota) ≫ fh.mul) ≫
      QOU.PreTranscription.T2OddDirac.oddDirac b D.connection.nabla
        ((fh.obj ◁ D.iota) ≫ fh.mul)) ≫ b.fst := by
  rw [CategoricalDirac.reebTerm_eq_even_laplacian, D.reeb_formula]
  rfl

/-- **The Dirac morphism is the two-term operator of `QOU.DiracPowerExpansion`.** In the
`R`-algebra `End A`, `𝒟 = twoTerm q⁻¹ (1 − q⁻¹) N P`. -/
theorem CategoricalDiracOperator.dirac_eq_twoTerm {fh : FrobeniusHopfData C}
    (D : CategoricalDiracOperator R C fh) :
    (CategoryTheory.End.of D.dirac) =
      QOU.DiracPowerExpansion.twoTerm D.qinv (1 - D.qinv)
        (CategoryTheory.End.of D.nablaEndo) (CategoryTheory.End.of D.reeb) := by
  rw [D.dirac_formula]
  rfl

/-- **The square of the categorical Dirac operator**, read off `twoTerm_sq`: in `End A`,
`𝒟² = q⁻² N² + q⁻¹(1 − q⁻¹)(N P + P N) + (1 − q⁻¹)² P²`. -/
theorem CategoricalDiracOperator.dirac_sq {fh : FrobeniusHopfData C}
    (D : CategoricalDiracOperator R C fh) :
    (CategoryTheory.End.of D.dirac) ^ 2 =
      D.qinv ^ 2 • (CategoryTheory.End.of D.nablaEndo) ^ 2 +
        (D.qinv * (1 - D.qinv)) •
          (CategoryTheory.End.of D.nablaEndo * CategoryTheory.End.of D.reeb +
            CategoryTheory.End.of D.reeb * CategoryTheory.End.of D.nablaEndo) +
        (1 - D.qinv) ^ 2 • (CategoryTheory.End.of D.reeb) ^ 2 := by
  rw [D.dirac_eq_twoTerm, QOU.DiracPowerExpansion.twoTerm_sq]

end

end QOU
