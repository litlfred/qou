import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.AnalyticAtExt

/-!
# The field of meromorphic functions on a Riemann surface: `exists_analytic`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 exists_analytic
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

/-- If the order is not negative, the function extends analytically. -/
theorem exists_analytic {f : merFun X} {x : X} (h : 0 ≤ ord x (mk f)) :
    ∃ h : ℂ → ℂ, AnalyticAt ℂ h (chartAt ℂ x x) ∧
      ∀ᶠ w in 𝓝[≠] (chartAt ℂ x x), (f : X → ℂ) ((chartAt ℂ x).symm w) = h w := by
  rcases eq_or_ne (mk f) 0 with h0 | h0
  · refine ⟨fun _ => 0, analyticAt_const, ?_⟩
    exact (eventually_coordinate (mem_chart_source ℂ x)).2 (mk_eq_zero.1 h0 x)
  · obtain ⟨g, hg, -, hgf⟩ := (meromorphicOrderAt_eq_int_iff (f.2 x)).1 (coe_ord h0 x)
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le h
    refine ⟨fun w => (w - chartAt ℂ x x) ^ n * g w,
      ((analyticAt_id.sub analyticAt_const).pow n).mul hg, ?_⟩
    filter_upwards [hgf] with w hw
    rw [hw, hn, zpow_natCast, smul_eq_mul]

end connected

end CompactSurface
