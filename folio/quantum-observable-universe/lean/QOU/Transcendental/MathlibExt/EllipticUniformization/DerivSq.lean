import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Equation.IsLatticeDerivDerivEq
import Mathlib.Analysis.Calculus.MeanValue

/-!
# The differential equation of first order of the Weierstrass function

`℘'² = 4 ℘³ - 60 G₄ ℘ - 140 G₆`. By `℘'' = 6 ℘² - 30 G₄` the derivative of
`℘'² - 4 ℘³ + 60 G₄ ℘` is zero, and the expansion at `0` gives the constant.

Archimedean step: T2 `IsLattice.deriv_sq`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The differential equation** `℘'² = 4 ℘³ - 60 G₄ ℘ - 140 G₆`. -/
theorem IsLattice.deriv_sq (h : IsLattice ω) {z : ℂ} (hz : z ∈ off ω) :
    deriv (wp ω) z ^ 2 = 4 * wp ω z ^ 3 - 60 * eis ω 4 * wp ω z - 140 * eis ω 6 := by
  haveI := h.countable
  have hUc : IsPreconnected (off ω) := by
    refine (Set.Countable.isConnected_compl_of_one_lt_rank ?_
        (Set.countable_range ω)).isPreconnected
    rw [Complex.rank_real_complex]; norm_num
  set F : ℂ → ℂ := fun z => deriv (wp ω) z ^ 2 - 4 * wp ω z ^ 3 + 60 * eis ω 4 * wp ω z with hF
  have hd : ∀ w ∈ off ω, HasDerivAt F 0 w := fun w hw => by
    have a1 : AnalyticAt ℂ (wp ω) w :=
      DifferentiableOn.analyticAt (fun w hw => (h.differentiableAt_wp hw).differentiableWithinAt)
        (h.isOpen_off.mem_nhds hw)
    have h1 := a1.differentiableAt.hasDerivAt
    have h2 := a1.deriv.differentiableAt.hasDerivAt
    have h3 := ((h2.fun_pow 2).fun_sub ((h1.fun_pow 3).const_mul 4)).fun_add
      (h1.const_mul (60 * eis ω 4))
    refine h3.congr_deriv ?_
    rw [h.deriv_deriv_eq hw]; push_cast; ring
  have hconst : ∀ w ∈ off ω, F w = F z := fun w hw =>
    h.isOpen_off.is_const_of_deriv_eq_zero hUc
      (fun x hx => (hd x hx).differentiableAt.differentiableWithinAt) (fun x hx => (hd x hx).deriv)
      hw hz
  obtain ⟨k, hk, e⟩ := h.exists_expansion
  set u : ℂ → ℂ := fun z => 3 * eis ω 4 + 5 * eis ω 6 * z ^ 2 + z ^ 3 * k z with hu
  have hkd := hk.deriv.continuousAt
  have hkc := hk.continuousAt
  have key : ∀ᶠ w in 𝓝[≠] (0 : ℂ), F z = -140 * eis ω 6 - 32 * w * k w - 4 * w ^ 2 * deriv k w +
      w ^ 2 * (2 * u w + w * (10 * eis ω 6 * w + 3 * w ^ 2 * k w + w ^ 3 * deriv k w)) ^ 2 -
      12 * w ^ 2 * u w ^ 2 - 4 * w ^ 6 * u w ^ 3 + 60 * eis ω 4 * w ^ 2 * u w := by
    filter_upwards [self_mem_nhdsWithin, h.eventually_off, nhdsWithin_le_nhds e.eventually_nhds,
      nhdsWithin_le_nhds hk.eventually_analyticAt] with w hw hw1 he hka
    have hw' : w ≠ 0 := hw
    rw [← hconst w hw1]
    have h1 := hka.differentiableAt.hasDerivAt
    have hw2 : HasDerivAt (fun z : ℂ => z ^ 2) (2 * w) w := by simpa using hasDerivAt_pow 2 w
    have hw3 : HasDerivAt (fun z : ℂ => z ^ 3) (3 * w ^ 2) w := by simpa using hasDerivAt_pow 3 w
    have h2 : HasDerivAt u (10 * eis ω 6 * w + 3 * w ^ 2 * k w + w ^ 3 * deriv k w) w := by
      refine (((hw2.const_mul (5 * eis ω 6)).const_add (3 * eis ω 4)).fun_add
        (hw3.fun_mul h1)).congr_deriv ?_
      ring
    have h3 : HasDerivAt (fun z => (z ^ 2)⁻¹ + z ^ 2 * u z)
        (-(2 * w) / (w ^ 2) ^ 2 + (2 * w * u w + w ^ 2 *
          (10 * eis ω 6 * w + 3 * w ^ 2 * k w + w ^ 3 * deriv k w))) w :=
      (hw2.fun_inv (pow_ne_zero 2 hw')).fun_add (hw2.fun_mul h2)
    have h4 : deriv (wp ω) w = _ := (h3.congr_of_eventuallyEq he).deriv
    simp only [hF]
    rw [h4, he.self_of_nhds]
    have h5 : k w = (u w - 3 * eis ω 4 - 5 * eis ω 6 * w ^ 2) / w ^ 3 := by
      rw [eq_div_iff (pow_ne_zero 3 hw'), hu]; ring
    have h6 : 3 * eis ω 4 + 5 * eis ω 6 * w ^ 2 + w ^ 3 * k w = u w := rfl
    rw [h6, h5]
    field_simp
    ring
  have hc : ContinuousAt (fun w => -140 * eis ω 6 - 32 * w * k w - 4 * w ^ 2 * deriv k w +
      w ^ 2 * (2 * u w + w * (10 * eis ω 6 * w + 3 * w ^ 2 * k w + w ^ 3 * deriv k w)) ^ 2 -
      12 * w ^ 2 * u w ^ 2 - 4 * w ^ 6 * u w ^ 3 + 60 * eis ω 4 * w ^ 2 * u w) 0 := by
    have : ContinuousAt u 0 := by fun_prop
    fun_prop
  have h1 := tendsto_nhds_unique (tendsto_const_nhds.congr' key)
    (hc.tendsto.mono_left nhdsWithin_le_nhds)
  simp only [hF] at h1
  simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero, zero_mul, sub_zero,
    add_zero] at h1
  linear_combination h1

end

end MathlibExt.ModularInvariantOrbits
