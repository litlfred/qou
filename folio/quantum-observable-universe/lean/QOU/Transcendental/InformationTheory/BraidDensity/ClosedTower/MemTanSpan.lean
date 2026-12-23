import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.ExtUMemCl

/-!
# mem tanSpan

One step of `ClosedTower.lean`.

Archimedean step: T3 `mem_tanSpan`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

/-! ## The tower of tangent spaces -/

/-- The complex span of the tangent directions of the closed commutator subgroup, as operators on
paths. -/
noncomputable def tanSpan (n : ℕ) : Submodule ℂ (Alg B.toData n) :=
  (cspan (Cl B n)).map (toAlg B.toData n).toLinearMap

theorem mem_tanSpan {n : ℕ} {X : Alg B.toData n} :
    X ∈ tanSpan B n ↔ (toAlg B.toData n).symm X ∈ cspan (Cl B n) := by
  constructor
  · rintro ⟨Y, hY, rfl⟩
    show (toAlg B.toData n).symm (toAlg B.toData n Y) ∈ _
    rwa [AlgEquiv.symm_apply_apply]
  · exact fun h => ⟨_, h, (toAlg B.toData n).apply_symm_apply X⟩

end QOU.PathTower
