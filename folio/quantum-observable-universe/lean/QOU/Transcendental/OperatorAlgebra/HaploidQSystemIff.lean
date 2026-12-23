import QOU.Transcendental.OperatorAlgebra.HaploidQSystem
import QOU.OperatorAlgebra.QSystemFrobeniusForm

/-!
# A haploid algebra has a non-degenerate form if and only if it is isomorphic to a Q-system

Theorem 3.2 of S. Carpi, T. Gaudio, L. Giorgetti and R. Hillier, arXiv:2211.12790, both
directions. In a C*-tensor category with simple unit, a haploid algebra `X` has a Frobenius form
exactly when a positive automorphism `S` of `X` transports it to a Q-system.

* Forward: `haploid_exists_isQSystem`.
* Backward: the unit of the Q-system is a Frobenius form (`IsQSystem.isFrobeniusForm`), and a
  Frobenius form passes back along the isomorphism
  (`exists_isFrobeniusForm_of_isQSystem_ofIso`). This direction needs neither haploidity nor the
  C*-structure.

Archimedean step: T3 `haploid_exists_isQSystem`
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [DaggerMonoidal ℂ C] [MonoidalPreadditive C] [MonoidalLinear ℂ C]

/-- **Theorem 3.2 of Carpi–Gaudio–Giorgetti–Hillier.** A haploid algebra in a C*-tensor category
with simple unit has a non-degenerate form if and only if a positive automorphism of its object
transports it to a Q-system. -/
theorem haploid_isFrobenius_iff_isQSystem [CStarCategory C] {X : C} [MonObj X]
    [FiniteDimensional ℂ (X ⟶ X)] (hone : ∀ f : 𝟙_ C ⟶ 𝟙_ C, ∃ r : ℂ, f = r • 𝟙 (𝟙_ C))
    (hX : IsHaploid ℂ X) :
    (∃ ε : X ⟶ 𝟙_ C, IsFrobeniusForm ε) ↔
      ∃ (e : X ≅ X) (γ : ℝ), 0 < γ ∧ 0 ≤ (CStarCategory.endModel X).equiv e.inv ∧
        @IsQSystem ℂ C _ _ _ _ _ _ _ X (MonObj.ofIso e) (γ : ℂ) := by
  constructor
  · rintro ⟨ε, hε⟩
    exact haploid_exists_isQSystem hone hX hε
  · rintro ⟨e, γ, -, -, hQ⟩
    exact exists_isFrobeniusForm_of_isQSystem_ofIso e hQ

end QOU.OperatorAlgebra
