import QOU.Transcendental.InformationTheory.BraidDensity.MatrixUnits.StarE

/-!
# star mem cspan

The complex span of the tangent directions is closed under the adjoint.

One step of `MatrixUnits.lean`.

Archimedean step: T3 `star_mem_cspan`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

/-- The complex span of the tangent directions is closed under the adjoint. -/
theorem star_mem_cspan {n : ℕ} {X : Lev B.toData n} (hX : X ∈ cspan (Cl B n)) :
    star X ∈ cspan (Cl B n) := by
  obtain ⟨Y, hY, Z, hZ, rfl⟩ := Submodule.mem_span_real.1 hX
  refine Submodule.mem_span_real.2 ⟨-Y, Submodule.neg_mem _ hY, Z, hZ, ?_⟩
  rw [star_add, star_smul, star_eq_neg_of_mem_tangentSpace hY, star_eq_neg_of_mem_tangentSpace hZ]
  simp

end QOU.PathTower
