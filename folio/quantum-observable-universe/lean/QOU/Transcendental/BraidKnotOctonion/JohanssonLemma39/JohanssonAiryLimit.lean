/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.JohanssonLemma39.ScaleEqs
import QOU.Transcendental.BraidKnotOctonion.JohanssonLemma39.TendstoScale
import QOU.Transcendental.MathlibExt.SchlafliBessel.BesselJTendstoAiryAi

/-!
# `johanssonAiryLimit`

Part of the proof of Johansson's Lemma 3.9: the lemma itself. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `johanssonAiryLimit`
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.JohanssonBesselEdge

open Real Filter Topology MathlibExt.BesselAiry MeasureTheory Set

/-- **(3.42)**. -/
theorem johanssonAiryLimit (M₀ : ℝ) : JohanssonAiryLimit M₀ := by
  intro u hu
  filter_upwards [tendsto_scale.eventually (besselJ_tendsto_airyAi M₀ u hu),
    eventually_gt_atTop 0] with α h1 h0 ξ hξ
  obtain ⟨e1, e2, e3⟩ := scale_eqs h0 ξ
  rw [edgeBessel, e3, e2, e1]
  exact h1 ξ hξ

end QOU.BraidsAndKnots.JohanssonBesselEdge
