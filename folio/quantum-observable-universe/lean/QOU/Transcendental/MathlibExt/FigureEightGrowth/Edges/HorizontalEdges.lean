import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.ExpCombine

/-!
# Three edges are negligible: `horizontal_edges`

A step of `Edges`.

Archimedean step: T3 horizontal_edges
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- **Horizontal edges.** -/
theorem horizontal_edges (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) {ε : ℝ} (hε : 0 < ε) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ N : ℕ in atTop, ∀ v ∈ Icc 0 (2 * u),
      ‖sumKernel u N v‖ ≤ K * Real.exp (N / ‖xiOf u‖ ^ 2 * (4 * Real.pi ^ 2 * u + ε)) ∧
      ‖sumKernel u N (v + 2 * Real.pi * I)‖ ≤ K * Real.exp (N / ‖xiOf u‖ ^ 2 *
          (4 * Real.pi ^ 2 * u + ε)) := by
  obtain ⟨K₁, hK₁, h1⟩ := exists_kernel_bound hu
  obtain ⟨K₂, hK₂, h2⟩ := exists_interp_bound hu
  have hpi := Real.pi_pos
  refine ⟨(K₂ + 1) * K₁, by positivity, ?_⟩
  filter_upwards [interp_half_le hu hε, eventually_gt_atTop 0] with N h3 hN v hv
  have hn : 0 ≤ N / ‖xiOf u‖ ^ 2 := by positivity
  have hpu : 0 < 4 * Real.pi ^ 2 * u := by positivity
  have hmon : ∀ x, 0 ≤ x → K₂ * K₁ * x ≤ (K₂ + 1) * K₁ * x := fun x hx => by
    refine mul_le_mul_of_nonneg_right ?_ hx; nlinarith
  have hmon' : ∀ x, 0 ≤ x → 1 * K₁ * x ≤ (K₂ + 1) * K₁ * x := fun x hx => by
    refine mul_le_mul_of_nonneg_right ?_ hx; nlinarith [mul_pos hK₂ hK₁]
  unfold sumKernel
  rw [norm_mul, norm_mul, kernel_shift hu hN]
  rcases le_total v u with hvu | hvu
  · have r := realExpo_nonpos hu hu1 hv.1 hvu
    have r' : u * realExpo u v ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hu.le r
    constructor
    · have a := h2 N hN v (by simpa using hv.1) (by simpa using hvu)
      rw [expoF_real] at a
      have b : ‖(1 + exp (2 * Real.pi * I * v / (xiOf u / N)))⁻¹‖ ≤ K₁ * Real.exp
          (N / ‖xiOf u‖ ^ 2 * 0) := by
        rw [mul_zero, Real.exp_zero, mul_one]; exact (h1 N hN v).1
      exact ((mul_le_mul a b (norm_nonneg _) (by positivity)).trans
        (exp_combine _ _ _ _ _ _ (by linarith) hn hK₂.le hK₁.le)).trans (hmon _ (Real.exp_pos _).le)
    · have a := h2 N hN (v + 2 * Real.pi * I) (by simpa using hv.1) (by simpa using hvu)
      rw [expoF_top] at a
      have b : ‖(1 + exp (2 * Real.pi * I * ((v - u : ℝ) : ℂ) / (xiOf u / N)))⁻¹‖ ≤
          K₁ * Real.exp (N / ‖xiOf u‖ ^ 2 * 0) := by
        rw [mul_zero, Real.exp_zero, mul_one]; exact (h1 N hN _).1
      exact ((mul_le_mul a b (norm_nonneg _) (by positivity)).trans
        (exp_combine _ _ _ _ _ _ (by linarith) hn hK₂.le hK₁.le)).trans (hmon _ (Real.exp_pos _).le)
  · have hA0 : 0 ≤ v - u := by linarith
    have hA1 : v - u ≤ u := by linarith [hv.2]
    have k := horizontal_exponent hu hu1 hA0 hA1
    rw [add_sub_cancel] at k
    have e1 : (-(v : ℂ) - u) = ((-v - u : ℝ) : ℂ) := by push_cast; ring
    have e2 : ((u : ℂ) - v) = ((u - v : ℝ) : ℂ) := by push_cast; ring
    have hQ := theta_hyp_horizontal (u := u) hA0 hA1
    constructor
    · have a := h3 v ((v - u : ℝ) : ℂ) _ (by simpa using hvu) (by push_cast; rfl) hQ
      have e : ((u * v + cLiTwo (exp (-(v : ℂ) - u)) + cLiTwo (exp (u - v)) + Real.pi ^ 2 / 6) *
          conj (xiOf u)).re =
          u * (u * v + reLi (-v - u) + reLi (u - v) + Real.pi ^ 2 / 6) := by
        rw [e1, e2, cLiTwo_exp_ofReal, cLiTwo_exp_ofReal]
        rw [show (u * v + (reLi (-v - u) : ℂ) + reLi (u - v) + Real.pi ^ 2 / 6 : ℂ) =
          ((u * v + reLi (-v - u) + reLi (u - v) + Real.pi ^ 2 / 6 : ℝ) : ℂ) by push_cast; ring,
          Complex.re_ofReal_mul]
        simp; ring
      rw [e, ← one_mul (Real.exp _)] at a
      refine ((mul_le_mul a (h1 N hN v).2 (norm_nonneg _) (by positivity)).trans
        (exp_combine _ _ _ _ _ _ ?_ hn one_pos.le hK₁.le)).trans (hmon' _ (Real.exp_pos _).le)
      nlinarith [mul_nonneg (sq_nonneg Real.pi) hA0]
    · have a := h3 (v + 2 * Real.pi * I) ((v - u : ℝ) : ℂ) _ (by simpa using hvu) (by
        rw [show (v + 2 * Real.pi * I - u : ℂ) = ((v - u : ℝ) : ℂ) + 2 * Real.pi *
            I by push_cast; ring,
          Complex.exp_periodic]) hQ
      have a1 : exp (-(v + 2 * Real.pi * I) - u) = exp ((-v - u : ℝ) : ℂ) := by
        rw [show (-(v + 2 * Real.pi * I) - u : ℂ) = ((-v - u : ℝ) : ℂ) - 2 * Real.pi *
            I by push_cast; ring,
          Complex.exp_periodic.sub_eq]
      have a2 : exp (u - (v + 2 * Real.pi * I)) = exp ((u - v : ℝ) : ℂ) := by
        rw [show (u - (v + 2 * Real.pi * I) : ℂ) = ((u - v : ℝ) : ℂ) - 2 * Real.pi *
            I by push_cast; ring,
          Complex.exp_periodic.sub_eq]
      have e : ((u * (v + 2 * Real.pi * I) + cLiTwo (exp (-(v + 2 * Real.pi * I) - u)) +
          cLiTwo (exp (u - (v + 2 * Real.pi * I))) + Real.pi ^ 2 / 6) * conj (xiOf u)).re =
          u * (u * v + reLi (-v - u) + reLi (u - v) + Real.pi ^ 2 / 6) + 4 * Real.pi ^ 2 * u := by
        rw [a1, a2, cLiTwo_exp_ofReal, cLiTwo_exp_ofReal]
        rw [show (u * (v + 2 * Real.pi * I) + (reLi (-v - u) : ℂ) + reLi (u - v) +
            Real.pi ^ 2 / 6 : ℂ) =
          ((u * v + reLi (-v - u) + reLi (u - v) + Real.pi ^ 2 / 6 : ℝ) : ℂ) +
              ((2 * Real.pi * u : ℝ) : ℂ) * I by
            push_cast; ring, add_mul, Complex.add_re, Complex.re_ofReal_mul, mul_assoc,
                Complex.re_ofReal_mul]
        simp; ring
      rw [e, ← one_mul (Real.exp _)] at a
      refine ((mul_le_mul a (h1 N hN _).2 (norm_nonneg _) (by positivity)).trans
        (exp_combine _ _ _ _ _ _ ?_ hn one_pos.le hK₁.le)).trans (hmon' _ (Real.exp_pos _).le)
      linarith

end MathlibExt.FigureEightGrowth
