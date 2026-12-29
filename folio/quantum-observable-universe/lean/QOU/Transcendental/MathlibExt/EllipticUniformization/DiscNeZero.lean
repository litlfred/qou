import QOU.Transcendental.MathlibExt.EllipticUniformization.DerivSq
import QOU.Transcendental.MathlibExt.EllipticUniformization.ExistsWpEq
import QOU.Transcendental.MathlibExt.EllipticUniformization.SecondOrder
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The discriminant of a lattice is not zero

With `g₂ = 60 G₄` and `g₃ = 140 G₆`, suppose that `g₂³ = 27 g₃²`. Then `4 x³ - g₂ x - g₃` has a
double root `e`. At a point where `℘ = e` also `℘' = 0`, and `℘ - e` satisfies the linear equation
`d'' = 6 (℘ + e) d`. So `℘` is constant, but `℘` takes every value.

Archimedean step: T2 `IsLattice.disc_ne_zero`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The discriminant of a lattice is not zero.** -/
theorem IsLattice.disc_ne_zero (h : IsLattice ω) :
    (60 * eis ω 4) ^ 3 - 27 * (140 * eis ω 6) ^ 2 ≠ 0 := by
  intro h0
  haveI := h.countable
  have hUc : IsPreconnected (off ω) := by
    refine (Set.Countable.isConnected_compl_of_one_lt_rank ?_
        (Set.countable_range ω)).isPreconnected
    rw [Complex.rank_real_complex]; norm_num
  obtain ⟨e, h2, h3⟩ : ∃ e : ℂ, 60 * eis ω 4 = 12 * e ^ 2 ∧ 140 * eis ω 6 = -8 * e ^ 3 := by
    obtain ⟨e, he⟩ := IsAlgClosed.exists_pow_nat_eq (5 * eis ω 4) (n := 2) (by norm_num)
    have h4 : (140 * eis ω 6) ^ 2 = (8 * e ^ 3) ^ 2 := by
      have : (140 * eis ω 6) ^ 2 = (60 * eis ω 4) ^ 3 / 27 := by linear_combination -h0 / 27
      rw [this, show 60 * eis ω 4 = 12 * (5 * eis ω 4) by ring, ← he]; ring
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h4 with h5 | h5
    · exact ⟨-e, by linear_combination -12 * he, by rw [h5]; ring⟩
    · exact ⟨e, by linear_combination -12 * he, by rw [h5]; ring⟩
  obtain ⟨a, ha, hae⟩ := h.exists_wp_eq e
  have an0 : ∀ c ∈ off ω, AnalyticAt ℂ (wp ω) c := fun c hc => DifferentiableOn.analyticAt
    (fun w hw => (h.differentiableAt_wp hw).differentiableWithinAt) (h.isOpen_off.mem_nhds hc)
  have hd0 : deriv (wp ω) a = 0 := by
    refine pow_eq_zero_iff two_ne_zero |>.1 ?_
    rw [h.deriv_sq ha, hae]; linear_combination -e * h2 - h3
  have h1 : ContinuousAt (fun z : ℂ => z + a) 0 := by fun_prop
  have ev : ∀ᶠ z in 𝓝 (0 : ℂ), z + a ∈ off ω :=
    h1.eventually (by simpa using h.isOpen_off.mem_nhds ha)
  have an : AnalyticAt ℂ (fun z => wp ω (z + a)) 0 := by
    have h2 := an0 a ha
    rw [← zero_add a] at h2
    exact h2.comp (f := fun z : ℂ => z + a) (by fun_prop)
  have near : ∀ᶠ z in 𝓝 (0 : ℂ), wp ω (z + a) - e = 0 := by
    refine eventually_eq_zero_of_deriv_deriv (s := fun z => 6 * (wp ω (z + a) + e))
      (an.sub analyticAt_const) ?_ (by simp [hae]) ?_ ?_
    · have c3 := an.continuousAt
      fun_prop
    · have := (h.differentiableAt_wp ha).hasDerivAt
      rw [← zero_add a] at this
      rw [(this.comp_add_const.sub_const e).deriv, zero_add, hd0]
    · have h4 : ∀ᶠ z in 𝓝 (0 : ℂ), deriv (fun z => wp ω (z + a) - e) z = deriv (wp ω) (z + a) := by
        filter_upwards [ev] with z za
        exact (((h.differentiableAt_wp za).hasDerivAt.comp_add_const z a).sub_const e).deriv
      filter_upwards [h4.eventually_nhds, ev] with z hz za
      rw [Filter.EventuallyEq.deriv_eq hz,
        ((an0 _ za).deriv.differentiableAt.hasDerivAt.comp_add_const z a).deriv,
        h.deriv_deriv_eq za]
      linear_combination -h2 / 2
  have hE : Set.EqOn (wp ω) (fun _ => e) (off ω) := by
    refine AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (z₀ := a) an0
      (fun _ _ => analyticAt_const) hUc ha ?_
    have h2 : Tendsto (fun z => z - a) (𝓝 a) (𝓝 0) := by
      have : ContinuousAt (fun z : ℂ => z - a) a := by fun_prop
      simpa using this.tendsto
    filter_upwards [h2.eventually near] with z hz
    have h3 := sub_eq_zero.1 hz
    rwa [sub_add_cancel] at h3
  obtain ⟨b, hb, hbe⟩ := h.exists_wp_eq (e + 1)
  have := (hE hb).symm.trans hbe
  simp at this

end

end MathlibExt.ModularInvariantOrbits
