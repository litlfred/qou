import QOU.Transcendental.SimplexGluing.PillowTopology
import Mathlib.Topology.Order.Compact

/-!
# SimplexGluing: the pillowcase is compact

* `isCompact_pillowcase`: the pillowcase is the image of a square.

Archimedean step: T3 `isCompact_pillowcase`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

/-- **The pillowcase is compact.** -/
theorem isCompact_pillowcase : IsCompact (univ : Set (Pillowcase ℝ)) := by
  have : (univ : Set (Pillowcase ℝ)) = Pillowcase.mk '' (Icc (0 : ℝ) 2 ×ˢ Icc (0 : ℝ) 2) := by
    refine (eq_univ_of_forall fun z => ?_).symm
    obtain ⟨x, rfl⟩ := Quot.exists_rep z
    obtain ⟨y, h, a, b, c⟩ := PillowRel.exists_mem_triangle x
    exact ⟨y, ⟨⟨a, by linarith⟩, b, by linarith⟩, (Pillowcase.mk_eq_iff.2 h).symm⟩
  rw [this]
  exact (isCompact_Icc.prod isCompact_Icc).image pillow_topology.1

instance : CompactSpace (Pillowcase ℝ) := ⟨isCompact_pillowcase⟩

end QOU.Core.SimplexGluing
