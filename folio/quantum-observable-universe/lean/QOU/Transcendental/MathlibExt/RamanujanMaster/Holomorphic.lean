/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.Defs

/-!
# The integrand is holomorphic off its poles

`Γ(s + m)` is holomorphic for `Re s > -m`, and the denominator vanishes only at `0, -1, …, -(k-1)`.

Archimedean step: T3 `Admissible.differentiableAt_R`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- `R φ x m k` is holomorphic off its poles. -/
theorem Admissible.differentiableAt_R (H : Admissible φ A P C δ) {x : ℝ} (hx : 0 < x) {m k : ℕ}
    {s : ℂ} (h0 : 0 < s.re + m) (h1 : s.re < δ) (hj : ∀ j < k, s + j ≠ 0) :
    DifferentiableAt ℂ (R φ x m k) s := by
  have ho : IsOpen {z : ℂ | -δ < z.re} := isOpen_lt continuous_const continuous_re
  have h2 : DifferentiableAt ℂ φ (-s) := H.diff.differentiableAt (ho.mem_nhds (by simpa using h1))
  have hx' : (x : ℂ) ≠ 0 := ofReal_ne_zero.2 hx.ne'
  have hG : DifferentiableAt ℂ Gamma (s + m) := by
    refine differentiableAt_Gamma _ fun n h => ?_
    have := congrArg re h
    simp at this
    have hm : (0 : ℝ) ≤ n := n.cast_nonneg
    linarith
  refine ((hG.comp s (differentiableAt_id.add_const _)).div ?_ ?_).mul
    ((h2.comp s differentiableAt_id.neg).mul (differentiableAt_id.neg.const_cpow (Or.inl hx')))
  · fun_prop
  · exact Finset.prod_ne_zero_iff.2 fun j hj' => hj j (Finset.mem_range.1 hj')

end Complex.RamanujanMaster
