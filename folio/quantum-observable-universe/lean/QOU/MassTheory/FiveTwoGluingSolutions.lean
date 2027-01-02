import QOU.Core.FiveTwoShapes
import QOU.MassTheory.FiveTwoUniversalClass

/-!
# The solutions of the equations `fiveTwo` are the shapes on the proved gluing of `5₂`

`FiveTwoUniversalClass.fiveTwo` lists the gluing equations of `5₂` as they come from SnapPy. `ftGluing` is the gluing of three tetrahedra that is proved to be the complement
of the knot (`fiveTwo_complement`). Over every commutative ring, three shapes solve the equations exactly when they are the shapes of tetrahedra on `ftGluing` for which no
closed normal curve has holonomy (`exists_solution_iff`). So nothing in the class of `FiveTwoUniversalClass` depends on SnapPy.

**Why.** On both sides the solutions are three equal roots of `y ^ 3 - 2 y ^ 2 + 3 y - 1` (`sol_eq`, `sol_root`, `complete_iff`).

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-/

set_option autoImplicit false

namespace QOU.Core.FiveTwoComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations
open QOU.Core.GluingLattice QOU.Archimedean.UniversalGluingRing QOU.Archimedean.FiveTwoUniversalClass

variable {R : Type*} [CommRing R]

/-- **The equations `fiveTwo` are the equations of the gluing `ftGluing`**: they have the same solutions over every commutative ring. -/
theorem exists_solution_iff (z : Fin 3 → R) :
    (∃ s : Solution R fiveTwo, ∀ i, (s.w i : R) = z i) ↔
      ∃ x : Fin 3 × Fin 3 → Rˣ, (∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1) ∧
        (∀ s N, IsClosedCurve ftGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) ∧ ∀ i, (x (i, 0) : R) = z i := by
  constructor
  · rintro ⟨s, hs⟩
    -- the three parameters `z`, `1 / (1 - z)` and `1 - 1 / z`
    let x : Fin 3 × Fin 3 → Rˣ := fun e => ![s.w e.1, (s.w' e.1)⁻¹, -(s.w' e.1 * (s.w e.1)⁻¹)] e.2
    have hx : ∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1 := fun i c => by
      have a := s.hw' i
      have b := Units.mul_inv (s.w i)
      have d := Units.mul_inv (s.w' i)
      fin_cases c
      · change (1 - (s.w i : R)) * ((s.w' i)⁻¹ : Rˣ) = 1
        rw [← a]; exact d
      · change (1 - (((s.w' i)⁻¹ : Rˣ) : R)) * ((-(s.w' i * (s.w i)⁻¹) : Rˣ) : R) = 1
        push_cast
        linear_combination (((s.w i)⁻¹ : Rˣ) : R) * d - (((s.w i)⁻¹ : Rˣ) : R) * a + b
      · change (1 - ((-(s.w' i * (s.w i)⁻¹) : Rˣ) : R)) * (s.w i : R) = 1
        push_cast
        linear_combination (s.w' i : R) * b + a
    exact ⟨x, hx, (complete_iff hx).2 ⟨fun i => Units.ext (sol_eq s i), sol_root s⟩, hs⟩
  · rintro ⟨x, hx, h, hz⟩
    obtain ⟨e, q⟩ := (complete_iff hx).1 h
    have h3 : ((x (0, 0) : R) ^ 2 - x (0, 0) + 1) ^ 3 + ((x (0, 0) : R) ^ 2 - x (0, 0) + 1) ^ 2 - 1 = 0 := by
      linear_combination (-1 + 2 * (x (0, 0) : R) - (x (0, 0) : R) ^ 2 + (x (0, 0) : R) ^ 3) * q
    refine ⟨rootSol h3, fun i => ?_⟩
    rw [← hz, e i]
    exact (unitEps_pow h3 3).trans (cube_eq q)

end QOU.Core.FiveTwoComplement
