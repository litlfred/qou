/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# `contour_add`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral, recursion in the exponent. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `contour_add`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

theorem contour_add {f g : ℂ → ℂ} (hf : Continuous f) (hg : Continuous g)
    (hf' : IntegrableOn (fun x : ℝ => f (x + Real.pi * I)) (Ioi 0))
    (hg' : IntegrableOn (fun x : ℝ => g (x + Real.pi * I)) (Ioi 0)) (c d : ℂ) :
    contour (fun w => c * f w + d * g w) = c * contour f + d * contour g := by
  have h1 : ∫ θ in (0 : ℝ)..Real.pi, (c * f (θ * I) + d * g (θ * I)) * I =
      c * (∫ θ in (0 : ℝ)..Real.pi, f (θ * I) * I) +
        d * ∫ θ in (0 : ℝ)..Real.pi, g (θ * I) * I := by
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul,
      ← intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _)]
    exact intervalIntegral.integral_congr fun θ _ => by ring
  have h2 : ∫ x in Ioi (0 : ℝ), (c * f (x + Real.pi * I) + d * g (x + Real.pi * I)) =
      c * (∫ x in Ioi (0 : ℝ), f (x + Real.pi * I)) +
        d * ∫ x in Ioi (0 : ℝ), g (x + Real.pi * I) := by
    rw [← integral_const_mul, ← integral_const_mul,
      ← integral_add (hf'.const_mul c) (hg'.const_mul d)]
  rw [contour, h1, h2, contour, contour]
  ring

end MathlibExt.BesselAiry
