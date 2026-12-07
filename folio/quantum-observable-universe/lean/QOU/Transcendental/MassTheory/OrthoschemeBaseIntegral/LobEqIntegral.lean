import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.IntegralNegLogTwoSin

/-!
# `OrthoschemeBaseIntegral`, step 5 of 12: `Lob_eq_integral`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T3 Lob_eq_integral
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **`Λ(x) = −∫₀ˣ log(2 sin t) dt` on `[0, π]`** — the classical definition of
the Lobachevsky function, recovered as a theorem from the `Cl₂` series
definition rather than assumed. -/
theorem Lob_eq_integral {x : ℝ} (h0 : 0 ≤ x) (hπ : x ≤ π) :
    Lob x = ∫ t in (0:ℝ)..x, -Real.log (2 * Real.sin t) := by
  rw [integral_neg_log_two_sin le_rfl h0 hπ]
  simp

end QOU.Archimedean.HyperbolicVolume
