import QOU.Transcendental.MassTheory.CrewPartialTheta.NaturalBoundary.AnalyticIsAsymptoticAt

/-!
# Resurgence of partial theta series: the natural boundary: `tendsto_first_term`

A step of `NaturalBoundary`.

Archimedean step: T2 tendsto_first_term
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open QOU.MassTheory.McSpiritRolenModularResurgence (IsAsymptoticAt isAsymptoticAt_of_large
  ray_asymptotic)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The first term dominates: `Σ d_m (m₀/m)^{n+1} → d_{m₀}`. -/
theorem tendsto_first_term {d : ℕ → ℂ} (hd : Summable fun m : ℕ => ‖d m‖ / (m : ℝ) ^ (0 + 1))
    {m₀ : ℕ} (h0 : 0 < m₀) (hz : ∀ m < m₀, d m = 0) :
    Tendsto (fun n : ℕ => ∑' m : ℕ, d m * ((m₀ : ℂ) / m) ^ (n + 1)) atTop (𝓝 (d m₀)) := by
  have hm₀ : (0 : ℝ) < m₀ := by exact_mod_cast h0
  have e : ∑' m : ℕ, (if m = m₀ then d m₀ else 0) = d m₀ := tsum_ite_eq _ _
  rw [← e]
  refine tendsto_tsum_of_dominated_convergence (bound := fun m => m₀ * (‖d m‖ / (m : ℝ) ^ (0 + 1)))
    (hd.mul_left _) (fun m => ?_) (.of_forall fun n m => ?_)
  · rcases lt_trichotomy m m₀ with h | rfl | h
    · simp [hz m h, h.ne]
    · have : (m : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
      simp [div_self this]
    · rw [if_neg h.ne', ← mul_zero (d m)]
      refine Tendsto.const_mul _ ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one ?_).comp
        (tendsto_add_atTop_nat 1))
      have : (m₀ : ℝ) < m := by exact_mod_cast h
      rw [norm_div, Complex.norm_natCast, Complex.norm_natCast, div_lt_one (hm₀.trans this)]
      exact this
  · rcases lt_or_ge m m₀ with h | h
    · simp [hz m h]
    · have h1 : (m₀ : ℝ) ≤ m := by exact_mod_cast h
      have h2 : (m₀ : ℝ) / m ≤ 1 := (div_le_one (hm₀.trans_le h1)).2 h1
      rw [norm_mul, norm_pow, norm_div, Complex.norm_natCast, Complex.norm_natCast]
      calc _ ≤ ‖d m‖ * ((m₀ : ℝ) / m) := by
            gcongr
            exact pow_le_of_le_one (by positivity) h2 (Nat.succ_ne_zero n)
        _ = _ := by beta_reduce; rw [zero_add, pow_one]; ring

end MathlibExt.PartialTheta
