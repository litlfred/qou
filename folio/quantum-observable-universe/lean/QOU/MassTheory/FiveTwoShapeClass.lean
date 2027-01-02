import QOU.Core.FiveTwoShapes
import QOU.MassTheory.FiveTwoShapeBlochClass

/-!
# The Bloch class of the `5₂` gluing is `3[y]`, over every commutative ring

Take three tetrahedra with the gluing `ftGluing` of the complement of the knot `5₂` and shapes in a commutative ring. If no closed normal curve in the links of the vertices
has holonomy, then the sum of the classes of the shapes is `3[y]` with `y ^ 3 - 2 y ^ 2 + 3 y - 1 = 0`, and it is in the Bloch group (`shapeClass_ftGluing`).

**Why.** By `complete_iff` all three tetrahedra have the same shape `y`, a root of the cubic. The class `[y]` has no boundary, because `y` and `1 - y` are powers of one unit
(`fiveTwoClass_mem_blochGroup`).

-- Ref: [neumann-yang1999] Neumann, Yang, Bloch invariants of hyperbolic 3-manifolds, Duke Math. J. 96 (1999) 29-59.
-/

set_option autoImplicit false

namespace QOU.Core.FiveTwoComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.FiveTwoShapeBloch

variable {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]

/-- Three equal shapes have the class `3[y]`. -/
theorem shapeClass_of_eq {z : Fin 3 → R} {y : R} (h : ∀ t, z t = y) : shapeClass z = fiveTwoClass y :=
  congrArg shapeClass (funext fun t => by rw [h]; fin_cases t <;> rfl)

/-- **The Bloch class of the `5₂` gluing** over a commutative ring: if no closed normal curve has holonomy, the class of the three shapes is `3[y]`, where
`y ^ 3 - 2 y ^ 2 + 3 y - 1 = 0`, and this class is in the Bloch group. -/
theorem shapeClass_ftGluing {x : Fin 3 × Fin 3 → Rˣ} (hx : ∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1)
    (h : ∀ s N, IsClosedCurve ftGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) :
    shapeClass (fun i => (x (i, 0) : R)) = fiveTwoClass (x (0, 0) : R) ∧ shapeClass (fun i => (x (i, 0) : R)) ∈ BlochGroup R := by
  obtain ⟨a, q⟩ := (complete_iff hx).1 h
  have k := shapeClass_of_eq (z := fun i => (x (i, 0) : R)) fun i => congrArg Units.val (a i)
  exact ⟨k, k ▸ fiveTwoClass_mem_blochGroup q⟩

end QOU.Core.FiveTwoComplement
