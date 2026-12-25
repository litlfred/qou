import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.RegularOfTendsto

/-!
# The field of meromorphic functions on a Riemann surface

`Mero X` is the ring of meromorphic functions modulo those that vanish outside a discrete set. For
`X` connected it is a field, with the order `ord x` at each point. `regular F` is the
representative that is holomorphic where the order is not negative (`regular_spec`).

Archimedean step: T3 regular_spec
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

/-- **The regular representative**: near every point it equals the given function outside the point,
and it is holomorphic where the order is not negative. -/
theorem regular_spec (F : Mero X) {f : merFun X} (hf : mk f = F) (x : X) :
    (∀ᶠ y in 𝓝[≠] x, regular F y = (f : X → ℂ) y) ∧
      (0 ≤ ord x F → AnalyticAt ℂ (fun w => regular F ((chartAt ℂ x).symm w)) (chartAt ℂ x x)) := by
  set f₀ := rep F with hf₀
  have hF : mk f₀ = F := mk_rep F
  have hff : ∀ x, ∀ᶠ y in 𝓝[≠] x, (f₀ : X → ℂ) y = (f : X → ℂ) y := mk_eq.1 (hF.trans hf.symm)
  set e := chartAt ℂ x with he
  have hx : x ∈ e.source := mem_chart_source ℂ x
  -- limits in the coordinate `e`
  have key : ∀ w ∈ e.target, ∀ c, Tendsto (fun w => (f₀ : X → ℂ) (e.symm w)) (𝓝[≠] w) (𝓝 c) →
      regular F (e.symm w) = c := fun w hw c h => by
    have hs := e.map_target hw
    refine (regular_of_tendsto ?_).2
    have h1 : Tendsto e (𝓝[≠] (e.symm w)) (𝓝[≠] w) := by
      have := tendsto_coordinate hs
      rwa [e.right_inv hw] at this
    refine (h.comp h1).congr' ?_
    filter_upwards [mem_nhdsWithin_of_mem_nhds (e.open_source.mem_nhds hs)] with y hy
    simp only [Function.comp_apply, e.left_inv hy]
    rfl
  have hnear : ∀ᶠ w in 𝓝[≠] (e x), regular F (e.symm w) = (f₀ : X → ℂ) (e.symm w) := by
    filter_upwards [(f₀.2 x).eventually_analyticAt,
      mem_nhdsWithin_of_mem_nhds (e.open_target.mem_nhds (e.map_source hx))] with w hw hwt
    exact key w hwt _ (hw.continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
  constructor
  · have h1 := (eventually_coordinate hx
      (p := fun y => regular F y = (f₀ : X → ℂ) y)).1 hnear
    filter_upwards [h1, hff x] with y h2 h3
    rw [h2, h3]
  · intro h
    obtain ⟨g, hg, hgf⟩ := exists_analytic (f := f₀) (x := x) (by rw [hF]; exact h)
    refine analyticAt_ext hg ?_
    have h1 : ∀ᶠ w in 𝓝[≠] (e x), regular F (e.symm w) = g w := by
      filter_upwards [hnear, hgf] with w h2 h3
      rw [h2, h3]
    have h2 : regular F (e.symm (e x)) = g (e x) :=
      key _ (e.map_source hx) _ ((hg.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr'
        (hgf.mono fun w hw => hw.symm))
    filter_upwards [eventually_nhdsWithin_iff.1 h1] with w hw
    rcases eq_or_ne w (e x) with rfl | hne
    · exact h2
    · exact hw hne

end connected

end CompactSurface
