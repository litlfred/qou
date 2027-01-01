/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.MemOfVertexVecMemSimplex

/-!
# A face of a triangulation with its corners removed: `sum_eq_one_of_mem_simplex`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `sum_eq_one_of_mem_simplex`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

/-- The coordinates of a point of a simplex sum to one. -/
theorem sum_eq_one_of_mem_simplex [Fintype V] {s : Finset V} {x : V → ℝ} (hx : x ∈ simplex s) :
    ∑ w, x w = 1 := by
  refine (convexHull_min (t := {y : V → ℝ | ∑ w, y w = 1}) ?_ ?_ hx : _)
  · rintro _ ⟨v, -, rfl⟩
    simp [vertexVec]
  · intro y hy z hz a b _ _ hab
    simp only [Set.mem_setOf_eq, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
      ← Finset.mul_sum] at hy hz ⊢
    rw [hy, hz, mul_one, mul_one, hab]

end MathlibExt.Rado
