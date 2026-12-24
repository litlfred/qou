/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexRelations.S6Eq

set_option autoImplicit false

/-!
# Relations between `6j` symbols with neighbouring labels at one vertex: `sqrt_factor`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

noncomputable section

theorem sqrt_factor {u v N' M : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v) (e : u * N' = v ^ 2 * M) :
    √u * √N' = v * √M := by
  rw [← Real.sqrt_mul hu, e, Real.sqrt_mul (sq_nonneg v), Real.sqrt_sq hv]

end

end QOU.TaylorWoodward
