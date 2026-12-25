import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.ExtUCoe

/-!
# extU gate

One step of `ClosedTower.lean`.

Archimedean step: T3 `extU_gate`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

theorem extU_gate (n : ℕ) (i : Fin n) : extU B (n + 1) (gate B n i) = gate B (n + 1) i.castSucc :=
  Subtype.ext (by
    rw [extU_coe, gate_coe, gate_coe, map_add, map_smul, map_smul, map_one, extR_proj])

end QOU.PathTower
