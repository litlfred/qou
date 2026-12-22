import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLPush
import QOU.Transcendental.BraidKnotOctonion.PLPush.PushSmulOfGaugeEqOne

/-!
# `PLPolyPush`, step 2 of 4: `polySet_mem_nhds`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPolyPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 polySet_mem_nhds
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]


section GaugePolySet

variable [FiniteDimensional ℝ E]
variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}

lemma polySet_mem_nhds (hr : ∀ i, 0 < r i) : polySet φ r ∈ nhds (0 : E) := by
  refine Filter.mem_of_superset ((isOpen_iInter_of_finite (s := fun i => {y : E | φ i y < r i})
    fun i => isOpen_lt (φ i).continuous_of_finiteDimensional continuous_const).mem_nhds ?_) ?_
  · simp only [mem_iInter, mem_setOf_eq, map_zero]
    exact hr
  · intro y hy
    simp only [mem_iInter, mem_setOf_eq] at hy
    exact fun i => (hy i).le


end GaugePolySet
end QOU.MathlibExt.PL
