/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# `hasDerivAt_line`

Part of the proof of Johansson's Lemma 3.9: the contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `hasDerivAt_line`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

/-- The integral of `f` along `0 → iπ → iπ + ∞`. -/
noncomputable def contour (f : ℂ → ℂ) : ℂ :=
  (∫ θ in (0 : ℝ)..Real.pi, f (θ * I) * I) + ∫ x in Ioi (0 : ℝ), f (x + Real.pi * I)

/-- The derivative of `G` along a line. -/
theorem hasDerivAt_line {G G' : ℂ → ℂ} (hG : ∀ w, HasDerivAt G (G' w) w) (c ω : ℂ) (x : ℝ) :
    HasDerivAt (fun x : ℝ => G (c + x * ω)) (G' (c + x * ω) * ω) x := by
  have h1 : HasDerivAt (fun z : ℂ => c + z * ω) ω (x : ℂ) := by
    simpa using ((hasDerivAt_id (x : ℂ)).mul_const ω).const_add c
  exact ((hG (c + x * ω)).comp (x : ℂ) h1).comp_ofReal

end MathlibExt.BesselAiry
