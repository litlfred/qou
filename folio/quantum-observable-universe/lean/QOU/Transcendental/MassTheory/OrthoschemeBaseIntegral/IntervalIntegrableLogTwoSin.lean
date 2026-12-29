import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.AeSinNeZero

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `OrthoschemeBaseIntegral`, step 3 of 12: `intervalIntegrable_log_two_sin`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T1 intervalIntegrable_log_two_sin
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- `log (2 sin ·)` is interval-integrable on ANY interval.

The log singularities at the zeros of `sin` are integrable; Mathlib proves this
for `log ∘ sin` (`intervalIntegrable_log_sin`) with no hypothesis on the
endpoints, and the constant `log 2` splits off almost everywhere. -/
theorem intervalIntegrable_log_two_sin (a b : ℝ) :
    IntervalIntegrable (fun t => Real.log (2 * Real.sin t)) volume a b := by
  have hbase : IntervalIntegrable (fun t => Real.log 2 + Real.log (Real.sin t)) volume a b :=
    (intervalIntegrable_const).add intervalIntegrable_log_sin
  have hae : ∀ᵐ t : ℝ, Real.log 2 + Real.log (Real.sin t) = Real.log (2 * Real.sin t) := by
    filter_upwards [ae_sin_ne_zero] with t ht
    exact (Real.log_mul two_ne_zero ht).symm
  exact ⟨hbase.1.congr (ae_restrict_of_ae hae), hbase.2.congr (ae_restrict_of_ae hae)⟩

end QOU.Archimedean.HyperbolicVolume
