import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.IsClosedCl

/-!
# gate mem

One step of `ClosedTower.lean`.

Archimedean step: T3 `gate_mem`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

theorem gate_mem (n : ℕ) (i : Fin n) : gate B n i ∈ Grp B (n + 1) :=
  Subgroup.subset_closure ⟨i, rfl⟩

end QOU.PathTower
