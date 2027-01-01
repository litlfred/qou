import QOU.Core.FigureEightShapes
import QOU.MassTheory.TriangulationBlochClass

/-!
# The Bloch class of the figure-eight gluing is `2[z]`, over every commutative ring

Take two tetrahedra with the gluing `figGluing` of the figure-eight knot complement and shapes in a commutative ring. If the shapes solve the edge equation and
the equation of the curve `cuspL`, then the sum of their classes is `2[z]` with `z ^ 2 - z + 1 = 0`, and it is in the Bloch group (`shapeClass_figGluing`).

**Why.** By `complete_iff` both tetrahedra have the same shape `z`, a root of `z ^ 2 - z + 1`. So the sum is `[z] + [z]`. For such a root `1 - z = 1 / z`, and
therefore `2[z]` has no boundary.

-- Ref: [neumann-yang1999] Neumann, Yang, Bloch invariants of hyperbolic 3-manifolds, Duke Math. J. 96 (1999) 29-59.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass

variable {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]

/-- **The Bloch class of the figure-eight gluing** over a commutative ring: shapes that solve the edge equation and the equation of the curve `cuspL` have the
class `2[z]`, where `z ^ 2 - z + 1 = 0`, and this class is in the Bloch group. -/
theorem shapeClass_figGluing {x : Fin 2 × Fin 3 → Rˣ} (hx : ∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1)
    (he : edgeProd figGluing x (0, 0, 1) = 1) (hc : cuspL.eval (linkCochain fun e => Additive.ofMul (x e)) = 0) :
    shapeClass (fun i => (x (i, 0) : R)) = fig8Class (x (0, 0) : R) ∧ (x (0, 0) : R) ^ 2 - x (0, 0) + 1 = 0 ∧
      shapeClass (fun i => (x (i, 0) : R)) ∈ BlochGroup R := by
  obtain ⟨a, q⟩ := (complete_iff hx).1 ⟨he, hc⟩
  have k : shapeClass (fun i => (x (i, 0) : R)) = fig8Class (x (0, 0) : R) := by
    rw [← shapeClass_fig8]
    exact congrArg shapeClass (funext fun i => by fin_cases i <;> simp [a])
  exact ⟨k, q, k ▸ fig8Class_mem_blochGroup q⟩

end QOU.Core.FigureEightComplement
