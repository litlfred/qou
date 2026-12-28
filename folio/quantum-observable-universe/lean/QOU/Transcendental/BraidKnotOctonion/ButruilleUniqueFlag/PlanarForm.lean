import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 1 of 11: `planar_form`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.planar_form`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- A symmetric form of a complex line that `±i` preserves is a multiple of the norm. -/
theorem planar_form {β : ℂ →L[ℝ] ℂ →L[ℝ] ℝ} (hs : ∀ z w, β z w = β w z)
    (h : ∀ z w, β (Complex.I * z) (Complex.I * w) = β z w) (z w : ℂ) :
    β z w = β 1 1 * (z * star w).re := by
  have e (z : ℂ) : z = z.re • (1 : ℂ) + z.im • Complex.I := by
    apply Complex.ext <;> simp
  have h1 : β Complex.I Complex.I = β 1 1 := by simpa using h 1 1
  have h2 : β 1 Complex.I = 0 := by
    have h3 := h 1 Complex.I
    rw [mul_one, Complex.I_mul_I, map_neg, hs] at h3
    linarith
  have h4 : β Complex.I 1 = 0 := by rw [hs, h2]
  conv_lhs => rw [e z, e w]
  simp only [map_add, map_smul, ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, h1,
    h2, h4, smul_eq_mul]
  change _ = β 1 1 * (z * (starRingEnd ℂ) w).re
  simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im]
  ring

end QOU.Eightfold.ButruilleNK.Flag
