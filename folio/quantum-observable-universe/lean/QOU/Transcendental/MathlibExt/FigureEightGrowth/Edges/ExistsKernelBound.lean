import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.KernelRe

/-!
# Three edges are negligible: `exists_kernel_bound`

A step of `Edges`.

Archimedean step: T3 exists_kernel_bound
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- the kernel on a horizontal edge -/
theorem exists_kernel_bound (hu : 0 < u) : ∃ K : ℝ, 0 < K ∧ ∀ N : ℕ, 0 < N → ∀ s : ℝ,
    ‖(1 + exp (2 * Real.pi * I * s / (xiOf u / N)))⁻¹‖ ≤ K ∧
    ‖(1 + exp (2 * Real.pi * I * s / (xiOf u / N)))⁻¹‖ ≤
      K * Real.exp (N / ‖xiOf u‖ ^ 2 * (-(4 * Real.pi ^ 2 * s))) := by
  have hp := xiOf_norm_pos hu
  have hpi := Real.pi_pos
  obtain ⟨c, hc, h⟩ := exists_kernel_lower (l := 2 * Real.pi * I / xiOf u) (by
    rw [kernel_re]; positivity)
  refine ⟨c⁻¹, by positivity, fun N hN s => ?_⟩
  have := h (N * s)
  rw [kernel_re] at this
  push_cast at this
  rw [kernel_arg u N, norm_inv]
  refine ⟨inv_anti₀ hc this.1, ?_⟩
  have h1 := inv_anti₀ (by positivity) this.2
  rw [mul_inv, ← Real.exp_neg] at h1
  refine h1.trans (le_of_eq ?_)
  congr 2; ring

end MathlibExt.FigureEightGrowth
