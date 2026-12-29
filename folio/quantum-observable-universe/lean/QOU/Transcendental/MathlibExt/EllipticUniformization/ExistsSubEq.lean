import QOU.Transcendental.MathlibExt.EllipticUniformization.SecondOrder
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Equation.IsLatticeRangeSubset

/-!
# The Weierstrass function and its derivative separate the points modulo the lattice

If `℘` and `℘'` agree at `a` and `b`, then `℘(z + a) = ℘(z + b)` near `0`, because the difference
`d` satisfies `d'' = 6 (℘(z + a) + ℘(z + b)) d`. So `a - b` is a period of `℘`, and the poles of `℘`
are the points of the lattice.

Archimedean step: T2 `IsLattice.exists_sub_eq`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The point `(℘(z), ℘'(z))` determines `z` modulo the lattice.** -/
theorem IsLattice.exists_sub_eq (h : IsLattice ω) {a b : ℂ} (ha : a ∈ off ω) (hb : b ∈ off ω)
    (h0 : wp ω a = wp ω b) (h1 : deriv (wp ω) a = deriv (wp ω) b) : ∃ g, a - b = ω g := by
  haveI := h.countable
  have an0 : ∀ c ∈ off ω, AnalyticAt ℂ (wp ω) c := fun c hc => DifferentiableOn.analyticAt
    (fun w hw => (h.differentiableAt_wp hw).differentiableWithinAt) (h.isOpen_off.mem_nhds hc)
  have an : ∀ c ∈ off ω, AnalyticAt ℂ (fun z => wp ω (z + c)) 0 := fun c hc => by
    have h2 := an0 c hc
    rw [← zero_add c] at h2
    exact h2.comp (f := fun z : ℂ => z + c) (by fun_prop)
  have ev : ∀ c ∈ off ω, ∀ᶠ z in 𝓝 (0 : ℂ), z + c ∈ off ω := fun c hc => by
    have h2 : ContinuousAt (fun z : ℂ => z + c) 0 := by fun_prop
    exact h2.eventually (by simpa using h.isOpen_off.mem_nhds hc)
  have near : ∀ᶠ z in 𝓝 (0 : ℂ), wp ω (z + a) - wp ω (z + b) = 0 := by
    refine eventually_eq_zero_of_deriv_deriv (s := fun z => 6 * (wp ω (z + a) + wp ω (z + b)))
      ((an a ha).sub (an b hb)) ?_ (by simp [h0]) ?_ ?_
    · have c3 := (an a ha).continuousAt
      have c4 := (an b hb).continuousAt
      fun_prop
    · have h2 : ∀ c ∈ off ω, HasDerivAt (fun z => wp ω (z + c)) (deriv (wp ω) c) 0 := fun c hc => by
        have := (h.differentiableAt_wp hc).hasDerivAt
        exact HasDerivAt.comp_add_const (f := wp ω) (x := 0) (a := c) (by rwa [zero_add])
      exact ((h2 a ha).fun_sub (h2 b hb)).deriv.trans (by rw [h1, sub_self])
    · have h2 : ∀ᶠ z in 𝓝 (0 : ℂ), deriv (fun z => wp ω (z + a) - wp ω (z + b)) z =
          deriv (wp ω) (z + a) - deriv (wp ω) (z + b) := by
        filter_upwards [ev a ha, ev b hb] with z za zb
        exact (((h.differentiableAt_wp za).hasDerivAt.comp_add_const z a).fun_sub
          ((h.differentiableAt_wp zb).hasDerivAt.comp_add_const z b)).deriv
      filter_upwards [h2.eventually_nhds, ev a ha, ev b hb] with z hz za zb
      rw [Filter.EventuallyEq.deriv_eq hz,
        (((an0 _ za).deriv.differentiableAt.hasDerivAt.comp_add_const z a).fun_sub
        ((an0 _ zb).deriv.differentiableAt.hasDerivAt.comp_add_const z b)).deriv,
        h.deriv_deriv_eq za, h.deriv_deriv_eq zb]
      ring
  by_contra hne
  push_neg at hne
  have hδ : a - b ∈ off ω := fun ⟨g, hg⟩ => hne g hg.symm
  set R : Set ℂ := (fun g => ω g - (a - b)) '' Set.univ with hR
  set U : Set ℂ := (Set.range ω ∪ R)ᶜ with hU
  have hUs : ∀ z ∈ U, z ∈ off ω ∧ z + (a - b) ∈ off ω := fun z hz => by
    rw [hU, Set.compl_union] at hz
    refine ⟨hz.1, fun ⟨g, hg⟩ => hz.2 ⟨g, trivial, ?_⟩⟩
    simp only [hg]; ring
  have hUi : ∀ z, z ∈ off ω → z + (a - b) ∈ off ω → z ∈ U := fun z h2 h3 => by
    rw [hU, Set.compl_union]
    refine ⟨h2, fun ⟨g, _, hg⟩ => h3 ⟨g, ?_⟩⟩
    simp only at hg
    rw [← hg]; ring
  have hUc : IsPreconnected U := by
    refine (Set.Countable.isConnected_compl_of_one_lt_rank ?_
      ((Set.countable_range ω).union (Set.countable_univ.image _))).isPreconnected
    rw [Complex.rank_real_complex]; norm_num
  have hE : Set.EqOn (fun z => wp ω (z + (a - b))) (wp ω) U := by
    refine AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (z₀ := b)
      (fun z hz => (an0 _ (hUs z hz).2).comp (f := fun z : ℂ => z + (a - b)) (by fun_prop))
      (fun z hz => an0 z (hUs z hz).1) hUc (hUi b hb (by simpa using ha)) ?_
    have h2 : Tendsto (fun z => z - b) (𝓝 b) (𝓝 0) := by
      have : ContinuousAt (fun z : ℂ => z - b) b := by fun_prop
      simpa using this.tendsto
    filter_upwards [h2.eventually near] with z hz
    have h3 := sub_eq_zero.1 hz
    rw [sub_add_cancel] at h3
    rw [← h3]; congr 1; ring
  obtain ⟨f, hf, e⟩ := h.exists_reg 0
  simp only [map_zero, sub_zero] at e hf
  have hc := (an _ hδ).continuousAt
  have h2 : Tendsto (fun z => z ^ 2 * (wp ω (z + (a - b)) - f z)) (𝓝[≠] (0 : ℂ)) (𝓝 0) := by
    have hf' := hf.continuousAt
    have : ContinuousAt (fun z => z ^ 2 * (wp ω (z + (a - b)) - f z)) 0 := by fun_prop
    have h3 := this.tendsto
    rw [zero_pow two_ne_zero, zero_mul] at h3
    exact h3.mono_left nhdsWithin_le_nhds
  refine one_ne_zero (tendsto_nhds_unique (tendsto_const_nhds.congr' ?_) h2)
  filter_upwards [self_mem_nhdsWithin, h.eventually_off, nhdsWithin_le_nhds (ev _ hδ)] with z hz h3
      h4
  have h5 : z ≠ 0 := hz
  have h6 : wp ω (z + (a - b)) = wp ω z := hE (hUi z h3 h4)
  rw [h6, e]
  field_simp
  ring

end

end MathlibExt.ModularInvariantOrbits
