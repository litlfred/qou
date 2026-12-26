import QOU.Transcendental.Observations.CoulombLaplace.EqZeroOfF

/-!
# CoulombLaplace: `extend`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 extend
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

/-- An analytic identity on the positive axis extends to the half plane. -/
theorem extend {G : ℂ → ℂ} (hG : AnalyticOnNhd ℂ G H) (h : ∀ q : ℝ, 0 < q → G q = 0) :
    ∀ z ∈ H, G z = 0 := by
  have h1 : (1 : ℂ) ∈ H := by simp [H]
  have hH : IsPreconnected H := ((convex_Ioi (0 : ℝ)).linear_preimage Complex.reLm).isPreconnected
  have := hG.eqOn_zero_of_preconnected_of_frequently_eq_zero hH h1 (by
    have ht : Tendsto (fun n : ℕ => (((1 : ℝ) + 1 / ((n : ℝ) + 1) : ℝ) : ℂ)) atTop (𝓝[≠] 1) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, Eventually.of_forall fun n => ?_⟩
      · have := (tendsto_one_div_add_atTop_nhds_zero_nat : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0)).const_add (1 : ℝ)
        rw [add_zero] at this
        exact_mod_cast (Complex.continuous_ofReal.tendsto (1 : ℝ)).comp this
      · have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        simp only [mem_compl_iff, mem_singleton_iff]
        intro h
        have h' : (1 : ℝ) + 1 / ((n : ℝ) + 1) = 1 := by exact_mod_cast h
        linarith
    exact ht.frequently (Frequently.of_forall fun n => h _ (by positivity)))
  exact fun z hz => this hz

end QOU.Transcendental.Observations.CoulombLaplace
