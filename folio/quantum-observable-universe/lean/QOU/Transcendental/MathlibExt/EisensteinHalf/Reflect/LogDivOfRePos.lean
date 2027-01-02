import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.TauEq

/-!
# The jump of the double series: `log_div_of_re_pos`

A step of `Reflect`.

Archimedean step: T2 log_div_of_re_pos
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem log_div_of_re_pos {u v : ℂ} (hu : 0 < u.re) (hv : 0 < v.re) :
    log (u / v) = log u - log v := by
  have hu0 : u ≠ 0 := fun h => by simp [h] at hu
  have hv0 : v ≠ 0 := fun h => by simp [h] at hv
  have h1 := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (.inl hu))
  have h2 := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (.inl hv))
  have h3 : exp (log u - log v) = u / v := by rw [exp_sub, exp_log hu0, exp_log hv0]
  rw [← h3, log_exp] <;> rw [sub_im, log_im, log_im] <;> linarith

end MathlibExt.EisensteinHalf
