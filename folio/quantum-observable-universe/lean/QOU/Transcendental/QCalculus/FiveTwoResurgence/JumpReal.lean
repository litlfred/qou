import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.QCalculus.FiveTwoResurgence.RealAxis
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StConj
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec

/-!
# The jump on the positive real axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 jump_real
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq csq_spec) in
/-- **The jump on `ℝ₊`** is `4 e^{2 Re e₀/t}` times the function of the knot `5₂` itself at `−t`. -/
theorem jump_real {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') :
    ∃ C : ℝ, ∀ t : ℝ, 0 < t → t ≤ 1 / 10 →
      secU G (expo z) t - secD G (expo z) t =
        4 * exp (-(((-(2 * (expo z).re) : ℝ) : ℂ) / t)) * lf G 0 ((starRingEnd ℂ) (expo z)) (-(t : ℂ)) ∧
      ‖lf G' 0 (expo z) (-(t : ℂ))‖ ≤ C ∧ ‖lf G 0 ((starRingEnd ℂ) (expo z)) (-(t : ℂ))‖ ≤ C := by
  obtain ⟨C, hC⟩ := real_axis h hG hG'
  refine ⟨C, fun t t0 t1 => ?_⟩
  obtain ⟨-, -, -, h4, h5⟩ := hC t t0 t1
  have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
  obtain ⟨-, -, -, -, -, -, -, -, u⟩ := csq_spec tc (by simpa using t0.le)
  have e := u (√t : ℝ) (by simpa using Real.sqrt_pos.2 t0) (by exact_mod_cast Real.sq_sqrt t0.le)
  have n : ∀ w : ℂ, ‖exp (w / (-(t : ℂ)))‖ = Real.exp (-w.re / t) := fun w => by
    rw [div_neg, norm_exp, neg_re, div_ofReal_re, neg_div]
  refine ⟨?_, ?_, ?_⟩
  · rw [secU, secD, lf, neg_neg]
    have k : exp (-(((-(2 * (expo z).re) : ℝ) : ℂ) / t)) * exp ((starRingEnd ℂ) (expo z) / (-(t : ℂ))) = exp (expo z / t) := by
      rw [← exp_add]; congr 1
      have := add_conj (expo z)
      push_cast at this ⊢
      rw [div_neg, ← neg_div, neg_neg, ← neg_div, ← add_div]
      congr 1; linear_combination -this
    rw [← k]; ring
  · rw [lf, neg_neg, norm_mul, n, e]; exact h5
  · have := h4 0
    rw [neg_zero] at this
    rw [lf, neg_neg, norm_mul, n, e, this, conj_re]; exact h5

end QOU.QCalculus.FiveTwoResurgence
