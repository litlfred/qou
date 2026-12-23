import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.ExtUMemGrp

/-!
# norm extR le

One step of `ClosedTower.lean`.

Archimedean step: T3 `norm_extR_le`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

theorem norm_extR_le (n : ℕ) (x : Lev B.toData n) : ‖extR n x‖ ≤ ‖x‖ :=
  NonUnitalStarAlgHom.norm_apply_le (extR n) x

end QOU.PathTower
