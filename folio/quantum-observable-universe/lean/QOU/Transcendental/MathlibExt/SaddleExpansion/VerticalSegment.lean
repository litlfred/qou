import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The end pieces of a path through a Gaussian saddle are exponentially small

Bean qou-vlow. On the vertical segment from `Re B` to `B` one has `Re w² ≥ Re B²`.

Archimedean step: T3 norm_vertical_le
-/

set_option autoImplicit false

namespace GaussianSaddle

open Filter Topology Set Complex

/-- Along the vertical segment from `Re B` to `B`, a primitive of `exp (-N w²) g w` moves by an
exponentially small amount. -/
theorem norm_vertical_le {N : ℝ} (hN : 0 ≤ N) {R G : ℝ} {g F : ℂ → ℂ} {B : ℂ}
    (hB : B ∈ Metric.ball (0 : ℂ) R) (hG : ∀ s ∈ Icc (0 : ℝ) 1, ‖g (B.re + s * B.im * I)‖ ≤ G)
    (hF : ∀ w ∈ Metric.ball (0 : ℂ) R, HasDerivAt F (cexp (-N * w ^ 2) * g w) w) :
    ‖F B - F B.re‖ ≤ Real.exp (-N * (B ^ 2).re) * G * |B.im| := by
  set l : ℝ → ℂ := fun s => B.re + s * B.im * I with hl
  have hnorm : ∀ s ∈ Icc (0 : ℝ) 1, ‖l s‖ ≤ ‖B‖ := by
    intro s hs
    rw [Complex.norm_def, Complex.norm_def]
    refine Real.sqrt_le_sqrt ?_
    simp only [normSq_apply, hl]
    simp
    have : s * s ≤ 1 := by nlinarith [hs.1, hs.2]
    nlinarith [mul_self_nonneg B.im]
  have hmem : ∀ s ∈ Icc (0 : ℝ) 1, l s ∈ Metric.ball (0 : ℂ) R := fun s hs => by
    rw [mem_ball_zero_iff] at hB ⊢; exact (hnorm s hs).trans_lt hB
  have hl' : ∀ s : ℝ, HasDerivAt l (B.im * I) s := by
    intro s
    have := (((hasDerivAt_id (s : ℂ)).comp_ofReal.mul_const (B.im : ℂ)).mul_const I).const_add
      (B.re : ℂ)
    simpa [hl] using this
  have key := norm_image_sub_le_of_norm_deriv_le_segment_01' (f := fun s => F (l s))
    (f' := fun s => cexp (-N * l s ^ 2) * g (l s) * (B.im * I))
    (C := Real.exp (-N * (B ^ 2).re) * G * |B.im|)
    (fun s hs => ((hF _ (hmem s hs)).comp s (hl' s)).hasDerivWithinAt) fun s hs => ?_
  · simpa [hl] using key
  · have hs' : s ∈ Icc (0 : ℝ) 1 := ⟨hs.1, hs.2.le⟩
    have hre : (B ^ 2).re ≤ (l s ^ 2).re := by
      simp only [hl, pow_two, mul_re]
      simp
      have : s * s ≤ 1 := by nlinarith [hs.1, hs.2]
      nlinarith [mul_self_nonneg B.im]
    rw [norm_mul, norm_mul, Complex.norm_exp, norm_mul, norm_I, mul_one, Complex.norm_real,
      Real.norm_eq_abs]
    have : (-(N : ℂ) * l s ^ 2).re = -N * (l s ^ 2).re := by
      rw [← ofReal_neg, re_ofReal_mul]
    rw [this]
    have hG0 : 0 ≤ G := (norm_nonneg _).trans (hG s hs')
    refine mul_le_mul_of_nonneg_right (mul_le_mul (Real.exp_le_exp.2 ?_) (hG s hs')
      (norm_nonneg _) (Real.exp_nonneg _)) (abs_nonneg _)
    nlinarith

end GaussianSaddle
