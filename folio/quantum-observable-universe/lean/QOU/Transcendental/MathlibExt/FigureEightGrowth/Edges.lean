import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.RightExponent

/-!
# Three edges are negligible

On the bottom, top and right edges the integrand is exponentially smaller than the maximum on the
left edge.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 right_edge
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- **Right edge.** -/
theorem right_edge (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ s ∈ Icc 0 (2 * Real.pi),
      ‖sumKernel u N ((2 * u : ℝ) + s * I)‖ ≤ 2 * Real.exp (N / ‖xiOf u‖ ^ 2 *
        (2 * Real.pi * growthG u (2 * Real.pi - saddleAngle u) - Real.pi ^ 2 * u / 2 + ε)) := by
  have hp := xiOf_norm_pos hu
  have hpi := Real.pi_pos
  have hbig : ∀ᶠ N : ℕ in atTop, 2 ≤ Real.exp (N / ‖xiOf u‖ ^ 2 * (4 * Real.pi ^ 2 * u)) := by
    have hb : 0 < 4 * Real.pi ^ 2 * u / ‖xiOf u‖ ^ 2 := by positivity
    have := Real.tendsto_exp_atTop.comp ((tendsto_natCast_atTop_atTop (R := ℝ)).const_mul_atTop hb)
    filter_upwards [this.eventually_ge_atTop 2] with N hN
    refine hN.trans (le_of_eq ?_)
    simp only [Function.comp]; congr 1; ring
  filter_upwards [interp_half_le hu hε, hbig, eventually_gt_atTop 0] with N h3 h4 hN s hs
  have hn : 0 ≤ N / ‖xiOf u‖ ^ 2 := by positivity
  -- the kernel
  have hk : ‖(1 + exp (2 * Real.pi * I * ((2 * u : ℝ) + s * I) / (xiOf u / N)))⁻¹‖ ≤
      2 * Real.exp (N / ‖xiOf u‖ ^ 2 * (-(8 * Real.pi ^ 2 * u - 2 * Real.pi * u * s))) := by
    set z := 2 * Real.pi * I * ((2 * u : ℝ) + s * I) / (xiOf u / N) with hz
    have hzr : z.re = N / ‖xiOf u‖ ^ 2 * (8 * Real.pi ^ 2 * u - 2 * Real.pi * u * s) := by
      rw [hz, re_div_natCast_div]; congr 1; simp [xiOf]; ring
    have h5 : 2 ≤ Real.exp z.re := by
      refine h4.trans (Real.exp_le_exp.2 ?_)
      rw [hzr]; refine mul_le_mul_of_nonneg_left ?_ hn
      nlinarith [mul_le_mul_of_nonneg_left hs.2 (mul_pos hpi hu).le]
    have h6 : Real.exp z.re - 1 ≤ ‖1 + exp z‖ := by
      have := norm_sub_norm_le (exp z) (-1 : ℂ)
      rw [norm_neg, norm_exp, norm_one, sub_neg_eq_add, add_comm (exp z)] at this; exact this
    rw [norm_inv, mul_neg, ← hzr, Real.exp_neg, ← div_eq_mul_inv,
        inv_le_comm₀ (by linarith) (by positivity),
      inv_div]
    linarith
  have a := h3 ((2 * u : ℝ) + s * I) (u + s * I) _ (by simp; linarith)
    (by congr 1; push_cast; ring) (theta_hyp_right hu hs.1 hs.2)
  unfold sumKernel
  rw [norm_mul]
  rw [← one_mul (Real.exp _)] at a
  exact ((mul_le_mul a hk (norm_nonneg _) (by positivity)).trans
    (exp_combine _ _ _ _ _ _ (right_exponent hu hu1 hs ε) hn one_pos.le two_pos.le)).trans
        (by rw [one_mul])

end MathlibExt.FigureEightGrowth
