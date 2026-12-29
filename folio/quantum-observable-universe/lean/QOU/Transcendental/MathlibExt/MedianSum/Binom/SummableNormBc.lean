import QOU.Transcendental.MathlibExt.MedianSum.Binom.HasSumBc

/-!
# The binomial series of `(1 - x)^p` and its remainder: `summable_norm_bc`

A step of `Binom`.

Archimedean step: T2 summable_norm_bc
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

theorem summable_norm_bc (p : ℝ) : Summable fun n => ‖bc p n‖ * (1 / 2 : ℝ) ^ n := by
  have := (hasSum_bc p (x := (1 / 2 : ℂ)) (by norm_num)).summable.norm
  simpa using this

end MathlibExt.MedianSum
