import QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal.CrossingEnergyEqOneIff
import QOU.Confinement.silver_ratio_beta_decay_null
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `SilverRatioBetaDecayNullReal`, step 4 of 6: `tendsto_hbarQ_atTop`

Split from `QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tendsto_hbarQ_atTop
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.ParticleInteractions.SilverRatioBetaDecayNull

/-- `ℏ_q → 1` as `q → ∞`. -/
theorem tendsto_hbarQ_atTop :
    Filter.Tendsto hbarQ Filter.atTop (nhds (1 : ℝ)) := by
  have h : Filter.Tendsto (fun q : ℝ => 1 - q⁻¹) Filter.atTop (nhds (1 - 0)) :=
    Filter.Tendsto.sub tendsto_const_nhds tendsto_inv_atTop_zero
  rw [sub_zero] at h
  exact h.congr fun q => by simp [hbarQ, QStep.stepBwd]
end QOU.ParticleInteractions.SilverRatioBetaDecayNull
