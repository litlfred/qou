import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.MeanValue

/-!
# From a corner to the steepest direction

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 corner_change
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **Change of the path at a corner.** The path consists of the segments from `r + s₀(1 − i)` to `r` and from `r` to `r + s₀(−1 − i)`. Up to
two short segments, on which `‖f‖ ≤ B`, it can be replaced by the horizontal segment through `r`. -/
theorem corner_change {f : ℂ → ℂ} {r : ℂ} {R s₀ B : ℝ} (s0 : 0 < s₀) (sR : 2 * s₀ < R) (df : DifferentiableOn ℂ f (Metric.ball r R))
    (e₁ : ∀ u ∈ Icc 0 s₀, ‖f (r + s₀ * (1 - I) + u * (1 + I))‖ ≤ B) (e₂ : ∀ u ∈ Icc 0 s₀, ‖f (r + s₀ * (-1 - I) + u * (-1 + I))‖ ≤ B) :
    ‖(1 - I) * (∫ s in (0 : ℝ)..s₀, f (r + s * (1 - I))) - (-1 - I) * (∫ s in (0 : ℝ)..s₀, f (r + s * (-1 - I))) -
      ∫ x in (-(2 * s₀))..(2 * s₀), f (r + x)‖ ≤ 4 * s₀ * B := by
  obtain ⟨g, hg⟩ := df.isExactOn_ball
  have l : ∀ (p V : ℂ) (s : ℝ), HasDerivAt (fun s : ℝ => p + s * V) V s := fun p V s => by
    simpa using ((hasDerivAt_id (s : ℂ)).mul_const V).const_add p |>.comp_ofReal
  have nI : ∀ x y : ℝ, |x| ≤ s₀ → |y| ≤ s₀ → ‖((x : ℂ) + y * I)‖ < R := fun x y hx hy => by
    refine (norm_add_le _ _).trans_lt ?_
    rw [norm_mul, norm_I, mul_one, norm_real, norm_real, Real.norm_eq_abs, Real.norm_eq_abs]; linarith
  -- the integral along a segment
  have seg : ∀ (V : ℂ) (a b : ℝ), (∀ s ∈ uIcc a b, r + s * V ∈ Metric.ball r R) →
      V * (∫ s in a..b, f (r + s * V)) = g (r + b * V) - g (r + a * V) := fun V a b h => by
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun s : ℝ => g (r + s * V)) (fun s hs => ?_) ?_
    · have := HasDerivAt.comp s (h₂ := g) (h := fun s : ℝ => r + s * V) (hg _ (h s hs)) (l r V s)
      exact this.congr_deriv (by ring)
    · refine ContinuousOn.intervalIntegrable (continuousOn_const.mul (df.continuousOn.comp (by fun_prop) fun s hs => h s hs))
  -- the two short segments
  have edge : ∀ (p V : ℂ), ‖V‖ ≤ 2 → (∀ u ∈ Icc 0 s₀, p + u * V ∈ Metric.ball r R) → (∀ u ∈ Icc 0 s₀, ‖f (p + u * V)‖ ≤ B) →
      ‖g (p + s₀ * V) - g p‖ ≤ 2 * s₀ * B := fun p V hV hb hB => by
    have B0 : 0 ≤ B := (norm_nonneg _).trans (hB 0 ⟨le_rfl, s0.le⟩)
    have := (convex_Icc (0 : ℝ) s₀).norm_image_sub_le_of_norm_hasDerivWithin_le (f := fun u : ℝ => g (p + u * V))
      (f' := fun u => f (p + u * V) * V) (C := B * 2)
      (fun u hu => ((HasDerivAt.comp u (h₂ := g) (h := fun s : ℝ => p + s * V) (hg _ (hb u hu)) (l p V u))).hasDerivWithinAt)
      (fun u hu => by rw [norm_mul]; exact mul_le_mul (hB u hu) hV (norm_nonneg _) B0) (left_mem_Icc.2 s0.le) (right_mem_Icc.2 s0.le)
    rw [sub_zero, Real.norm_of_nonneg s0.le] at this
    simp only [ofReal_zero, zero_mul, add_zero] at this
    linarith
  have ball : ∀ x y : ℝ, |x| ≤ s₀ → |y| ≤ s₀ → r + ((x : ℂ) + y * I) ∈ Metric.ball r R := fun x y hx hy => by
    rw [mem_ball_iff_norm, add_sub_cancel_left]; exact nI x y hx hy
  have n2 : ∀ V : ℂ, V.re ^ 2 + V.im ^ 2 ≤ 4 → ‖V‖ ≤ 2 := fun V h => by
    refine abs_le_of_sq_le_sq' ?_ two_pos.le |>.2
    rw [← normSq_eq_norm_sq, normSq_apply]; linarith
  have A1 := seg (1 - I) 0 s₀ fun s hs => by
    rw [uIcc_of_le s0.le] at hs
    have := ball s (-s) (by rw [abs_of_nonneg hs.1]; exact hs.2) (by rw [abs_neg, abs_of_nonneg hs.1]; exact hs.2)
    convert this using 1; push_cast; ring
  have A2 := seg (-1 - I) 0 s₀ fun s hs => by
    rw [uIcc_of_le s0.le] at hs
    have := ball (-s) (-s) (by rw [abs_neg, abs_of_nonneg hs.1]; exact hs.2) (by rw [abs_neg, abs_of_nonneg hs.1]; exact hs.2)
    convert this using 1; push_cast; ring
  have A3 := seg 1 (-(2 * s₀)) (2 * s₀) fun s hs => by
    rw [uIcc_of_le (by linarith)] at hs
    rw [mem_ball_iff_norm, add_sub_cancel_left, mul_one, norm_real, Real.norm_eq_abs]
    exact (abs_le.2 hs).trans_lt sR
  simp only [mul_one, one_mul] at A3
  have E1 := edge (r + s₀ * (1 - I)) (1 + I) (n2 _ (by simp; norm_num)) (fun u hu => by
    have b1 : |(s₀ + u) - s₀| ≤ s₀ := by rw [add_sub_cancel_left, abs_of_nonneg hu.1]; exact hu.2
    have b2 : |u - s₀| ≤ s₀ := by rw [abs_le]; constructor <;> linarith [hu.1, hu.2]
    rw [mem_ball_iff_norm, show r + s₀ * (1 - I) + u * (1 + I) - r = ((s₀ + u : ℝ) : ℂ) + ((u - s₀ : ℝ) : ℂ) * I by push_cast; ring]
    refine lt_of_le_of_lt (?_ : _ ≤ 2 * s₀) sR
    refine abs_le_of_sq_le_sq' ?_ (by linarith) |>.2
    rw [← normSq_eq_norm_sq, normSq_apply]; simp
    nlinarith [hu.1, hu.2]) e₁
  have E2 := edge (r + s₀ * (-1 - I)) (-1 + I) (n2 _ (by simp; norm_num)) (fun u hu => by
    rw [mem_ball_iff_norm, show r + s₀ * (-1 - I) + u * (-1 + I) - r = ((-(s₀ + u) : ℝ) : ℂ) + ((u - s₀ : ℝ) : ℂ) * I by push_cast; ring]
    refine lt_of_le_of_lt (?_ : _ ≤ 2 * s₀) sR
    refine abs_le_of_sq_le_sq' ?_ (by linarith) |>.2
    rw [← normSq_eq_norm_sq, normSq_apply]; simp
    nlinarith [hu.1, hu.2]) e₂
  rw [show r + s₀ * (1 - I) + s₀ * (1 + I) = r + ((2 * s₀ : ℝ) : ℂ) by push_cast; ring] at E1
  rw [show r + s₀ * (-1 - I) + s₀ * (-1 + I) = r + ((-(2 * s₀) : ℝ) : ℂ) by push_cast; ring] at E2
  rw [A1, A2, A3]
  simp only [ofReal_zero, zero_mul, add_zero]
  rw [show g (r + s₀ * (1 - I)) - g r - (g (r + s₀ * (-1 - I)) - g r) - (g (r + ((2 * s₀ : ℝ) : ℂ)) - g (r + ((-(2 * s₀) : ℝ) : ℂ))) =
    -(g (r + ((2 * s₀ : ℝ) : ℂ)) - g (r + s₀ * (1 - I))) + (g (r + ((-(2 * s₀) : ℝ) : ℂ)) - g (r + s₀ * (-1 - I))) by ring]
  refine (norm_add_le _ _).trans ?_
  rw [norm_neg]; linarith

end Complex.StateAxis
