import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.NormUnitaryApply

/-!
# norm two

One step of `RegisterCompile.lean`.

Archimedean step: T3 `norm_two`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Words

variable {V : Type u} [Fintype V] [DecidableEq V] {B : Braiding V}

theorem norm_two (U : unitary (Two →L[ℂ] Two)) (φ : Two) : ‖U.1 φ‖ = ‖φ‖ := by
  have h : star U.1 * U.1 = 1 := Unitary.star_mul_self_of_mem U.2
  exact (ContinuousLinearMap.norm_map_iff_adjoint_comp_self U.1).2 h φ

end Words

end QOU.PathTower
