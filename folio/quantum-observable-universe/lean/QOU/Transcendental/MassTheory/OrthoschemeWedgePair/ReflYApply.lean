import QOU.Transcendental.MassTheory.OrthoschemePolarReduction

/-!
# `OrthoschemeWedgePair`, step 1 of 13: `reflY_apply`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T1 reflY_apply
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 1. Reflection in the `x`-axis

The mirror symmetry that pairs the two halves of a wedge.  It is used twice:
to identify the lower half of the wedge with a preimage of `orthoBase`, and to
transport the integral across.  Both need it to be MEASURE-PRESERVING, which
is where `volume`'s neg-invariance on `ℝ` enters. -/

/-- Reflection in the `x`-axis, as a measurable equivalence. -/
noncomputable def reflY : (ℝ × ℝ) ≃ᵐ (ℝ × ℝ) :=
  MeasurableEquiv.prodCongr (MeasurableEquiv.refl ℝ) (MeasurableEquiv.neg ℝ)

@[simp] theorem reflY_apply (w : ℝ × ℝ) : reflY w = (w.1, -w.2) := rfl

end QOU.Archimedean.HyperbolicVolume
