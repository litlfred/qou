/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ChernSimons.Inversion
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ChernSimons.LogNegDown
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ChernSimons.LogNegUp
import QOU.Transcendental.MassTheory.ComplexDilogReflectionExt.CLiTwoExtReflection

/-!
# The dilogarithms of the two tetrahedra of the figure-eight knot

Archimedean step: T1 `sum_dilog`
-/

set_option autoImplicit false

open Complex QOU.MathlibExt

namespace MathlibExt.MurakamiYokota

/-- **The sum of the dilogarithms of the two tetrahedra.** The parameters `z`, `w` satisfy the edge
equation, `u` is the holonomy of the meridian and `v = 2φ + 2 (log (1 - z) - log w) + 2πi` the
holonomy of the longitude. The sum is `π²/6 + S(u) - πiu - uv/4`. The proof uses the reflection
formula at `w` and the inversion formula at `z` and `1 - w`. -/
theorem sum_dilog {z w u φ : ℂ} (hz : 0 < z.im) (hw : 0 < w.im) (ha : log z = -u - φ)
    (hd : log (1 - w) = φ - u) (hbc : log (1 - z) + log w = -u) :
    1 / 2 * log z * log (1 - z) + cLiTwoExt z - I * Real.pi / 2 * log (1 - z) +
      (1 / 2 * log w * log (1 - w) + cLiTwoExt w - I * Real.pi / 2 * log w) =
    Real.pi ^ 2 / 6 + (cLiTwoExt (exp (u - φ)) - cLiTwoExt (exp (u + φ)) - u * φ) -
      Real.pi * I * u - u * (2 * φ + 2 * (log (1 - z) - log w) + 2 * Real.pi * I) / 4 := by
  have hz0 : z ≠ 0 := fun h => by rw [h] at hz; simp at hz
  have hw1 : (1 - w).im < 0 := by simpa using hw
  have hw0 : 1 - w ≠ 0 := fun h => by rw [h] at hw1; simp at hw1
  have e1 : exp (u + φ) = z⁻¹ := by
    rw [show u + φ = -log z by rw [ha]; ring, Complex.exp_neg, exp_log hz0]
  have e2 : exp (u - φ) = (1 - w)⁻¹ := by
    rw [show u - φ = -log (1 - w) by rw [hd]; ring, Complex.exp_neg, exp_log hw0]
  have h1 := inversion hz.ne'
  have h2 := inversion hw1.ne
  have h3 := QOU.Archimedean.cLiTwoExt_reflection (z := w) (Or.inl hw.ne')
  rw [log_neg_up hz] at h1
  rw [log_neg_down hw1] at h2
  rw [e1, e2]
  have hc : log (1 - z) = -u - log w := by linear_combination hbc
  rw [ha] at h1 ⊢
  rw [hd] at h2 h3 ⊢
  rw [hc]
  linear_combination h1 - h2 + h3

end MathlibExt.MurakamiYokota
