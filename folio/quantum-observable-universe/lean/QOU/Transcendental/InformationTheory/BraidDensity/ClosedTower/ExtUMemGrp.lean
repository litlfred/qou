import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.ExtUGate

/-!
# extU mem Grp

One step of `ClosedTower.lean`.

Archimedean step: T3 `extU_mem_Grp`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

theorem extU_mem_Grp : ∀ (n : ℕ) {g : unitary (Lev B.toData n)}, g ∈ Grp B n →
    extU B n g ∈ Grp B (n + 1)
  | 0, g, hg => by rw [Subgroup.mem_bot.1 hg, map_one]; exact Subgroup.one_mem _
  | n + 1, g, hg => by
    have : Grp B (n + 1) ≤ (Grp B (n + 1 + 1)).comap (extU B (n + 1)) := by
      refine (Subgroup.closure_le _).2 ?_
      rintro _ ⟨i, rfl⟩
      rw [SetLike.mem_coe, Subgroup.mem_comap, extU_gate]; exact gate_mem B _ _
    exact this hg

end QOU.PathTower
