import QOU.Core.GaugeTheory
import QOU.Core.QDifferentialGeometry
import QOU.PreTranscription.T2OddDirac
import Mathlib.CategoryTheory.Linear.Basic


/-!
# QOU.CategoricalDirac.exists — the categorical Dirac operator with its Reeb term

Over an `R`-linear braided monoidal category `C` with Frobenius–Hopf object `A`
(multiplication `μ`) and a connection `∇ : A → A ⊗ Ω¹`, an interior product
`ι_ξ : Ω¹ → A` with the Reeb derivation gives the Reeb term

  `ι_ξ∇ = μ ∘ (1_A ⊗ ι_ξ) ∘ ∇ : A → A`,

and with a unit `q` (`q · qinv = 1`) and a connection term `N ∈ End A` the
Dirac morphism `𝒟 = q⁻¹ N + (1 − q⁻¹) ι_ξ∇`. The theorem below builds this
operator and proves three properties of it that use the unit relation:
the fraction-free equation `q 𝒟 = N + (q − 1) ι_ξ∇`, the fact that `𝒟` is the
**only** endomorphism satisfying it, and the classical limit `q = 1 ⇒ 𝒟 = N`.
A fourth property places the Reeb term at stage `T2`: it is the even Laplacian
`x₊ ≫ x₋` of the odd pair `x₊ = ∇ : A ⟶ A ⊗ Ω¹`, `x₋ = (1_A ⊗ ι) ≫ μ : A ⊗ Ω¹ ⟶ A`
(`QOU.PreTranscription.T2OddDirac.oddDirac_sq`), for any interior product `ι : Ω¹ ⟶ A`.
No gauge group, torus or dagger enters; the Reeb contraction `ι_ξ` is one choice of `ι`.

LaTeX: `\label{prop:categorical-dirac-operator-exists}`

## References

- [leitner2026] §2-quantum-observable-universes/categorical-dirac-operator-exists
- [connes1994] Noncommutative Geometry (Academic Press)
-/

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

/-- For any categorical Dirac operator, `q 𝒟 = N + (q − 1) P`: multiplying the
defining combination by `q` clears the inverse, using `q · q⁻¹ = 1`. -/
theorem CategoricalDiracOperator.q_smul_dirac {fh : FrobeniusHopfData C}
    (D : CategoricalDiracOperator R C fh) :
    D.q • D.dirac = D.nablaEndo + (D.q - 1) • D.reeb := by
  rw [D.dirac_formula, smul_add, smul_smul, smul_smul, D.q_unit, one_smul, mul_sub,
    mul_one, D.q_unit]

omit [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C] in
/-- The equation `q E = N + (q − 1) P` has at most one solution `E`, and it is
`q⁻¹ N + (1 − q⁻¹) P`: multiply by `q⁻¹`. -/
theorem CategoricalDirac.eq_of_q_smul {X Y : C} (q qinv : R) (q_unit : q * qinv = 1)
    (N P E : X ⟶ Y) (hE : q • E = N + (q - 1) • P) :
    E = qinv • N + (1 - qinv) • P := by
  have h1 : qinv * q = 1 := by rw [mul_comm, q_unit]
  calc E = (qinv * q) • E := by rw [h1, one_smul]
    _ = qinv • (N + (q - 1) • P) := by rw [← smul_smul, hE]
    _ = qinv • N + (1 - qinv) • P := by
      rw [smul_add, smul_smul, mul_sub, h1, mul_one]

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

/-- **The categorical Dirac operator with Reeb term `μ ∘ (1 ⊗ ι_ξ) ∘ ∇`.**

    Given a connection `∇`, an interior product `ι_ξ : Ω¹ → A`, a unit `q`
    (`q · qinv = 1`) and a connection term `N ∈ End A`, there is a categorical
    Dirac operator `𝒟` with connection `∇`, parameter `q`, connection term `N`
    and Reeb term `P = μ ∘ (1_A ⊗ ι_ξ) ∘ ∇`, and:
    1. `q 𝒟 = N + (q − 1) P`;
    2. every `E ∈ End A` with `q E = N + (q − 1) P` equals `𝒟`;
    3. if `q = 1` then `𝒟 = N` (the Reeb term drops out);
    4. for every biproduct presentation `b` of `A ⊕ (A ⊗ Ω¹)`, the Reeb term is the `A`-block of
       the square of the odd Dirac operator of the pair `(∇, (1_A ⊗ ι) ≫ μ)`. -/
-- Ref: [connes1994]
theorem CategoricalDirac.exists
    (fh : FrobeniusHopfData C)
    (connection : CategoricalConnection C fh)
    (iota : connection.Omega1 ⟶ fh.obj)
    (q qinv : R) (q_unit : q * qinv = 1)
    (N : fh.obj ⟶ fh.obj) :
    ∃ D : CategoricalDiracOperator R C fh,
      D.connection = connection ∧ D.q = q ∧ D.qinv = qinv ∧ D.nablaEndo = N ∧
      D.reeb = connection.nabla ≫ (fh.obj ◁ iota) ≫ fh.mul ∧
      q • D.dirac = N + (q - 1) • (connection.nabla ≫ (fh.obj ◁ iota) ≫ fh.mul) ∧
      (∀ E : fh.obj ⟶ fh.obj,
        q • E = N + (q - 1) • (connection.nabla ≫ (fh.obj ◁ iota) ≫ fh.mul) →
          E = D.dirac) ∧
      (q = 1 → D.dirac = N) ∧
      (∀ b : CategoryTheory.Limits.BinaryBicone fh.obj (fh.obj ⊗ connection.Omega1),
        b.inl ≫ (QOU.PreTranscription.T2OddDirac.oddDirac b connection.nabla
            ((fh.obj ◁ iota) ≫ fh.mul) ≫
          QOU.PreTranscription.T2OddDirac.oddDirac b connection.nabla
            ((fh.obj ◁ iota) ≫ fh.mul)) ≫ b.fst = D.reeb) := by
  let P := CategoricalDirac.reebTerm connection iota
  let D : CategoricalDiracOperator R C fh :=
    { connection := connection
      q := q
      qinv := qinv
      q_unit := q_unit
      nablaEndo := N
      reeb := P
      dirac := qinv • N + (1 - qinv) • P
      dirac_formula := rfl }
  have hD : q • D.dirac = N + (q - 1) • P := D.q_smul_dirac
  refine ⟨D, rfl, rfl, rfl, rfl, rfl, hD, ?_, ?_, ?_⟩
  · intro E hE
    rw [CategoricalDirac.eq_of_q_smul q qinv q_unit N P E hE,
      CategoricalDirac.eq_of_q_smul q qinv q_unit N P D.dirac hD]
  · intro hq
    have hqinv : qinv = 1 := by rw [← q_unit, hq, one_mul]
    show qinv • N + (1 - qinv) • P = N
    rw [hqinv, one_smul, sub_self, zero_smul, add_zero]
  · intro b
    exact CategoricalDirac.reebTerm_eq_even_laplacian connection iota b

/-- **Existence with the interior product recorded**: for every connection, interior product
`ι`, unit `q` and connection term `N` there is a categorical Dirac operator with contraction whose
Reeb term satisfies the constraint `P = μ ∘ (1_A ⊗ ι) ∘ ∇` and whose Dirac morphism is
`q⁻¹ N + (1 − q⁻¹) P`. -/
theorem CategoricalDirac.exists_withContraction
    (fh : FrobeniusHopfData C)
    (connection : CategoricalConnection C fh)
    (iota : connection.Omega1 ⟶ fh.obj)
    (q qinv : R) (q_unit : q * qinv = 1)
    (N : fh.obj ⟶ fh.obj) :
    ∃ D : CategoricalDiracOperatorWithContraction R C fh,
      D.connection = connection ∧ D.reeb = connection.nabla ≫ (fh.obj ◁ iota) ≫ fh.mul ∧
        D.nablaEndo = N ∧
      D.dirac = qinv • N + (1 - qinv) • (connection.nabla ≫ (fh.obj ◁ iota) ≫ fh.mul) :=
  ⟨{ connection := connection
     q := q
     qinv := qinv
     q_unit := q_unit
     nablaEndo := N
     reeb := connection.nabla ≫ (fh.obj ◁ iota) ≫ fh.mul
     dirac := qinv • N + (1 - qinv) • (connection.nabla ≫ (fh.obj ◁ iota) ≫ fh.mul)
     dirac_formula := rfl
     iota := iota
     reeb_formula := rfl }, rfl, rfl, rfl, rfl⟩

end

end QOU
