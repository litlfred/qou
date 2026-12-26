import QOU.Transcendental.OperatorAlgebra.HaploidAetherQSystem
import QOU.Transcendental.OperatorAlgebra.UqSu2RepCStar

/-!
# A haploid algebra in `Rep SU_q(2)` with a non-degenerate form is a standard Q-system

`prop:haploid-aether-q-system`. `haploid_exists_isStandardQSystem_uqRep` applies
`haploid_exists_isStandardQSystem` to `UqRep ℂ q FinHilb`, the unitary representations of
`U_q(su₂)` on finite-dimensional Hilbert spaces, for every unit `q`. Its unit is simple
(`UqRep.end_unit_eq_smul`, from `MatCat.end_unit_eq_smul`), and its spaces of intertwiners are
finite-dimensional.

Archimedean step: none new.

## Base ring (§7c)

`ℂ`: a C*-category is over the complex numbers.
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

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
