import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform.HasSumThetaDual

/-!
# Resurgence of partial theta series: even periodic functions and the theta transformation

A step of `Theorem12`.

Archimedean step: T2 EvenPeriodic.hasSum_theta
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **Transformation of the theta series of an even periodic function.** -/
theorem EvenPeriodic.hasSum_theta (h : EvenPeriodic N g) {t : ℂ} (ht : 0 < t.im) {S : ℂ}
    (hS : HasSum (fun l : ℕ => four N g l * exp (π * I * l ^ 2 * (-1 / (2 * N ^ 2 * t)))) S) :
    HasSum (fun n : ℕ => g n * exp (2 * π * I * n ^ 2 * t))
      (1 / (-I * (2 * N ^ 2 * t)) ^ (1 / 2 : ℂ) * S) := by
  have hN : (0 : ℝ) < N := by exact_mod_cast h.pos
  have hτ : 0 < (-1 / (2 * N ^ 2 * t) : ℂ).im := by
    rw [show (-1 / (2 * N ^ 2 * t) : ℂ) = -((((2 * N ^ 2 : ℝ)⁻¹ : ℝ) : ℂ) * t⁻¹) by
      push_cast; rw [neg_div, one_div, mul_inv], neg_im, im_ofReal_mul, inv_im]
    have : 0 < normSq t := normSq_pos.2 fun h => by simp [h] at ht
    have : 0 < (2 * (N : ℝ) ^ 2)⁻¹ * (t.im / normSq t) := by positivity
    rw [neg_div]; linarith
  have h1 := h.hasSum_classes (F := fun n => exp (2 * π * I * n ^ 2 * t))
    (S := fun m => 1 / (-I * (2 * N ^ 2 * t)) ^ (1 / 2 : ℂ) *
        jacobiTheta₂ ((m : ℤ) / N) (-1 / (2 * N ^ 2 * t)))
    fun m => (hasSum_class h.pos m ht).congr_fun fun j => by push_cast; rfl
  have h2 := hasSum_nat_of_int (F := fun n : ℤ => g n * exp (2 * π * I * n ^ 2 * t))
    (fun n => by beta_reduce; rw [h.even]; push_cast; rw [neg_sq]) (by simp [h.zero]) h1
  have h3 := hasSum_nat_of_int (F := fun l : ℤ => four N g l *
      exp (π * I * l ^ 2 * (-1 / (2 * N ^ 2 * t))))
    (fun n => by
      have : four N g (-n) = four N g n := by
        refine Finset.sum_congr rfl fun m _ => ?_
        rw [← cos_neg]; congr 2; push_cast; ring
      beta_reduce; rw [this]; push_cast; rw [neg_sq]) (by simp [h.four_zero])
          (hasSum_theta_dual N g hτ)
  have h4 : S = (∑ m ∈ Finset.range N, g m * jacobiTheta₂ ((m : ℤ) / N) (-1 / (2 * N ^ 2 * t))) / 2
      :=
    hS.unique (h3.congr_fun fun l => by push_cast; rfl)
  convert h2 using 1
  rw [h4, ← mul_div_assoc, Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun m _ => by ring

end MathlibExt.PartialTheta
