import QOU.Transcendental.MathlibExt.ConeCoverHomology
import QOU.Transcendental.MathlibExt.CoveringHomotopyGroup

/-!
# PlusCovering: `mk_proj`

* `normal_range_proj`
* `mk_proj`

Archimedean step: T3 `mk_proj`
-/

open CategoryTheory TopCat ChainComplex

universe u

namespace AcyclicCover

variable (P : Type u) [Group P]

instance normal_range_proj : (proj P).range.Normal where
  conj_mem x hx g := by
    have h : (proj P).range.map (MulAut.conj g).toMonoidHom ≤ (proj P).range := by
      refine le_range_proj _ ?_
      rw [← Subgroup.map_commutator, commutator_range_proj]
    exact h ⟨x, hx, rfl⟩

theorem mk_proj (x : AcyclicCover P) :
    QuotientGroup.mk' (proj P).range (proj P x) = 1 := (QuotientGroup.eq_one_iff _).mpr ⟨x, rfl⟩

end AcyclicCover
