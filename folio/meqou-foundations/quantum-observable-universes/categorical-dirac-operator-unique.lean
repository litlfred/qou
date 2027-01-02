import QOU.Core.QDifferentialGeometry
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Tactic.Ring


/-!
# QOU.CategoricalDirac.unique — uniqueness of the categorical Dirac operator

`𝒟_∇` is uniquely determined by its defining formula once the connection
`∇`, the substrate parameter `q` (with inverse `qinv`), and the Reeb data
(`nablaEndo`, `reeb`) are fixed: the `dirac_formula` field forces the Dirac
morphism, so two operators sharing those data coincide.

LaTeX: `\label{prop:categorical-dirac-operator-unique}`

## References

- [leitner2026] §2-quantum-observable-universes/categorical-dirac-operator-unique
- [connes1994] Noncommutative Geometry
-/

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-- **Uniqueness of the categorical Dirac operator.**

    Given fixed connection, substrate parameter `q` / inverse `qinv`, and
    Reeb data `nablaEndo` (`∇`) and `reeb` (`ι_ξ∇`), the operator
    `𝒟_∇ = q⁻¹ ∇ + (1 - q⁻¹) ι_ξ∇` is uniquely determined: the `dirac`
    morphism is forced by [`def:categorical-dirac-operator`]'s
    `dirac_formula`, so two such operators are equal.

    This replaces the earlier `axiom … : Subsingleton (CategoricalDiracOperator …)`,
    which was **false** (the structure has free fields, so distinct data give
    distinct operators). Uniqueness holds only conditionally on shared data. The narrative
    statement is `CategoricalDirac.unique_of_contraction` below. -/
-- Ref: [connes1994]
theorem CategoricalDirac.unique
    {R : Type*} [CommRing R]
    {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear R C]
    (fh : FrobeniusHopfData C)
    (D₁ D₂ : CategoricalDiracOperator R C fh)
    (hconn : D₁.connection = D₂.connection)
    (hq : D₁.q = D₂.q) (hqinv : D₁.qinv = D₂.qinv)
    (hnabla : D₁.nablaEndo = D₂.nablaEndo) (hreeb : D₁.reeb = D₂.reeb) :
    D₁ = D₂ := by
  obtain ⟨c₁, q₁, qi₁, _, n₁, r₁, d₁, hf₁⟩ := D₁
  obtain ⟨c₂, q₂, qi₂, _, n₂, r₂, d₂, hf₂⟩ := D₂
  simp only at hconn hq hqinv hnabla hreeb
  subst hconn hq hqinv hnabla hreeb
  -- `dirac` is forced by the formula from the (now shared) data; the two
  -- remaining fields (`q_unit`, `dirac_formula`) are proof-irrelevant.
  have hd : d₁ = d₂ := hf₁.trans hf₂.symm
  subst hd
  rfl

/-- **Uniqueness with the Reeb term built from the interior product**
(`prop:categorical-dirac-operator-unique`). Two categorical Dirac operators whose Reeb term
is `∇ ≫ (A ◁ ι) ≫ μ`, with the same connection `∇`, the same interior product `ι`, the same
connection term `N` and the same `q`, are equal. The inverse of `q`, the Reeb term and the
Dirac morphism are derived, not assumed equal. -/
theorem CategoricalDirac.unique_of_contraction
    {R : Type*} [CommRing R]
    {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear R C]
    (fh : FrobeniusHopfData C)
    (D₁ D₂ : CategoricalDiracOperatorWithContraction R C fh)
    (hconn : D₁.connection = D₂.connection) (hiota : HEq D₁.iota D₂.iota)
    (hq : D₁.q = D₂.q) (hnabla : D₁.nablaEndo = D₂.nablaEndo) :
    D₁ = D₂ := by
  obtain ⟨⟨c₁, q₁, qi₁, hu₁, n₁, r₁, d₁, hf₁⟩, i₁, hr₁⟩ := D₁
  obtain ⟨⟨c₂, q₂, qi₂, hu₂, n₂, r₂, d₂, hf₂⟩, i₂, hr₂⟩ := D₂
  simp only at hconn hiota hq hnabla hr₁ hr₂
  subst hconn hq hnabla
  obtain rfl := eq_of_heq hiota
  obtain rfl : qi₁ = qi₂ := by
    calc qi₁ = qi₁ * (q₁ * qi₂) := by rw [hu₂, mul_one]
      _ = q₁ * qi₁ * qi₂ := by ring
      _ = qi₂ := by rw [hu₁, one_mul]
  obtain rfl : r₁ = r₂ := hr₁.trans hr₂.symm
  obtain rfl : d₁ = d₂ := hf₁.trans hf₂.symm
  rfl

end QOU
