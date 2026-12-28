import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.ExistsKernelBound

/-!
# Three edges are negligible: `kernel_shift`

A step of `Edges`.

Archimedean step: T3 kernel_shift
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem kernel_shift (hu : 0 < u) {N : ℕ} (hN : 0 < N) (v : ℝ) :
    exp (2 * Real.pi * I * (v + 2 * Real.pi * I) / (xiOf u / N)) =
      exp (2 * Real.pi * I * ((v - u : ℝ) : ℂ) / (xiOf u / N)) := by
  have hx0 : xiOf u ≠ 0 := norm_pos_iff.1 (xiOf_norm_pos hu)
  have : 2 * Real.pi * I * (v + 2 * Real.pi * I) / (xiOf u / N) =
      2 * Real.pi * I * ((v - u : ℝ) : ℂ) / (xiOf u / N) + N * (2 * Real.pi * I) := by
    have e : (v + 2 * Real.pi * I : ℂ) = ((v - u : ℝ) : ℂ) + xiOf u := by
      unfold xiOf; push_cast; ring
    rw [e, kernel_arg u N, kernel_arg u N]; field_simp
  rw [this, Complex.exp_add, Complex.exp_nat_mul_two_pi_mul_I, mul_one]

end MathlibExt.FigureEightGrowth
