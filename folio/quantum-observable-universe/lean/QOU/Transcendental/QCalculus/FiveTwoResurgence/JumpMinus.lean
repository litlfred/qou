import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpFamilies
import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpPhase

/-!
# The jump for the knot

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 jump_minus
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq) in
/-- The jump for the knot `5₂`, in terms of the three functions. -/
theorem jump_minus {G G' : ℂ → ℂ → ℂ} {z b x u' v' w' : ℂ} {c t : ℝ} (t0 : 0 < t) (hx : x = (Real.exp (-(2 * Real.pi / t)) : ℂ))
    (x0 : x ≠ 0) (hb : b = csq (t * I)) (cb : csq (-(t * I)) = (starRingEnd ℂ) b)
    (j0' : st G 0 ((starRingEnd ℂ) b) = (starRingEnd ℂ) (st G' 0 b))
    (j1' : st G 1 ((starRingEnd ℂ) b) = (starRingEnd ℂ) (st G' (-1) b))
    (e' : (starRingEnd ℂ) (st G' 0 b) - -(st G' 0 b + st G' (-1) b) =
      u' * (starRingEnd ℂ) (st G' 0 b) + v' * st G' 1 b + w' * st G' 0 b) :
    lf G 0 ((starRingEnd ℂ) (expo z)) (t * I) - (starRingEnd ℂ) (secD G (expo z) (-(t * I))) =
      ∑ j, (![u' / x, v' / x, w' / x] : Fin 3 → ℂ) j *
        (exp (I * cenM z c j * (t : ℂ)⁻¹) * fnM G G' z c j (t * (((sgn j : ℤ) : ℂ) * I))) := by
  obtain ⟨a1, -, -, a2, a3, a0⟩ := jump_phase t0 (expo z) (thirdExpo c) hx
  simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons, cenM, fnM, sgn, Units.val_one, Units.val_neg, Int.cast_one, Int.cast_neg, one_mul, neg_mul, mul_neg]
  simp only [lf, secD, neg_neg, ← hb, cb, j0', j1']
  rw [map_mul, map_neg, map_add, conj_conj, conj_conj, a0, a1]
  generalize exp ((starRingEnd ℂ) (expo z) / (t * I)) = E at *
  have q1 : u' / x * x = u' := div_mul_cancel₀ _ x0
  have q2 : v' / x * x = v' := div_mul_cancel₀ _ x0
  have q3 : w' / x * x = w' := div_mul_cancel₀ _ x0
  linear_combination E * e' - v' / x * st G' 1 b * a2 - w' / x * st G' 0 b * a3 - (starRingEnd ℂ) (st G' 0 b) * E * q1 -
    st G' 1 b * E * q2 - st G' 0 b * E * q3

end QOU.QCalculus.FiveTwoResurgence
