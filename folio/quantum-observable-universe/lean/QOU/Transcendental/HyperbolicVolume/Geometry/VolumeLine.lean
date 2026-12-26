import QOU.Transcendental.HyperbolicVolume.Height
import QOU.Core.HyperbolicVolume.Planar
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

set_option autoImplicit false

/-!
# Plane geometry of fans: `volume_line`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Geometry`.

Archimedean step: T3 `volume_line`
-/

open MeasureTheory Set Complex
open scoped Real ComplexConjugate

namespace QOU.HyperbolicVolume

/-- `cross a` as a linear functional. -/
def crossL (a : ℂ) : ℂ →ₗ[ℝ] ℝ where
  toFun := cross a
  map_add' x y := by simp only [cross_eq, add_re, add_im]; ring
  map_smul' r x := by simp only [cross_eq, smul_re, smul_im, smul_eq_mul, RingHom.id_apply]; ring

/-- A line `{w | a × (w − b) = 0}` (`a ≠ 0`) is Lebesgue-null. -/
theorem volume_line {a : ℂ} (ha : a ≠ 0) (b : ℂ) :
    volume {w : ℂ | cross a (w - b) = 0} = 0 := by
  let s : AffineSubspace ℝ ℂ := AffineSubspace.mk' b (LinearMap.ker (crossL a))
  have hs : (s : Set ℂ) = {w : ℂ | cross a (w - b) = 0} := by
    ext w; simp [s, AffineSubspace.mem_mk', crossL]
  have hne : s ≠ ⊤ := by
    intro h
    have hmem : b + I * a ∈ s := h ▸ AffineSubspace.mem_top ℝ ℂ _
    have : cross a (b + I * a - b) = 0 := by
      have h2 : b + I * a ∈ (s : Set ℂ) := hmem
      rw [hs] at h2; exact h2
    rw [add_sub_cancel_left, cross_eq] at this
    simp only [mul_im, mul_re, I_re, I_im, zero_mul, one_mul, zero_sub, zero_add] at this
    have : a.re ^ 2 + a.im ^ 2 = 0 := by nlinarith
    apply ha
    apply Complex.ext <;> simp <;> nlinarith [sq_nonneg a.re, sq_nonneg a.im]
  rw [← hs]; exact Measure.addHaar_affineSubspace volume s hne

end QOU.HyperbolicVolume
