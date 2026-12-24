import QOU.Transcendental.MassTheory.OrthoschemeRotation.BaseIntegrandRotL

/-!
# `OrthoschemeRotation`, step 15 of 16: `lintegral_wedgeAt`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T3 lintegral_wedgeAt
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The base integral over a wedge at ANY axis is `Λ(ψ)`.** -/
theorem lintegral_wedgeAt {R θ ψ : ℝ} (hR : 0 < R) (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    ∫⁻ w in wedgeAt R θ ψ, ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2)))
      = ENNReal.ofReal (Lob ψ) := by
  rw [wedgeAt_eq_image,
    lintegral_rotL_image θ
      (g := fun w => ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))))
      (baseIntegrand_rotL R θ)]
  exact lintegral_wedge hR hψ0 hψ

end QOU.Archimedean.HyperbolicVolume
