import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.Defs

/-!
# Truncated tetrahedra with the same angles are congruent: `mem_halfSpace`

A step of `Congruence.lean`.

Archimedean step: T3 mem_halfSpace
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem mem_halfSpace (P : Vec) (p : H3) : p ∈ halfSpace P ↔ 0 ≤ Bf (toL P) (liftH p) := by
  have h : ‖p.z‖ ^ 2 = p.z.re ^ 2 + p.z.im ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]; ring
  simp only [halfSpace, Set.mem_setOf_eq, Bf, toL, liftH, h]
  constructor <;> intro h <;> linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
