import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.SummableTau

/-!
# The jump of the double series: `tendsto_log_add`

A step of `Reflect`.

Archimedean step: T2 tendsto_log_add
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem tendsto_log_add (a s : ℂ) (hs : s ∈ slitPlane) :
    Tendsto (fun N : ℕ => log (a + s * N) - (Real.log N : ℂ)) atTop (𝓝 (log s)) := by
  have h1 : Tendsto (fun N : ℕ => a * ((N : ℂ))⁻¹ + s) atTop (𝓝 (a * 0 + s)) :=
    (RCLike.tendsto_inverse_atTop_nhds_zero_nat ℂ).const_mul a |>.add_const s
  rw [mul_zero, zero_add] at h1
  refine ((continuousAt_clog hs).tendsto.comp h1).congr' ?_
  filter_upwards [eventually_gt_atTop 0, h1.eventually_ne (slitPlane_ne_zero hs)] with N hN hne
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  show log (a * (N : ℂ)⁻¹ + s) = _
  have h2 : a + s * N = ((N : ℝ) : ℂ) * (a * (N : ℂ)⁻¹ + s) := by push_cast; field_simp
  rw [h2, log_ofReal_mul hN' hne, add_sub_cancel_left]

end MathlibExt.EisensteinHalf
