import QOU.Core.GaugeTheory
import Mathlib.CategoryTheory.Linear.Basic


/-!
# QOU.CategoricalDiracOperator

The categorical Dirac operator `𝒟_∇ = q⁻¹ N + (1 - q⁻¹) P` at ring level.

`N` is an endomorphism representative of the connection `∇`, `q` a unit of `R`, and `P` the
Reeb term: for an interior product `ι : Ω¹ ⟶ A`, `P = ∇ ≫ (A ◁ ι) ≫ μ`, the even Laplacian of
the odd pair `(∇, (A ◁ ι) ≫ μ)` (`QOU.PreTranscription.T2OddDirac`; the identification is
`CategoricalDirac.reebTerm_eq_even_laplacian` in the `-exists` sibling). The defining formula
is an `R`-linear combination of two endomorphisms, so `C` must be `R`-linear; the `dirac`
morphism is pinned by `dirac_formula`. No transcription functor, gauge group or dagger is
used. The aether deformation parameter and the Reeb contraction `ι_ξ` of a quantum observable universe are
one choice of `q` and `ι` (`rem:categorical-dirac-operator-remark`).

LaTeX: `\label{def:categorical-dirac-operator}`
-/

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-- **Categorical Dirac operator** `𝒟_∇ = q⁻¹ N + (1 - q⁻¹) P`.

    Stated over an `R`-linear braided monoidal category `C`. The `dirac` morphism is **not** a
    free field: the `dirac_formula` field forces it to equal the `R`-linear combination
    `q⁻¹ N + (1 - q⁻¹) P`, where:

    - `nablaEndo` is the endomorphism representative of the connection `∇`;
    - `reeb` is the Reeb term `P` (for an interior product `ι`, `P = ∇ ≫ (A ◁ ι) ≫ μ`);
    - `q`, `qinv` are a unit of `R` and its inverse (`q_unit`).

    When `qinv = 1` the formula reduces to `nablaEndo`, the undeformed
    connection.

    Ref: [leitner2026] §1-quantum-observable-universe -/
-- Ref: [leitner2026] §1-quantum-observable-universe
structure CategoricalDiracOperator (R : Type*) [CommRing R]
    (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear R C]
    (fh : FrobeniusHopfData C) where
  /-- The underlying connection `∇` (Definition `def:categorical-connection`). -/
  connection : CategoricalConnection C fh
  /-- The parameter `q ∈ R` (a unit). -/
  q : R
  /-- The inverse `q⁻¹ ∈ R`. -/
  qinv : R
  /-- `q` is a unit: `q · q⁻¹ = 1`. -/
  q_unit : q * qinv = 1
  /-- The endomorphism representative of the connection `∇ : A → A`. -/
  nablaEndo : fh.obj ⟶ fh.obj
  /-- The Reeb term `P : A → A`. -/
  reeb : fh.obj ⟶ fh.obj
  /-- The Dirac morphism `𝒟_∇ : A → A`. -/
  dirac : fh.obj ⟶ fh.obj
  /-- **Defining formula**: `𝒟_∇ = q⁻¹ N + (1 - q⁻¹) P`, the `R`-linear
      combination of the connection term and the Reeb term. -/
  dirac_formula : dirac = qinv • nablaEndo + (1 - qinv) • reeb

/-- **Categorical Dirac operator with its interior product** (`def:categorical-dirac-operator`):
    a categorical Dirac operator together with the interior product `ι : Ω¹ ⟶ A` from which its
    Reeb term is built, `reeb = ∇ ≫ (A ◁ ι) ≫ μ` (the paper's `P = μ ∘ (1_A ⊗ ι) ∘ ∇`). An
    extension rather than new fields of `CategoricalDiracOperator`, so existing instances whose
    Reeb term is given directly keep compiling. -/
structure CategoricalDiracOperatorWithContraction (R : Type*) [CommRing R]
    (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear R C]
    (fh : FrobeniusHopfData C) extends CategoricalDiracOperator R C fh where
  /-- The interior product `ι : Ω¹ ⟶ A`. -/
  iota : connection.Omega1 ⟶ fh.obj
  /-- **Constraint**: the Reeb term is `P = μ ∘ (1_A ⊗ ι) ∘ ∇`. -/
  reeb_formula : reeb = connection.nabla ≫ (fh.obj ◁ iota) ≫ fh.mul

end QOU
