import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdFamilies
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdPhase
import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpPhase

/-!
# The jump of the third function for the mirror image

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_minus
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq) in
/-- The jump of the third function for the mirror image, in terms of the three functions. -/
theorem third_minus {G G' : ℂ → ℂ → ℂ} {z b x u v w : ℂ} {c t : ℝ} (t0 : 0 < t) (hx : x = (Real.exp (-(2 * Real.pi / t)) : ℂ)) (x0 : x ≠ 0)
    (hb : b = csq (t * I)) (cb : csq (-(t * I)) = (starRingEnd ℂ) b)
    (j0 : st G' 1 ((starRingEnd ℂ) b) = (starRingEnd ℂ) (st G (-1) b)) (j1 : st G' 0 ((starRingEnd ℂ) b) = (starRingEnd ℂ) (st G 0 b))
    (e : (starRingEnd ℂ) (st G (-1) b) + st G (-1) b = u * st G (-1) b + v * (starRingEnd ℂ) (st G 0 b) + w * st G 0 b) :
    lf G' 1 (-(I * thirdExpo c)) (t * I) - (starRingEnd ℂ) (secT G' (I * thirdExpo c) (-(t * I))) =
      ∑ j, (![u / x, v / x, w / x] : Fin 3 → ℂ) j *
        (exp (I * cenR' z c j * (t : ℂ)⁻¹) * fnR' G G' z c j (t * (((sgnR j : ℤ) : ℂ) * I))) := by
  obtain ⟨a1, -⟩ := jump_phase t0 (expo z) (thirdExpo c) hx
  obtain ⟨-, -, a2, -⟩ := third_phase t0 (expo z) (thirdExpo c) hx
  obtain ⟨-, -, -, a3⟩ := third_phase t0 ((starRingEnd ℂ) (expo z)) (thirdExpo c) hx
  have a0 : (starRingEnd ℂ) (exp (I * thirdExpo c / (-(t * I)))) = exp (-(I * thirdExpo c) / (t * I)) := by
    rw [← exp_conj, map_div₀, map_neg, map_mul, map_mul, conj_ofReal, conj_ofReal, conj_I, mul_neg, neg_neg, neg_mul]
  have a4 : exp (I * thirdExpo c / (-(t * I))) = exp (-(I * thirdExpo c) / (t * I)) := by rw [div_neg, neg_div]
  simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons, cenR', fnR', sgnR, Units.val_one, Units.val_neg, Int.cast_one, Int.cast_neg, one_mul, neg_mul, mul_neg]
  simp only [lf, secT, neg_neg, ← hb, cb, j0, j1]
  rw [neg_mul, map_neg, map_mul, conj_conj, a0, a1, a4]
  generalize exp (-(I * thirdExpo c) / (t * I)) = E at *
  have q1 : u / x * x = u := div_mul_cancel₀ _ x0
  have q2 : v / x * x = v := div_mul_cancel₀ _ x0
  have q3 : w / x * x = w := div_mul_cancel₀ _ x0
  linear_combination E * e - v / x * (starRingEnd ℂ) (st G 0 b) * a2 - w / x * st G 0 b * a3 - st G (-1) b * E * q1 -
    (starRingEnd ℂ) (st G 0 b) * E * q2 - st G 0 b * E * q3

end QOU.QCalculus.FiveTwoResurgence
