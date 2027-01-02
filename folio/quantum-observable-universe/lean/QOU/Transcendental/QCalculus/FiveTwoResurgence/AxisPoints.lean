import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StConj
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisNome
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec

/-!
# Points on the imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 axis_points
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq csq_spec) in
/-- The values on the imaginary axis in terms of `b = √(it)`: the square root of `−it` is the complex conjugate. -/
theorem axis_points {t : ℝ} (ht : 0 < t) (t1 : t < 1) : ∃ b : ℂ, b = csq (t * I) ∧ 0 < b.re ∧ b ^ 2 = t * I ∧ 0 < b.im ∧ ‖b‖ < 1 ∧
    csq (-(t * I)) = (starRingEnd ℂ) b ∧
    ∀ w : ℂ, ‖exp (w / (t * I))‖ = Real.exp (w.im / t) ∧ ‖exp (w / (-(t * I)))‖ = Real.exp (-w.im / t) := by
  have tc : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have t0 : (t * I : ℂ) ≠ 0 := mul_ne_zero tc I_ne_zero
  obtain ⟨-, sq', p, -, -, -, -, cj, -⟩ := csq_spec t0 (by simp)
  obtain ⟨-, im, n1, -⟩ := axis_nome ht t1 p sq'
  refine ⟨_, rfl, p, sq', im, n1, ?_, fun w => ?_⟩
  · rw [← cj, map_mul, conj_ofReal, conj_I, mul_neg]
  · have e : w / (t * I) = (-(I * w)) / (t : ℂ) := by field_simp; linear_combination w * I_sq
    rw [div_neg, e, norm_exp, norm_exp, neg_re, div_ofReal_re]
    constructor
    · simp
    · congr 1; simp; ring

end QOU.QCalculus.FiveTwoResurgence
