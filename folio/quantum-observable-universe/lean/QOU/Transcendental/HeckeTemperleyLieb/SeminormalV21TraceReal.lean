import HeckeTemperleyLieb.SeminormalV21Trace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Archimedean Specialisation of `SeminormalV21Trace`

Supplies the positive real square-root witness `bCoupling q` for
`QOU.QBeta.Seminormal.HoefsmitCouplingSq` and the trigonometric `Real.cos α`
corollary of `trace_sigma1_mul_sigma2`.

Archimedean step: T2 hoefsmitCouplingSq_bCoupling (the real square root witness; the `cos` corollary reads the algebraic trace `−1`).
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.SeminormalV21TraceReal

open QOU.QBeta.Seminormal

/-- Positive real Hoefsmit coupling `√(q⁴ + q² + 1) / (q² + 1)`. -/
noncomputable def bCoupling (q : ℝ) : ℝ :=
  Real.sqrt (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1)

theorem hoefsmitCouplingSq_bCoupling (q : ℝ) :
    HoefsmitCouplingSq q (bCoupling q) := by
  unfold HoefsmitCouplingSq bCoupling
  rw [Ring.inverse_eq_inv', inv_pow, ← div_eq_mul_inv, div_pow, Real.sq_sqrt (by positivity)]

theorem sigma1_mul_sigma2_forces_constant_cos {q : ℝ} (hq : 0 < q) (α : ℝ)
    (hspec : (sigma1 q * sigma2 q (bCoupling q)).trace = 2 * Real.cos α) :
    Real.cos α = -(1 / 2) := by
  rw [trace_sigma1_mul_sigma2 (bCoupling q) (ne_of_gt hq).isUnit
    (by positivity : (q ^ 2 + 1 : ℝ) ≠ 0).isUnit] at hspec
  linarith

end QOU.Transcendental.HeckeTemperleyLieb.SeminormalV21TraceReal
