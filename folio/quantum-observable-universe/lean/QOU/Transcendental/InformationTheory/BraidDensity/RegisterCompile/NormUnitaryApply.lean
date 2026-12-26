import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile.RestrictsUWord

/-!
# norm unitary apply

One step of `RegisterCompile.lean`.

Archimedean step: T3 `norm_unitary_apply`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Words

variable {V : Type u} [Fintype V] [DecidableEq V] {B : Braiding V}

theorem norm_unitary_apply {n : ℕ} (g : unitary (Lev B.toData n)) (d : V)
    (v : EuclideanSpace ℂ (P B.toData n d)) : ‖g.1 d v‖ = ‖v‖ := by
  have h : star (g.1 d) * g.1 d = 1 := congrArg (fun f : Lev B.toData n => f d)
    (unitary.star_mul_self_of_mem g.2)
  exact (ContinuousLinearMap.norm_map_iff_adjoint_comp_self (g.1 d)).2 h v

end Words

end QOU.PathTower
