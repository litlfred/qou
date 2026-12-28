import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Complex.Basic

/-!
# The second order at a critical point

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 second_order
-/

set_option autoImplicit false

namespace Complex.StateHeight

open Set Filter Topology

/-- **At a critical point** `(f(z₀ + hu) − f(z₀))/h² → a u²/2` as `h → 0+`, where `a` is the second derivative. -/
theorem second_order {f f' : ℂ → ℂ} {z₀ a : ℂ} (h1 : ∀ᶠ z in 𝓝 z₀, HasDerivAt f (f' z) z) (h2 : HasDerivAt f' a z₀)
    (h0 : f' z₀ = 0) (u : ℂ) :
    Tendsto (fun h : ℝ => (f (z₀ + h * u) - f z₀) / (h : ℂ) ^ 2) (𝓝[>] 0) (𝓝 (a * u ^ 2 / 2)) := by
  rw [Metric.tendsto_nhdsWithin_nhds]
  intro ε hε
  obtain ⟨M, hM⟩ : ∃ M, M = ‖u‖ + 1 := ⟨_, rfl⟩
  have M0 : 0 < M := by rw [hM]; positivity
  -- the derivative is `a (z − z₀) + o(z − z₀)`
  have lo := (hasDerivAt_iff_isLittleO.1 h2).def (c := ε / (2 * M ^ 2)) (by positivity)
  obtain ⟨ρ, ρ0, hρ⟩ := Metric.eventually_nhds_iff.1 (h1.and lo)
  refine ⟨ρ / M, by positivity, fun {h} hh hd => ?_⟩
  have h0' : 0 < h := hh
  rw [dist_zero_right, Real.norm_of_nonneg h0'.le, lt_div_iff₀ M0] at hd
  have near : ∀ x ∈ Icc 0 h, dist (z₀ + (x : ℂ) * u) z₀ < ρ := fun x hx => by
    rw [dist_eq_norm, add_sub_cancel_left, norm_mul, norm_real, Real.norm_of_nonneg hx.1]
    refine lt_of_le_of_lt ?_ hd
    have : ‖u‖ ≤ M := by rw [hM]; linarith
    exact mul_le_mul hx.2 this (norm_nonneg _) h0'.le
  obtain ⟨g, hg⟩ : ∃ g : ℝ → ℂ, ∀ x, g x = f (z₀ + x * u) - a * u ^ 2 / 2 * (x : ℂ) ^ 2 := ⟨_, fun _ => rfl⟩
  have dg : ∀ x ∈ Icc 0 h, HasDerivWithinAt g ((f' (z₀ + x * u) - a * (x * u)) * u) (Icc 0 h) x := fun x hx => by
    have k := (hρ (near x hx)).1
    have l : HasDerivAt (fun x : ℝ => z₀ + (x : ℂ) * u) u x := by
      simpa using ((hasDerivAt_id (x : ℂ)).comp_ofReal.mul_const u).const_add z₀
    have p : HasDerivAt (fun x : ℝ => a * u ^ 2 / 2 * (x : ℂ) ^ 2) (a * u ^ 2 / 2 * (2 * x)) x := by
      simpa using ((hasDerivAt_pow 2 (x : ℂ)).comp_ofReal).const_mul (a * u ^ 2 / 2)
    have := (k.comp x l).sub p
    rw [funext hg]
    exact (this.congr_deriv (by ring)).hasDerivWithinAt
  have bd : ∀ x ∈ Icc 0 h, ‖(f' (z₀ + x * u) - a * (x * u)) * u‖ ≤ ε / (2 * M ^ 2) * (h * M) * M := fun x hx => by
    have k := (hρ (near x hx)).2
    rw [h0, sub_zero, add_sub_cancel_left, smul_eq_mul, mul_comm _ a] at k
    have um : ‖u‖ ≤ M := by rw [hM]; linarith
    rw [norm_mul]
    refine mul_le_mul (k.trans ?_) um (norm_nonneg _) (by positivity)
    rw [norm_mul, norm_real, Real.norm_of_nonneg hx.1]
    gcongr; exact hx.2
  have mv := (convex_Icc 0 h).norm_image_sub_le_of_norm_hasDerivWithin_le dg bd (left_mem_Icc.2 h0'.le) (right_mem_Icc.2 h0'.le)
  rw [hg, hg, ofReal_zero, zero_mul, add_zero, sub_zero, Real.norm_of_nonneg h0'.le] at mv
  have hc : (h : ℂ) ≠ 0 := by exact_mod_cast h0'.ne'
  rw [dist_eq_norm]
  have e : (f (z₀ + h * u) - f z₀) / (h : ℂ) ^ 2 - a * u ^ 2 / 2 =
      (f (z₀ + h * u) - a * u ^ 2 / 2 * (h : ℂ) ^ 2 - (f z₀ - a * u ^ 2 / 2 * 0 ^ 2)) / (h : ℂ) ^ 2 := by field_simp; ring
  rw [e, norm_div, norm_pow, norm_real, Real.norm_of_nonneg h0'.le, div_lt_iff₀ (by positivity)]
  refine mv.trans_lt ?_
  have : ε / (2 * M ^ 2) * (h * M) * M * h = ε / 2 * h ^ 2 := by field_simp
  rw [this]; nlinarith [mul_pos hε (pow_pos h0' 2)]

end Complex.StateHeight
