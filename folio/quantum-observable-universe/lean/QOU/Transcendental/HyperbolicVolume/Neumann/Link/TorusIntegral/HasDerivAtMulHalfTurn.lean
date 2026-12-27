import QOU.Transcendental.HyperbolicVolume.Neumann.Link.Winding
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusResidue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral.HalfTurnReIm

/-!
# `hasDerivAt_mul_halfTurn`

Archimedean step: T1 hasDerivAt_mul_halfTurn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Function
open QOU.Core.SlTwoForm QOU.Core.SphereForm

theorem hasDerivAt_mul_halfTurn (a : ℂ) (θ : ℝ) : HasDerivAt (fun θ => (a * halfTurn θ).re) (-(a * halfTurn θ).im / 2) θ ∧
    HasDerivAt (fun θ => (a * halfTurn θ).im) ((a * halfTurn θ).re / 2) θ := by
  have hc : HasDerivAt (fun θ : ℝ => Real.cos (θ / 2)) (-Real.sin (θ / 2) * (1 / 2)) θ := ((hasDerivAt_id θ).div_const 2).cos
  have hs : HasDerivAt (fun θ : ℝ => Real.sin (θ / 2)) (Real.cos (θ / 2) * (1 / 2)) θ := ((hasDerivAt_id θ).div_const 2).sin
  have e : ∀ θ, (a * halfTurn θ).re = a.re * Real.cos (θ / 2) - a.im * Real.sin (θ / 2) ∧
      (a * halfTurn θ).im = a.re * Real.sin (θ / 2) + a.im * Real.cos (θ / 2) := fun θ => by
    rw [Complex.mul_re, Complex.mul_im, (halfTurn_re_im θ).1, (halfTurn_re_im θ).2]; exact ⟨rfl, rfl⟩
  simp only [fun θ => (e θ).1, fun θ => (e θ).2]
  exact ⟨((hc.const_mul a.re).sub (hs.const_mul a.im)).congr_deriv (by ring), ((hs.const_mul a.re).add (hc.const_mul a.im)).congr_deriv (by ring)⟩

end QOU.HyperbolicVolume.Neumann
