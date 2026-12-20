import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.TsumEqZeroOneAdd

/-!
# `C1ConnectionAnalyticDischarge`, step 11 of 33: `zeroSideIndicial_root_structure`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zeroSideIndicial_root_structure
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Any complex root `w` of the `0`-side indicial polynomial `w² + (q - 1) w + (q - 1) = 0` in the
conjugate-pair window `1 < q < 5` has `w.re = -(q - 1) / 2`, `w.im ≠ 0`, and `‖w‖² = q - 1`. -/
theorem zeroSideIndicial_root_structure {q : ℝ} (hq1 : 1 < q) (hq5 : q < 5) {w : ℂ}
    (hw : C1ZeroSide.zeroSideIndicial (q : ℂ) w = 0) :
    w.re = -(q - 1) / 2 ∧ w.im ≠ 0 ∧ ‖w‖ ^ 2 = q - 1 := by
  unfold C1ZeroSide.zeroSideIndicial at hw
  have him0 : (w ^ 2 + ((q : ℂ) - 1) * w + ((q : ℂ) - 1)).im = 0 := by rw [hw]; rfl
  have hre0 : (w ^ 2 + ((q : ℂ) - 1) * w + ((q : ℂ) - 1)).re = 0 := by rw [hw]; rfl
  simp only [sq, Complex.add_im, Complex.mul_im, Complex.sub_re, Complex.sub_im,
    Complex.ofReal_re, Complex.ofReal_im, sub_zero, zero_mul, add_zero,
    Complex.one_re, Complex.one_im, Complex.add_re, Complex.mul_re] at him0 hre0
  have hfac_im : (2 * w.re + (q - 1)) * w.im = 0 := by linarith
  have him_ne : w.im ≠ 0 := by
    intro him_z
    rw [him_z] at hre0
    have hdisc : 0 ≤ (q - 1) * (q - 5) := by
      nlinarith [sq_nonneg (2 * w.re + (q - 1))]
    nlinarith
  have hre_eq : w.re = -(q - 1) / 2 := by
    have h2 : 2 * w.re + (q - 1) = 0 := (mul_eq_zero.mp hfac_im).resolve_right him_ne
    linarith
  have hnorm : ‖w‖ ^ 2 = q - 1 := by
    rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    nlinarith
  exact ⟨hre_eq, him_ne, hnorm⟩

end QOU.QBeta.C1Analytic
