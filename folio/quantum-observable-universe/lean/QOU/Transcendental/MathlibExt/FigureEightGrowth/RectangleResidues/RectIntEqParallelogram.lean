import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntConstMul

/-!
# The residue theorem on a rectangle: `rectInt_eq_parallelogram`

A step of `RectangleResidues`.

Archimedean step: T3 rectInt_eq_parallelogram
-/

set_option autoImplicit false

open Complex Filter Topology Set MeasureTheory

namespace MathlibExt.FigureEightGrowth

theorem rectInt_eq_parallelogram (f : ℂ → ℂ) {a b c d : ℝ} (hab : a < b) (hcd : c < d) :
    rectInt f a b c d = parallelogramIntegral f ((b - a : ℝ) : ℂ) (((d - c : ℝ) : ℂ) * I)
        (a + c * I) := by
  have h1 : (b - a : ℝ) ≠ 0 := (sub_pos.2 hab).ne'
  have h2 : (d - c : ℝ) ≠ 0 := (sub_pos.2 hcd).ne'
  have A : ∀ e : ℝ, ∫ x : ℝ in a..b, f (x + e * I) =
      ∫ t in (0:ℝ)..1, ((b - a : ℝ) : ℂ) * f (a + e * I + t * ((b - a : ℝ) : ℂ)) := fun e => by
    have := intervalIntegral.smul_integral_comp_mul_add (a := 0) (b := 1)
      (fun x : ℝ => f (x + e * I)) (b - a) a
    simp only [mul_zero, zero_add, mul_one, sub_add_cancel] at this
    rw [← this, intervalIntegral.integral_const_mul, Complex.real_smul]
    congr 1
    refine intervalIntegral.integral_congr fun t _ => ?_
    (try dsimp only); congr 1; push_cast; ring
  have B : ∀ e : ℝ, I * ∫ y : ℝ in c..d, f (e + y * I) =
      ∫ t in (0:ℝ)..1, (((d - c : ℝ) : ℂ) * I) * f (e + c * I + t * (((d - c : ℝ) : ℂ) * I)) :=
          fun e => by
    have := intervalIntegral.smul_integral_comp_mul_add (a := 0) (b := 1)
      (fun y : ℝ => f (e + y * I)) (d - c) c
    simp only [mul_zero, zero_add, mul_one, sub_add_cancel] at this
    rw [← this, intervalIntegral.integral_const_mul, Complex.real_smul, ← mul_assoc, mul_comm I]
    congr 1
    refine intervalIntegral.integral_congr fun t _ => ?_
    (try dsimp only); congr 1; push_cast; ring
  unfold rectInt parallelogramIntegral
  rw [A c, A d, B b, B a]
  have e1 : (a : ℂ) + c * I + ((b - a : ℝ) : ℂ) = b + c * I := by push_cast; ring
  have e2 : (a : ℂ) + c * I + ((d - c : ℝ) : ℂ) * I = a + d * I := by push_cast; ring
  rw [e1, e2]; ring

end MathlibExt.FigureEightGrowth
