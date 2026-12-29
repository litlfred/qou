import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.NeOfNeSymm

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `eventually_far`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 eventually_far
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

/-- Near a point off the chart domain, the coordinates are large. -/
lemma eventually_far [T2Space M] (hk : k.target = univ) {x : M} (hx : x ∉ k.source) (R : ℝ) :
    ∀ᶠ y in 𝓝 x, y ∈ k.source → R < nrm (k y) := by
  have h1 : IsCompact {z : E3 | nrm z ≤ R} := by
    refine Metric.isCompact_of_isClosed_isBounded
      (isClosed_le continuous_nrm continuous_const) ?_
    refine (Metric.isBounded_closedBall (x := (0 : E3)) (r := max R 0)).subset fun z hz => ?_
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg (le_max_right _ _)]
    exact fun i => (abs_apply_le_nrm z i).trans (le_trans hz (le_max_left _ _))
  have h2 : IsCompact (k.symm '' {z : E3 | nrm z ≤ R}) :=
    h1.image_of_continuousOn (k.continuousOn_symm.mono (by rw [hk]; exact subset_univ _))
  have h3 : x ∉ k.symm '' {z : E3 | nrm z ≤ R} := by
    rintro ⟨z, -, rfl⟩
    exact hx (k.map_target (by rw [hk]; exact mem_univ _))
  filter_upwards [h2.isClosed.isOpen_compl.mem_nhds h3] with y hy hys
  by_contra h
  exact hy ⟨k y, not_lt.1 h, k.left_inv hys⟩

end MathlibExt.KhesinClosed
