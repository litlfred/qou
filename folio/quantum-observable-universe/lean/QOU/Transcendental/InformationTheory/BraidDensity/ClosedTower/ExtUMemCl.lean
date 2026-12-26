import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.NormExtRLe

/-!
# extU mem Cl

One step of `ClosedTower.lean`.

Archimedean step: T3 `extU_mem_Cl`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

theorem extU_mem_Cl {n : ℕ} {g : unitary (Lev B.toData n)} (hg : g ∈ Cl B n) :
    extU B n g ∈ Cl B (n + 1) := by
  have hc : Continuous (extU B n) := by
    refine Continuous.subtype_mk ?_ _
    exact (AddMonoidHomClass.continuous_of_bound (extR n) 1
      (fun x => by rw [one_mul]; exact norm_extR_le B n x)).comp continuous_subtype_val
  refine map_mem_closure hc hg fun g hg => ?_
  have : (⁅Grp B n, Grp B n⁆ : Subgroup _) ≤
      (⁅Grp B (n + 1), Grp B (n + 1)⁆ : Subgroup _).comap (extU B n) := by
    refine Subgroup.commutator_le.2 fun x hx y hy => ?_
    rw [Subgroup.mem_comap, map_commutatorElement]
    exact Subgroup.commutator_mem_commutator (extU_mem_Grp B n hx) (extU_mem_Grp B n hy)
  exact this hg

end QOU.PathTower
