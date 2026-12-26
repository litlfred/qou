import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.ExistsAnalytic

/-!
# The field of meromorphic functions on a Riemann surface: `regular_of_tendsto`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 regular_of_tendsto
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]
variable {X}

section connected

variable [T1Space X] [PreconnectedSpace X] [Nonempty X]

theorem regular_of_tendsto {F : Mero X} {y : X} {c : ℂ}
    (h : Tendsto (rep F : X → ℂ) (𝓝[≠] y) (𝓝 c)) :
    0 ≤ ord y F ∧ regular F y = c := by
  set f := rep F with hf
  have hF : mk f = F := mk_rep F
  have h0 : 0 ≤ ord y F := by
    rcases eq_or_ne F 0 with h0 | h0
    · rw [h0, ord_zero]
    · have h1 := (tendsto_nhds_iff_meromorphicOrderAt_nonneg (f.2 y)).1
        ⟨c, h.comp (tendsto_coordinate_symm (mem_chart_source ℂ y))⟩
      have h2 := ordAt_eq_of_mk hF h0 y
      rw [ordAt] at h2
      rw [h2] at h1
      exact_mod_cast h1
  have h1 := h.comp (tendsto_coordinate_symm (mem_chart_source ℂ y))
  refine ⟨h0, ?_⟩
  rw [regular, if_pos h0]
  exact tendsto_nhds_unique (tendsto_normalForm (f.2 y)
    ((tendsto_nhds_iff_meromorphicOrderAt_nonneg (f.2 y)).1 ⟨c, h1⟩)) h1

end connected

end CompactSurface
