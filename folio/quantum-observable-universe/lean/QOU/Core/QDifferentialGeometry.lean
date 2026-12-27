import QOU.Core.GaugeTheory
import HeckeTemperleyLieb.GroundRing
import Mathlib.CategoryTheory.Linear.Basic


/-!
# QOU.QuantumObservableUniverses.QDifferentialGeometry — q-differential-geometry display structures

Authoritative, **importable** library home for the categorical Dirac
operator, Lagrangian, and q-connection data, so the companion
`*-unique.lean` display files can `import` the real structures and carry
genuinely type-checked uniqueness statements (the content-object snippets
that define these structures live outside the `QOU` Lake library and are
not importable on their own).

These match the **strengthened** statements introduced on `main` by the
`proof-integrity(dirac|lagrangian)` sweep (commits `2864d683`,
`e0c6bb38`): over an `R`-linear monoidal category the defining
morphism is **pinned by a `*_formula` law field** rather than left free,
so uniqueness is a genuine *determination* (not mere extensionality on
free fields).  `CategoricalQConnection` is strengthened here the same
way (`qinv` + `q_unit` + `nabla_q` + `nabla_q_formula`).

`FrobeniusHopfData` / `CategoricalConnection` from
`QOU.QuantumObservableUniverse.GaugeTheory`; `R_q` from
`QOU.Archimedean.GroundRing`.

## References

- [leitner2026] §2-quantum-observable-universes
- [connes1994] Noncommutative Geometry
-/

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-- **Categorical Dirac operator** `𝒟_∇ = q⁻¹ ∇ + (1 − q⁻¹) ι_ξ∇`, over an
    `R`-linear monoidal category.  `dirac` is pinned by `dirac_formula`. -/
-- Ref: [connes1994] Noncommutative Geometry
structure CategoricalDiracOperator (R : Type*) [CommRing R]
    (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear R C]
    (fh : FrobeniusHopfData C) where
  /-- The underlying connection `∇`. -/
  connection : CategoricalConnection C fh
  /-- The substrate parameter `q ∈ R`. -/
  q : R
  /-- The inverse `q⁻¹ ∈ R`. -/
  qinv : R
  /-- `q` is a unit: `q · q⁻¹ = 1`. -/
  q_unit : q * qinv = 1
  /-- The endomorphism representative of the connection `∇ : A → A`. -/
  nablaEndo : fh.obj ⟶ fh.obj
  /-- The Reeb contraction `ι_ξ∇ : A → A`. -/
  reeb : fh.obj ⟶ fh.obj
  /-- The Dirac morphism `𝒟_∇ : A → A`. -/
  dirac : fh.obj ⟶ fh.obj
  /-- **Defining formula**: `𝒟_∇ = q⁻¹ ∇ + (1 − q⁻¹) ι_ξ∇`. -/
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

/-- **Adjoint section** of a state `ψ : 𝟙 → A`:
    `ψ* = ∫_A ∘ μ ∘ ((S ∘ ψ) ⊗ id_A) ∘ ℓ_A⁻¹ : A → 𝟙`, i.e. `ψ*(a) = ∫_A S(ψ) a`,
    where `∫_A = λ` is the Frobenius form, `S` the antipode and `ℓ_A` the left
    unitor.  This is the costate of `def:categorical-lagrangian`. -/
def adjointSection {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (fh : FrobeniusHopfData C) (ψ : (𝟙_ C) ⟶ fh.obj) : fh.obj ⟶ (𝟙_ C) :=
  (λ_ fh.obj).inv ≫ ((ψ ≫ fh.antipode) ▷ fh.obj) ≫ fh.mul ≫ fh.frobeniusForm

/-- **Categorical Lagrangian** `ℒ_q = 𝒟_∇² + ψ* ⊗ 𝒟_∇ψ`, over an
    `R`-linear monoidal category.  `lagrangian` is pinned by
    `lagrangian_formula`, and the costate is pinned to the adjoint section
    of the state by `costate_formula`. -/
-- Ref: [connes1994] Noncommutative Geometry
structure CategoricalLagrangian (R : Type*) [CommRing R]
    (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear R C]
    (fh : FrobeniusHopfData C) where
  /-- The Dirac operator `𝒟_∇`. -/
  dirac : CategoricalDiracOperator R C fh
  /-- The state `ψ : 𝟙 → A`. -/
  state : (𝟙_ C) ⟶ fh.obj
  /-- The costate `ψ* : A → 𝟙`. -/
  costate : fh.obj ⟶ (𝟙_ C)
  /-- **Defining formula** for the costate: `ψ* = ∫_A ∘ μ ∘ ((S ∘ ψ) ⊗ id_A) ∘ ℓ_A⁻¹`. -/
  costate_formula : costate = adjointSection fh state
  /-- The Lagrangian endomorphism `ℒ_q ∈ End(A)`. -/
  lagrangian : fh.obj ⟶ fh.obj
  /-- **Defining formula**: `ℒ_q = 𝒟_∇² + ψ* ⊗ 𝒟_∇ψ`. -/
  lagrangian_formula :
    lagrangian = dirac.dirac ≫ dirac.dirac + costate ≫ state ≫ dirac.dirac

/-- **Categorical q-deformed connection** data
    `∇_q = q⁻¹ ∇ + (1 − q⁻¹)(ξ ⌟ ∇) θ`, over an `R_q`-linear monoidal
    category.  `nabla_q` is pinned by `nabla_q_formula` (`qinv` + `q_unit`
    encode `q⁻¹` without needing an inverse in the Laurent ring `R_q`). -/
-- Ref: [connes1994] Noncommutative Geometry
structure CategoricalQConnection (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear Archimedean.R_q C] where
  /-- The Frobenius–Hopf object `A`. -/
  A : C
  /-- The object of 1-forms `Ω¹`. -/
  Omega1 : C
  /-- The classical connection `∇ : A → A ⊗ Ω¹`. -/
  nabla : A ⟶ (A ⊗ Omega1)
  /-- The contracted connection `ξ ⌟ ∇`. -/
  xi_contract_nabla : A ⟶ A
  /-- The canonical 1-form `θ_A`. -/
  theta_nabla : A ⟶ (A ⊗ Omega1)
  /-- The deformation parameter `q ∈ R_q`. -/
  q : Archimedean.R_q
  /-- The inverse `q⁻¹ ∈ R_q`. -/
  qinv : Archimedean.R_q
  /-- `q` is a unit: `q · q⁻¹ = 1`. -/
  q_unit : q * qinv = 1
  /-- The q-deformed connection `∇_q : A → A ⊗ Ω¹`. -/
  nabla_q : A ⟶ (A ⊗ Omega1)
  /-- **Defining formula**: `∇_q = q⁻¹ ∇ + (1 − q⁻¹)(ξ ⌟ ∇) θ`. -/
  nabla_q_formula :
    nabla_q = qinv • nabla + (1 - qinv) • (xi_contract_nabla ≫ theta_nabla)

/-- At `q = 1`, the q-connection reduces to the classical connection.
    Moved here 2026-12-27 from the content-block copy
    `dynamics-of-the-vacuum/categorical-q-connection.lean` and restated for the
    `nabla_q` field (owner card 2026-12-27, one definition per name). -/
theorem CategoricalQConnection.nabla_q_classical {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear Archimedean.R_q C]
    (cqc : CategoricalQConnection C) (hq : cqc.q = 1) :
    cqc.nabla_q = cqc.nabla := by
  have hinv : cqc.qinv = 1 := by
    have h := cqc.q_unit
    rw [hq, one_mul] at h
    exact h
  rw [cqc.nabla_q_formula, hinv, sub_self, zero_smul, add_zero, one_smul]

end QOU
