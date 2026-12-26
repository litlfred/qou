/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import QOU.Transcendental.QCalculus.PhiBFibreExtension.FibrePhiFaddeevPhi
import QOU.Transcendental.QCalculus.PhiBFibreExtension.OffAxisBridge
import QOU.Transcendental.QCalculus.PhiBFibreExtension.PhiBEqExtensionInv

/-!
# Faddeev's quantum dilogarithm for real `b`

Archimedean step: T3 `phiBFibreExtensionOfPos`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open QOU.MathlibExt.FaddeevPhiBRealIntegral (kernel J phase phiB integrableOn_kernel_Ioi_zero)

namespace Complex.Faddeev

/-- **The real integral `phiB b` extends to a solution of both shift equations**, for every `b > 0` whose square is
not a ratio of two odd positive integers. -/
noncomputable def phiBFibreExtensionOfPos {b : ℝ} (hb : 0 < b)
    (hodd : ∀ m n : ℕ, (2 * m + 1) * b ^ 2 ≠ 2 * n + 1) : QOU.MathlibExt.PhiBFibreExtension b where
  Φ := fibrePhi b
  faddeev := fibrePhi_faddeevPhi (b := (b:ℂ)) (by simpa using hb)
  extends_phiB x := by
    rw [phiB_eq_extension_inv hb]
    refine indicator_of_mem (show axisPoint b x ∈ (zeroLattice (b:ℂ))ᶜ from ?_) _
    rintro ⟨k, j, h⟩
    have hb0 : (b:ℂ) ≠ 0 := ofReal_ne_zero.2 hb.ne'
    have h1 : (axisPoint b x * b).re = (b ^ 2 + 1) / 2 := by
      unfold axisPoint
      rw [show (((b:ℂ) + (b:ℂ)⁻¹) / 2 - I * x) * b = (((b ^ 2 + 1) / 2 : ℝ) : ℂ) - ((x * b : ℝ) : ℂ) * I by
        push_cast; field_simp]
      rw [sub_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, sub_zero]
    have h2 := congrArg re h
    rw [h1] at h2
    have h3 : ((k:ℂ) - j * ((b:ℂ) * b)).re = k - j * b ^ 2 := by
      rw [show (k:ℂ) - j * ((b:ℂ) * b) = ((k - j * b ^ 2 : ℝ) : ℂ) by push_cast; ring, ofReal_re]
    rw [h3] at h2
    have h4 : (2 * (j:ℝ) + 1) * b ^ 2 = 2 * k - 1 := by linarith
    have h5 : 0 < 2 * k - 1 := by
      have : (0:ℝ) < 2 * k - 1 := by rw [← h4]; positivity
      exact_mod_cast this
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ k - 1 by omega)
    refine hodd j n ?_
    have h6 : (k:ℝ) = n + 1 := by have : k = n + 1 := by omega
                                  rw [this]; push_cast; ring
    rw [h4, h6]; ring

end Complex.Faddeev
