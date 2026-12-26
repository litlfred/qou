/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.JohanssonLemma39.JohanssonAiryLimit
import QOU.Transcendental.BraidKnotOctonion.JohanssonLemma39.JohanssonTailBound

/-!
# `johanssonLemma39`

Part of the proof of Johansson's Lemma 3.9: the lemma itself. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `johanssonLemma39`
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.JohanssonBesselEdge

open Real Filter Topology MathlibExt.BesselAiry MeasureTheory Set

/-- **Johansson's Lemma 3.9**: the statement `JohanssonLemma39`, with its two parts written out.

Cited result: arxiv-math-9906120v3#lemma:3.9 -/
theorem johanssonLemma39 : ∀ M₀ > 0, JohanssonTailBound M₀ ∧ JohanssonAiryLimit M₀ := fun M₀ hM =>
  ⟨johanssonTailBound hM, johanssonAiryLimit M₀⟩

end QOU.BraidsAndKnots.JohanssonBesselEdge
