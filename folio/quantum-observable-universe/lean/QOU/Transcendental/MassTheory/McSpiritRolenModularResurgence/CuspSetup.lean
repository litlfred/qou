import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspSetup.HalfIntegralCuspFormDualExpCusp

/-!
# The function `G(t) = f(-d/c + t)` and its second expansion

For `γ ∈ Γ₀(N)` with `c ≠ 0`, `G` decays in the cones at `0`, and
`G(t) t^k = C₀ f(a/c - 1/(c²t)) = Σ C₀ a_n e^{2πi n a/c} e^{-2πi n/(c²t)}`.

Archimedean step: T2 HalfIntegralCuspForm.rayDecay_cusp
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real
open MathlibExt.SLTwoEntries (det_eq)

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.rayDecay_cusp {γ : SL2Z} (hγ : γ ∈ Gamma0 N) (hc : γ.c ≠ 0) :
    RayDecay (F.at (-(γ.d / γ.c))) := by
  obtain ⟨C, hC, h⟩ := F.qCoeff.decay fun z hz => F.hasSum_exp hz
  have hcr : 0 < |(γ.c : ℝ)| := abs_pos.2 (by exact_mod_cast hc)
  have him : ∀ t : ℂ, (-((γ.d : ℂ) / γ.c) + t).im = t.im := fun t => by
    rw [show (-((γ.d : ℂ) / γ.c)) = ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) by push_cast; rfl,
      add_im, ofReal_im, zero_add]
  refine rayDecay_of_two_cusps (C₁ := C) (C₂ := |(γ.c : ℝ)| ^ (-((m : ℝ) + 1 / 2)) * C)
    (k := (m : ℝ) + 1 / 2) (c := |(γ.c : ℝ)| ^ 2) (fun t ht => ?_) (by positivity) hC (by
        positivity)
    (fun t ht => ?_) fun t ht0 ht => ?_
  · have h1 := F.holo (z := -(γ.d / γ.c) + t) (by rw [him]; exact ht)
    exact h1.comp t (by fun_prop)
  · have h1 := h (-(γ.d / γ.c) + t) (by rw [him]; exact ht)
    rwa [him] at h1
  · have hn : 0 < ‖t‖ := norm_pos_iff.2 ht0
    have ht1 : 0 < t.im := by
      by_contra h2
      have : t.im / (|(γ.c : ℝ)| ^ 2 * ‖t‖ ^ 2) ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg (not_lt.1 h2) (by positivity)
      linarith
    have h1 := F.norm_modular hγ (-(γ.d / γ.c) + t) (by rw [him]; exact ht1)
    have hc' : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
    have e1 : (γ.c : ℂ) * (-(γ.d / γ.c) + t) + γ.d = γ.c * t := by field_simp; ring
    have e2 : (γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * t)).im = t.im / (|(γ.c : ℝ)| ^ 2 * ‖t‖ ^ 2) := by
      have e3 : (γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * t) : ℂ) = ((γ.a / γ.c : ℝ) : ℂ) -
          (((γ.c : ℝ) ^ 2)⁻¹ : ℝ) * t⁻¹ := by push_cast; rw [one_div, mul_inv]
      rw [e3, sub_im, ofReal_im, im_ofReal_mul, inv_im, normSq_eq_norm_sq, sq_abs]
      field_simp; ring
    have em : moebius γ (-(γ.d / γ.c) + t) = γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * t) := by
      have h : (γ.a : ℂ) * γ.d - γ.b * γ.c = 1 := by exact_mod_cast det_eq γ
      have h' := ht0
      rw [moebius, e1]; field_simp; linear_combination -h
    rw [slashNorm, autNorm, em, e1, norm_mul, Complex.norm_intCast,
      Real.mul_rpow hcr.le hn.le] at h1
    have h2 := h (γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * t)) (by rw [e2]; exact ht)
    rw [e2] at h2
    show ‖F.f _‖ ≤ _
    rw [h1, Real.inv_rpow hn.le, ← Real.rpow_neg hn.le]
    calc _ ≤ |(γ.c : ℝ)| ^ (-((m : ℝ) + 1 / 2)) * ‖t‖ ^ (-((m : ℝ) + 1 / 2)) *
          (C * Real.exp (-(2 * π * (t.im / (|(γ.c : ℝ)| ^ 2 * ‖t‖ ^ 2))))) := by gcongr
      _ = _ := by ring

end QOU.MassTheory.McSpiritRolenModularResurgence
