import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.KernelShift

/-!
# Three edges are negligible: `exists_interp_bound`

A step of `Edges`.

Archimedean step: T3 exists_interp_bound
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- bound of the interpolation in `0 ≤ Re w ≤ u` -/
theorem exists_interp_bound (hu : 0 < u) : ∃ K : ℝ, 0 < K ∧ ∀ N : ℕ, 0 < N → ∀ w : ℂ,
    0 ≤ w.re → w.re ≤ u → ‖interp u (xiOf u / N) (w - xiOf u / N / 2)‖ ≤
      K * Real.exp (N / ‖xiOf u‖ ^ 2 * (expoF u w * conj (xiOf u)).re) := by
  obtain ⟨C, hC, h⟩ := interp_half_eq hu
  have h0 : 0 < ‖exp (-(u / 2)) / (1 - exp (-u) : ℂ)‖ :=
    norm_pos_iff.2 (div_ne_zero (exp_ne_zero _) (one_sub_exp_ne hu))
  refine ⟨Real.exp C * ‖exp (-(u / 2)) / (1 - exp (-u) : ℂ)‖, by positivity, fun N hN w a b => ?_⟩
  obtain ⟨r, hr, -, e⟩ := h N hN w a b
  rw [e, norm_mul, norm_exp, Complex.add_re, re_div_natCast_div, Real.exp_add]
  have : Real.exp r.re ≤ Real.exp C := Real.exp_le_exp.2 ((re_le_norm r).trans hr)
  have h1 := Real.exp_pos (N / ‖xiOf u‖ ^ 2 * (expoF u w * conj (xiOf u)).re)
  calc _ ≤ Real.exp (N / ‖xiOf u‖ ^ 2 * (expoF u w * conj (xiOf u)).re) * Real.exp C *
        ‖exp (-(u / 2)) / (1 - exp (-u) : ℂ)‖ := by gcongr
    _ = _ := by ring

end MathlibExt.FigureEightGrowth
