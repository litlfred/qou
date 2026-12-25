import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.ValOfTendsto

/-!
# Ratios of the coordinates of a projective curve: `order_eq_one`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 order_eq_one
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}

/-- A simple zero has order 1. -/
theorem order_eq_one {g : ℂ → ℂ} {w₀ : ℂ} (hg : AnalyticAt ℂ g w₀) (h0 : g w₀ = 0)
    (hd : deriv g w₀ ≠ 0) : meromorphicOrderAt g w₀ = (1 : ℤ) := by
  have h1 : 0 < meromorphicOrderAt g w₀ := by
    refine (tendsto_zero_iff_meromorphicOrderAt_pos hg.meromorphicAt).1 ?_
    have := hg.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {w₀}ᶜ))
    rwa [h0] at this
  have h2 : meromorphicOrderAt (deriv g) w₀ = 0 := by
    rw [← tendsto_ne_zero_iff_meromorphicOrderAt_eq_zero hg.deriv.meromorphicAt]
    exact ⟨_, hd, hg.deriv.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {w₀}ᶜ))⟩
  rcases h3 : meromorphicOrderAt g w₀ with _ | m
  · exfalso
    have h4 : ∀ᶠ w in 𝓝[≠] w₀, g w = 0 := meromorphicOrderAt_eq_top_iff.1 h3
    have h5 : g =ᶠ[𝓝 w₀] fun _ => 0 := by
      filter_upwards [eventually_nhdsWithin_iff.1 h4] with w hw
      by_cases hww : w = w₀
      · rw [hww, h0]
      · exact hw hww
    apply hd
    rw [h5.deriv_eq, deriv_const]
  · have h3' : meromorphicOrderAt g w₀ = (m : ℤ) := h3
    rw [h3'] at h1
    have hm : 0 < m := by exact_mod_cast h1
    have h5 := order_deriv hg.meromorphicAt hm.ne' h3'
    rw [h2] at h5
    have h6 : (0 : ℤ) = m - 1 := by exact_mod_cast h5
    have : m = 1 := by omega
    exact congrArg _ this

end CompactSurface
