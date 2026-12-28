import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OnAxis.GrowthOfTop

/-!
# The limit on the imaginary axis: `top_of_growth`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `top_of_growth`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt)
open BlochWignerLobachevsky (Cl_2_neg)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- The converse direction. -/
theorem top_of_growth {A J c : ℕ → ℝ} {H : ℝ} (hH : 0 < H)
    (hb : ∀ᶠ N in atTop, J N ≤ N * (1 + A N)) (hJ0 : ∀ᶠ N in atTop, 0 ≤ J N)
    (hA0 : ∀ᶠ N in atTop, 0 < A N) (hc : ∀ᶠ N in atTop, c N ≤ 0)
    (hA : Tendsto (fun N : ℕ => Real.log (A N) / N - c N) atTop (𝓝 H))
    (hJ : Tendsto (fun N : ℕ => Real.log (J N) / N) atTop (𝓝 H)) : Tendsto c atTop (𝓝 0) := by
  have hN2 : Tendsto (fun N : ℕ => (Real.log 2 + Real.log N) / N) atTop (𝓝 0) := by
    have := (tendsto_const_nhds (x := Real.log 2)).div_atTop
      (tendsto_natCast_atTop_atTop (R := ℝ)) |>.add log_div_tendsto_zero
    rw [add_zero] at this
    exact this.congr fun N => (add_div _ _ _).symm
  have h1 := hJ.sub hN2
  rw [sub_zero] at h1
  have h2 := h1.sub hA
  rw [sub_self] at h2
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h2 tendsto_const_nhds ?_ hc
  filter_upwards [h1.eventually (lt_mem_nhds hH), hb, hJ0, hA0, eventually_gt_atTop 0]
    with N a b c0 d e
  have hN : (0 : ℝ) < N := by exact_mod_cast e
  rw [← sub_div] at a ⊢
  have a' := (div_pos_iff_of_pos_right hN).1 a
  have hJp : 0 < J N := by
    refine lt_of_le_of_ne c0 fun h0 => ?_
    rw [← h0, Real.log_zero, ← Real.log_mul two_ne_zero hN.ne'] at a'
    have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast e
    linarith [Real.log_nonneg (by linarith : (1 : ℝ) ≤ 2 * N)]
  rw [← Real.log_mul two_ne_zero hN.ne'] at a' ⊢
  have h3 : 2 * N < J N := (Real.log_lt_log_iff (by positivity) hJp).1 (by linarith)
  have h4 : J N ≤ 2 * N * A N := by
    have : 1 ≤ A N := by
      by_contra hcon
      nlinarith [not_le.1 hcon]
    nlinarith
  have h5 := Real.log_le_log hJp h4
  rw [Real.log_mul (by positivity) d.ne'] at h5
  have h6 : (Real.log (J N) - Real.log (2 * N)) / N ≤ Real.log (A N) / N :=
    div_le_div_of_nonneg_right (by linarith) hN.le
  linarith

end MathlibExt.MurakamiYokota
