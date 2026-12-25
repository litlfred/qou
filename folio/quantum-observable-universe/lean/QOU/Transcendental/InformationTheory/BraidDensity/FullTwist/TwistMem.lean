import QOU.Transcendental.InformationTheory.BraidDensity.FullTwist.ToAlgGate

/-!
# twist mem

One step of `FullTwist.lean`.

Archimedean step: T3 `twist_mem`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Braid

variable {m : ℕ} (B : Braiding (Fin m))

/-- The full twist on the first three strands. -/
noncomputable def twist : unitary (Lev B.toData 3) :=
  gate B 2 0 * gate B 2 1 * gate B 2 0 * (gate B 2 0 * gate B 2 1 * gate B 2 0)

theorem twist_mem : twist B ∈ Grp B 3 := by
  have h0 := gate_mem B 2 0
  have h1 := gate_mem B 2 1
  exact mul_mem (mul_mem (mul_mem h0 h1) h0) (mul_mem (mul_mem h0 h1) h0)

end Braid

end QOU.PathTower
