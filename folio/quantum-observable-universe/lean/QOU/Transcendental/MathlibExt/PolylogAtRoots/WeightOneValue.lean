import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import QOU.Transcendental.MathlibExt.PolylogAtRoots.Span

/-!
# The values of weight one

If the partial sums of `∑ ζ ^ k / k` converge, for `ζ ≠ 1` on the unit circle, their limit is `-log (1 - ζ)`.

Archimedean step: T3 `eq_neg_log_of_tendsto_polylogSum`: Abel's limit theorem carries the logarithm series from the open
disc to its boundary.
-/

set_option autoImplicit false

open Filter Topology

/-- **The value of the word `(1, ζ)`** is `-log (1 - ζ)`. -/
theorem eq_neg_log_of_tendsto_polylogSum {ζ v : ℂ} (hζ : ‖ζ‖ = 1) (h1 : ζ ≠ 1)
    (h : Tendsto (polylogSum [(1, ζ)]) atTop (𝓝 v)) : v = -Complex.log (1 - ζ) := by
  set f : ℕ → ℂ := fun n => ζ ^ n / n with hf
  have hs : Tendsto (fun n => ∑ i ∈ Finset.range n, f i) atTop (𝓝 v) := by
    refine (tendsto_add_atTop_iff_nat 1).1 (h.congr fun K => ?_)
    rw [Finset.sum_range_succ']
    simp [polylogSum, hf]
  have habel := Complex.tendsto_tsum_powerSeries_nhdsWithin_lt hs
  have hmem : 1 - ζ ∈ Complex.slitPlane := by
    left
    have hre : ζ.re ≤ 1 := hζ ▸ Complex.re_le_norm ζ
    have hne : ζ.re ≠ 1 := fun hr => h1 <| by
      have h2 : ζ.re ^ 2 + ζ.im ^ 2 = 1 := by
        have := Complex.sq_norm ζ; rw [hζ, Complex.normSq_apply] at this; nlinarith
      rw [hr] at h2
      exact Complex.ext hr (by simpa using h2)
    simpa using lt_of_le_of_ne hre hne
  have hcont : Tendsto (fun x : ℝ => -Complex.log (1 - (x : ℂ) * ζ)) (𝓝[<] 1) (𝓝 (-Complex.log (1 - ζ))) := by
    have hc : ContinuousAt (fun x : ℝ => -Complex.log (1 - (x : ℂ) * ζ)) 1 := by
      refine (ContinuousAt.clog (by fun_prop) (by simpa using hmem)).neg
    simpa using hc.tendsto.mono_left nhdsWithin_le_nhds
  refine tendsto_nhds_unique (Filter.tendsto_map'_iff.1 habel) (hcont.congr' ?_)
  have hI : Set.Ioo (0 : ℝ) 1 ∈ 𝓝[<] (1 : ℝ) := Ioo_mem_nhdsLT zero_lt_one
  filter_upwards [hI] with x hx
  have hn : ‖(x : ℂ) * ζ‖ < 1 := by
    rw [norm_mul, hζ, mul_one, Complex.norm_real, Real.norm_of_nonneg hx.1.le]; exact hx.2
  rw [← (Complex.hasSum_taylorSeries_neg_log hn).tsum_eq]
  exact tsum_congr fun n => by simp [hf, mul_pow]; ring
