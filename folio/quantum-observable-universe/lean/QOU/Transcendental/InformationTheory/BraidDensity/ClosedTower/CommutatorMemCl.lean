import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.ConjMemCl

/-!
# commutator mem Cl

One step of `ClosedTower.lean`.

Archimedean step: T3 `commutator_mem_Cl`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory
open scoped commutatorElement

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

theorem commutator_mem_Cl {n : ℕ} {h g : unitary (Lev B.toData n)} (hh : h ∈ Grp B n)
    (hg : g ∈ Cl B n) : ⁅g, h⁆ ∈ Cl B n := by
  have : ⁅g, h⁆ = g * (h * g⁻¹ * h⁻¹) := by simp [commutatorElement_def, mul_assoc]
  rw [this]
  exact (Cl B n).mul_mem hg (conj_mem_Cl B hh ((Cl B n).inv_mem hg))

end QOU.PathTower
