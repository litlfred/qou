import QOU.Transcendental.OperatorAlgebra.HaploidQSystem
import QOU.Transcendental.OperatorAlgebra.HaploidStandard
import QOU.Transcendental.OperatorAlgebra.UqSu2RepCStar

/-!
# A haploid algebra in `Rep SU_q(2)` with a non-degenerate form is a standard Q-system

`prop:haploid-aether-q-system`. In a C*-tensor category with simple unit, let `(X, μ, η)` be a
haploid algebra whose form `ε μ` is non-degenerate. Then a positive automorphism `S` of `X`
transports it to a normalised, standard Q-system `(X, S⁻¹ μ (S ⊗ S), S⁻¹ η)`
(S. Carpi, T. Gaudio, L. Giorgetti and R. Hillier, arXiv:2211.12790, Theorem 3.2).

* `haploid_exists_isStandardQSystem` joins `haploid_exists_isQSystem` (the Q-system) to
  `IsQSystem.isStandard` (standardness), through `IsHaploid.ofIso`.
* `haploid_exists_isStandardQSystem_uqRep` applies it to `UqRep ℂ q FinHilb`, the unitary
  representations of `U_q(su₂)` on finite-dimensional Hilbert spaces, for every unit `q`. Its unit
  is simple (`UqRep.end_unit_eq_smul`, from `MatCat.end_unit_eq_smul`), and its spaces of
  intertwiners are finite-dimensional.

Archimedean step: none new; the T3 steps are `haploid_exists_isQSystem` and `IsQSystem.isStandard`.

## Base ring (§7c)

`ℂ`: a C*-category is over the complex numbers.
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

section General

variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [DaggerMonoidal ℂ C] [MonoidalPreadditive C] [MonoidalLinear ℂ C] [CStarCategory C]

omit [CStarCategory C] [DaggerMonoidal ℂ C] [MonoidalPreadditive C] [MonoidalLinear ℂ C] in
/-- Haploidy passes to the algebra transported along an isomorphism. -/
theorem IsHaploid.transport {M Y : C} [MonObj M] (e : M ≅ Y) (h : IsHaploid ℂ M) :
    letI := MonObj.ofIso e; IsHaploid ℂ Y := by
  letI : MonObj Y := MonObj.ofIso e
  haveI : IsMonHom e.hom :=
    { one_hom := by
        show (η : 𝟙_ C ⟶ M) ≫ e.hom = (η : 𝟙_ C ⟶ M) ≫ e.hom
        rfl
      mul_hom := by
        show (μ : M ⊗ M ⟶ M) ≫ e.hom = (e.hom ⊗ₘ e.hom) ≫ (e.inv ⊗ₘ e.inv) ≫ μ ≫ e.hom
        simp }
  exact h.ofIso e

/-- **A haploid algebra with a non-degenerate form is a standard Q-system** after transport by a
positive automorphism: Carpi–Gaudio–Giorgetti–Hillier, Theorem 3.2, with standardness. -/
theorem haploid_exists_isStandardQSystem {X : C} [MonObj X] [FiniteDimensional ℂ (X ⟶ X)]
    (hone : ∀ f : 𝟙_ C ⟶ 𝟙_ C, ∃ r : ℂ, f = r • 𝟙 (𝟙_ C))
    (hX : IsHaploid ℂ X) {ε : X ⟶ 𝟙_ C} (hε : IsFrobeniusForm ε) :
    ∃ (e : X ≅ X) (γ : ℝ), 0 < γ ∧ 0 ≤ (CStarCategory.endModel X).equiv e.inv ∧
      (letI := MonObj.ofIso e; IsStandardQSystem X (γ : ℂ)) := by
  obtain ⟨e, γ, hγ, hpos, hQ⟩ := haploid_exists_isQSystem hone hX hε
  have hT := IsHaploid.transport e hX
  refine ⟨e, γ, hγ, hpos, ?_⟩
  letI : MonObj X := MonObj.ofIso e
  exact (hQ.isStandard hT).1

end General

/-- **`prop:haploid-aether-q-system`, in `Rep SU_q(2)`.** For every unit `q`, a haploid algebra
with a non-degenerate form in the unitary representations of `U_q(su₂)` on finite-dimensional
Hilbert spaces is transported by a positive automorphism to a normalised, standard Q-system. -/
theorem haploid_exists_isStandardQSystem_uqRep (q : ℂˣ) {X : UqRep ℂ q FinHilb} [MonObj X]
    (hX : IsHaploid ℂ X) {ε : X ⟶ 𝟙_ (UqRep ℂ q FinHilb)} (hε : IsFrobeniusForm ε) :
    ∃ (e : X ≅ X) (γ : ℝ), 0 < γ ∧ 0 ≤ (CStarCategory.endModel X).equiv e.inv ∧
      (letI := MonObj.ofIso e; IsStandardQSystem X (γ : ℂ)) :=
  haploid_exists_isStandardQSystem
    (UqRep.end_unit_eq_smul fun f => ⟨_, MatCat.end_unit_eq_smul f⟩) hX hε

end QOU.OperatorAlgebra
