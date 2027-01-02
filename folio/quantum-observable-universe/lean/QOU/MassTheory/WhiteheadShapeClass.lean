import QOU.Core.WhiteheadShapes
import QOU.MassTheory.TriangulationBlochClass

/-!
# The Bloch class of the Whitehead link gluing is `4[z]`, over every commutative ring

Take four tetrahedra with the gluing `whGluing` of the Whitehead link complement and shapes in a commutative ring. If no closed normal curve in the links of the vertices
has holonomy, then the sum of the classes of the shapes is `4[z]` with `z ^ 2 + 1 = 0`, and it is in the Bloch group (`shapeClass_whGluing`).

**Why.** By `complete_iff` all four tetrahedra have the same shape `z`, a root of `z ^ 2 + 1`. So the sum is `[z] + [z] + [z] + [z]`. The number `2` is a unit, because
`(1 - z) ^ 2 = -2 z` and `1 - z` is a unit. So `4[z]` has no boundary (`whiteheadClass_mem_blochGroup`).

-- Ref: [neumann-yang1999] Neumann, Yang, Bloch invariants of hyperbolic 3-manifolds, Duke Math. J. 96 (1999) 29-59.
-/

set_option autoImplicit false

namespace QOU.Core.WhiteheadComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.WhiteheadBloch

variable {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]

/-- Four equal shapes have the class `4[z]`. -/
theorem shapeClass_of_eq {z : Fin 4 → R} {i : R} (h : ∀ t, z t = i) : shapeClass z = whiteheadClass i := by
  rw [← shapeClass_whitehead]
  exact congrArg shapeClass (funext fun t => by rw [h]; fin_cases t <;> rfl)

/-- **The Bloch class of the Whitehead link gluing** over a commutative ring: if no closed normal curve has holonomy, the class of the four shapes is `4[z]`, where
`z ^ 2 + 1 = 0`, and this class is in the Bloch group. -/
theorem shapeClass_whGluing {x : Fin 4 × Fin 3 → Rˣ} (hx : ∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1)
    (h : ∀ s N, IsClosedCurve whGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) :
    shapeClass (fun i => (x (i, 0) : R)) = whiteheadClass (x (0, 0) : R) ∧ (x (0, 0) : R) ^ 2 + 1 = 0 ∧
      shapeClass (fun i => (x (i, 0) : R)) ∈ BlochGroup R := by
  obtain ⟨a, q⟩ := (complete_iff hx).1 h
  have k := shapeClass_of_eq (z := fun i => (x (i, 0) : R)) fun i => congrArg Units.val (a i)
  have h0 : (1 - (x (0, 0) : R)) * x (0, 1) = 1 := hx 0 0
  have h2 : IsUnit (2 : R) := IsUnit.of_mul_eq_one (-(x (0, 0) : R) * (x (0, 1) : R) ^ 2) (by
    linear_combination ((1 - (x (0, 0) : R)) * x (0, 1) + 1) * h0 - (x (0, 1) : R) ^ 2 * q)
  exact ⟨k, q, k ▸ whiteheadClass_mem_blochGroup (by linear_combination q) h2⟩

end QOU.Core.WhiteheadComplement
