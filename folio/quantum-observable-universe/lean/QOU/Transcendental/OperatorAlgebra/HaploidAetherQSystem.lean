import QOU.Transcendental.OperatorAlgebra.HaploidQSystem
import QOU.Transcendental.OperatorAlgebra.HaploidStandard

/-!
# A haploid algebra with a non-degenerate form is a standard Q-system

`prop:haploid-aether-q-system`. In a C*-tensor category with simple unit, let `(X, μ, η)` be a
haploid algebra whose form `ε μ` is non-degenerate. Then a positive automorphism `S` of `X`
transports it to a normalised, standard Q-system `(X, S⁻¹ μ (S ⊗ S), S⁻¹ η)`
(S. Carpi, T. Gaudio, L. Giorgetti and R. Hillier, arXiv:2211.12790, Theorem 3.2).

* `haploid_exists_isStandardQSystem` joins `haploid_exists_isQSystem` (the Q-system) to
  `IsQSystem.isStandard` (standardness), through `IsHaploid.transport`.
* `QOU.Transcendental.OperatorAlgebra.HaploidAetherQSystemUqRep` applies it to `Rep SU_q(2)`.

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

end QOU.OperatorAlgebra
