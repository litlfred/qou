import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OnAxis.LimitOnAxis

/-!
# The theorem for complex parameters: `exists_log_of_norm`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exists_log_of_norm`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- A limit of `log ‖J N‖ / N` with a positive value gives a limit of logarithms of `J N`. -/
theorem exists_log_of_norm {J : ℕ → ℂ} {H : ℝ} (hH : 0 < H)
    (h : Tendsto (fun N : ℕ => Real.log ‖J N‖ / N) atTop (𝓝 H)) :
    ∃ l : ℕ → ℂ, (∀ᶠ N in atTop, exp (l N) = J N) ∧
      Tendsto (fun N : ℕ => l N / N) atTop (𝓝 (H : ℂ)) := by
  refine ⟨fun N => log (J N), ?_, ?_⟩
  · filter_upwards [h.eventually (lt_mem_nhds hH)] with N h1
    refine Complex.exp_log fun h0 => ?_
    rw [h0, norm_zero, Real.log_zero, zero_div] at h1
    exact lt_irrefl _ h1
  · have h1 : Tendsto (fun N : ℕ => (arg (J N)) / (N : ℝ)) atTop (𝓝 0) := by
      refine squeeze_zero_norm (fun N => ?_) ((tendsto_const_nhds (x := Real.pi)).div_atTop
        (tendsto_natCast_atTop_atTop (R := ℝ)))
      rw [norm_div, Real.norm_natCast, Real.norm_eq_abs]
      exact div_le_div_of_nonneg_right (abs_arg_le_pi _) (Nat.cast_nonneg _)
    have h2 := ((Complex.continuous_ofReal.tendsto _).comp h).add
      (((Complex.continuous_ofReal.tendsto _).comp h1).mul_const I)
    rw [Complex.ofReal_zero, zero_mul, add_zero] at h2
    refine h2.congr fun N => ?_
    simp only [Function.comp]
    rw [Complex.log]
    push_cast; ring

end MathlibExt.MurakamiYokota
