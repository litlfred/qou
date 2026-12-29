import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelEqExp

/-!
# The reflection of the dilogarithm kernel

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 kernel_reflect
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open QOU.QCalculus.FigureEightResurgence (nrm expo kernel_eq_exp) in
/-- **The reflection `w ↦ b + 1/b − w`** inverts the normalised kernel `φ_b(w)² e^{−πi(w² − Qw)}`. -/
theorem kernel_reflect {b : ℝ} (hb : 0 < b) {w v : ℂ} (h0 : 0 < w.re) (h1 : w.re < b + b⁻¹) (e : v = b + (b : ℂ)⁻¹ - w) :
    (nrm b * Complex.Faddeev.stateKernel b 0 w) * (nrm b * Complex.Faddeev.stateKernel b 0 v) = 1 := by
  have vr : v.re = b + b⁻¹ - w.re := by rw [e, ← ofReal_inv]; simp
  have bc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  rw [kernel_eq_exp hb h0 h1, kernel_eq_exp hb (by rw [vr]; linarith) (by rw [vr]; linarith), ← exp_add]
  have o : (2 * b * v - 1 - b ^ 2 : ℂ) = -(2 * b * w - 1 - b ^ 2) := by rw [e]; field_simp; ring
  have odd : ∀ s : ℝ, expo (b ^ 2) (-(2 * b * w - 1 - b ^ 2)) s = -expo (b ^ 2) (2 * b * w - 1 - b ^ 2) s := fun s => by
    rw [expo, expo, neg_mul, sinh_neg]; ring
  rw [o]
  simp only [odd]
  rw [integral_neg, neg_neg, neg_add_cancel, exp_zero]

end Complex.StateHeight
