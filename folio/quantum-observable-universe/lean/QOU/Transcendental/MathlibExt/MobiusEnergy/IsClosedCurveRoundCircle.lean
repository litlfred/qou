import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormSmulAddSmul
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormDerivRoundCircle
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopRoundCircle

/-!
# The Möbius energy of a rectifiable loop: `isClosedCurve_roundCircle`

Archimedean step: T3 `isClosedCurve_roundCircle`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {c e f : E} {ρ : ℝ} (hρ : 0 < ρ) (he : ‖e‖ = 1) (hf : ‖f‖ = 1) (hef : ⟪e, f⟫ = 0)
include hρ he hf hef

theorem isClosedCurve_roundCircle : IsClosedCurve (2 * Real.pi * ρ) (roundCircle c e f ρ) where
  pos := by positivity
  smooth := by
    have h1 : ContDiff ℝ 2 fun t : ℝ => t / ρ := contDiff_id.div_const ρ
    exact (contDiff_const.add ((contDiff_const.mul (Real.contDiff_cos.comp h1)).smul contDiff_const)).add
      ((contDiff_const.mul (Real.contDiff_sin.comp h1)).smul contDiff_const)
  periodic := (isLoop_roundCircle hρ he hf hef).periodic
  regular t := norm_ne_zero_iff.1 (by rw [norm_deriv_roundCircle hρ he hf hef]; exact one_ne_zero)
  injOn := by
    intro x hx y hy exy
    have h1 := norm_smul_add_smul he hf hef (ρ * Real.cos (x / ρ) - ρ * Real.cos (y / ρ))
      (ρ * Real.sin (x / ρ) - ρ * Real.sin (y / ρ))
    have h2 : (ρ * Real.cos (x / ρ) - ρ * Real.cos (y / ρ)) • e + (ρ * Real.sin (x / ρ) - ρ * Real.sin (y / ρ)) • f
        = roundCircle c e f ρ x - roundCircle c e f ρ y := by
      rw [roundCircle, roundCircle, sub_smul, sub_smul]; abel
    rw [h2, exy, sub_self, norm_zero] at h1
    have h3 : Real.cos ((x - y) / ρ) = 1 := by
      rw [sub_div, Real.cos_sub]
      have hc := Real.sin_sq_add_cos_sq (x / ρ)
      have hd := Real.sin_sq_add_cos_sq (y / ρ)
      have : ρ ^ 2 * (Real.cos (x / ρ) * Real.cos (y / ρ) + Real.sin (x / ρ) * Real.sin (y / ρ) - 1) = 0 := by
        linear_combination h1 / 2 + ρ ^ 2 / 2 * hc + ρ ^ 2 / 2 * hd
      linarith [(mul_eq_zero.1 this).resolve_left (by positivity)]
    have hx2 := (div_lt_iff₀ hρ).2 hx.2
    have hy2 := (div_lt_iff₀ hρ).2 hy.2
    have h4 := (Real.cos_eq_one_iff_of_lt_of_lt (x := (x - y) / ρ)
      (by rw [sub_div]; linarith [div_nonneg hx.1 hρ.le]) (by rw [sub_div]; linarith [div_nonneg hy.1 hρ.le])).1 h3
    rw [div_eq_zero_iff, or_iff_left hρ.ne', sub_eq_zero] at h4
    exact h4

end MobiusEnergy
