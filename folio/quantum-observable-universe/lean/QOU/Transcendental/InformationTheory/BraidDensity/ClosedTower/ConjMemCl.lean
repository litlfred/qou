import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.GateMem

/-!
# conj mem Cl

The group normalises its closed commutator subgroup.

One step of `ClosedTower.lean`.

Archimedean step: T3 `conj_mem_Cl`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory
open scoped commutatorElement

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

/-- The group normalises its closed commutator subgroup. -/
theorem conj_mem_Cl {n : ℕ} {h g : unitary (Lev B.toData n)} (hh : h ∈ Grp B n) (hg : g ∈ Cl B n) :
    h * g * h⁻¹ ∈ Cl B n := by
  have hc : Continuous fun g : unitary (Lev B.toData n) => h * g * h⁻¹ := by fun_prop
  refine map_mem_closure (f := fun g => h * g * h⁻¹) hc hg fun g hg => ?_
  have hle : (⁅Grp B n, Grp B n⁆ : Subgroup _) ≤ Grp B n := Subgroup.commutator_le.2 fun x hx y hy =>
    (Grp B n).mul_mem ((Grp B n).mul_mem ((Grp B n).mul_mem hx hy) ((Grp B n).inv_mem hx))
      ((Grp B n).inv_mem hy)
  have : h * g * h⁻¹ = ⁅h, g⁆ * g := by simp [commutatorElement_def]
  show h * g * h⁻¹ ∈ (⁅Grp B n, Grp B n⁆ : Subgroup _)
  rw [this]
  exact Subgroup.mul_mem _ (Subgroup.commutator_mem_commutator hh (hle hg)) hg

end QOU.PathTower
