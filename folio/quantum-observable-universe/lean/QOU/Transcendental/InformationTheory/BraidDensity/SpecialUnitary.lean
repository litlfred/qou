import QOU.Transcendental.InformationTheory.BraidDensity.SpecialUnitary.MemTangentOfTrace

/-!
# The closed commutator subgroup is the product of the special unitary groups

Let the tangent directions of the closed commutator subgroup `Cl n` contain all off-diagonal units in
every block. Then they contain every skew operator with trace zero in each block, and `Cl n` is the
group `SU n` of all unitaries with determinant one in each block (`Cl_eq_SU`).

Archimedean step: T3 `Cl_eq_SU`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

variable {B}

/-- **The closed commutator subgroup of the braid image is the product of the special unitary groups
of the blocks.** -/
theorem Cl_eq_SU {n : ℕ} (hU : ∀ c, OffDiag (tanSpan B) n c) : Cl B n = SU B n := by
  refine le_antisymm (Cl_le_SU B n) fun g hg => ?_
  let ev : ∀ c, Lev B.toData n →⋆ₐ[ℂ] (EuclideanSpace ℂ (P B.toData n c) →L[ℂ]
      EuclideanSpace ℂ (P B.toData n c)) := fun c => Pi.evalStarAlgHom ℂ _ c
  choose X h1 h2 h3 using fun c => exists_exp_eq_of_det_eq_one
    (unitary.map_mem (ev c) g.2) (hg c)
  let Y : Lev B.toData n := X
  have hY : star Y = -Y := funext h1
  obtain ⟨k, hk, he⟩ := exists_mem_eq_exp (isClosed_Cl B n) (mem_tangent_of_trace hU hY h2).1
  have : g = k := by
    refine Subtype.ext ?_
    rw [he]
    funext c
    have h4 := NormedSpace.map_exp ℂ (ev c) (continuous_apply c) Y
    exact (h3 c).symm.trans h4.symm
  rw [this]; exact hk

end QOU.PathTower
