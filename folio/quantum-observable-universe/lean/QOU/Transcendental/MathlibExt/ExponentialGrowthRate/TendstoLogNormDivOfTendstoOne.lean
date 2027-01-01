import QOU.Transcendental.MathlibExt.ExponentialGrowthRate.TendstoLogNormModel
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Topology.Algebra.Order.Field

/-!
# `ExponentialGrowthRate`, step 4 of 7: `tendsto_log_norm_div_of_tendsto_one`

Split from `QOU.Transcendental.MathlibExt.ExponentialGrowthRate` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 tendsto_log_norm_div_of_tendsto_one
-/

namespace MathlibExt
open Filter Topology

/-- **The statement a volume-conjecture bridge consumes.**

From the asymptotic expansion alone — no steepest descent, no geometry — the
exponential growth rate of `f` is `Re ζ`.

This is part (C) of `QOU.Archimedean.FiveTwoOhtsukiBridge`, stated once, for any knot
whose Kashaev invariant has such an expansion. -/
theorem tendsto_log_norm_div_of_tendsto_one {f : ℕ → ℂ} {ζ ω : ℂ} (hω : ω ≠ 0) (p : ℝ)
    (hf : ∀ᶠ N in atTop, f N ≠ 0)
    (h : Tendsto
      (fun N : ℕ => f N / (Complex.exp ((N : ℂ) * ζ) * (((N : ℝ) ^ p : ℝ) : ℂ) * ω))
      atTop (𝓝 1)) :
    Tendsto (fun N : ℕ => Real.log ‖f N‖ / (N : ℝ)) atTop (𝓝 ζ.re) := by
  /- **Asymptotic equivalence preserves the exponential growth rate.**

  If `f N / g N → 1` then `(log‖f N‖ − log‖g N‖)/N → 0`. The `(1 + o(1))` factor of an
  asymptotic expansion is invisible at this resolution — which is the entire reason a
  volume conjecture can be read off an expansion whose subleading terms nobody has
  computed. -/
  have tendsto_log_norm_sub_div_atTop {f g : ℕ → ℂ}
      (hf : ∀ᶠ N in atTop, f N ≠ 0) (hg : ∀ᶠ N in atTop, g N ≠ 0)
      (h : Tendsto (fun N => f N / g N) atTop (𝓝 1)) :
      Tendsto (fun N : ℕ => (Real.log ‖f N‖ - Real.log ‖g N‖) / (N : ℝ)) atTop (𝓝 0) := by
    have hnorm : Tendsto (fun N : ℕ => ‖f N / g N‖) atTop (𝓝 1) := by
      simpa using h.norm
    have hlog : Tendsto (fun N : ℕ => Real.log ‖f N / g N‖) atTop (𝓝 0) := by
      have := (Real.continuousAt_log (one_ne_zero)).tendsto.comp hnorm
      simpa [Function.comp_def] using this
    refine Tendsto.congr' ?_ (hlog.div_atTop tendsto_natCast_atTop_atTop)
    filter_upwards [hf, hg] with N hfN hgN
    rw [norm_div, Real.log_div (norm_ne_zero_iff.mpr hfN) (norm_ne_zero_iff.mpr hgN)]
  set g : ℕ → ℂ := fun N => Complex.exp ((N : ℂ) * ζ) * (((N : ℝ) ^ p : ℝ) : ℂ) * ω with hg
  have hgne : ∀ᶠ N : ℕ in atTop, g N ≠ 0 := by
    filter_upwards [eventually_gt_atTop 0] with N hN
    have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
    refine mul_ne_zero (mul_ne_zero (Complex.exp_ne_zero _) ?_) hω
    simpa using (Real.rpow_pos_of_pos hNpos p).ne'
  have hdiff := tendsto_log_norm_sub_div_atTop hf hgne h
  have hmodel := tendsto_log_norm_model ζ ω hω p
  have := hdiff.add hmodel
  simp only [zero_add] at this
  refine this.congr fun N => ?_
  by_cases hN : (N : ℝ) = 0
  · simp [hN]
  · -- unfold `g`, so that `‖g N‖` and the model's norm are syntactically one term;
    -- what remains is `a - b + b = a`.
    simp only [hg]
    field_simp
    ring
end MathlibExt
