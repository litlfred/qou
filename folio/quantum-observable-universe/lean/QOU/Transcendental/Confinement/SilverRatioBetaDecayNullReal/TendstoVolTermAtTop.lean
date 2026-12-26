import QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal.TendstoHbarQAtTop
import QOU.Confinement.silver_ratio_beta_decay_null
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `SilverRatioBetaDecayNullReal`, step 5 of 6: `tendsto_volTerm_atTop`

Split from `QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tendsto_volTerm_atTop
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.ParticleInteractions.SilverRatioBetaDecayNull

/-- **The large-`q` limit returns the bare hyperbolic volume:** `Vol / ℏ_q² → Vol` as `q → ∞`. -/
theorem tendsto_volTerm_atTop (V : ℝ) :
    Filter.Tendsto (volTerm V) Filter.atTop (nhds V) := by
  have h1 : Filter.Tendsto (fun q : ℝ => (hbarQ q) ^ 2) Filter.atTop
      (nhds ((1 : ℝ) ^ 2)) := tendsto_hbarQ_atTop.pow 2
  have h2 : Filter.Tendsto (fun q : ℝ => V / (hbarQ q) ^ 2) Filter.atTop
      (nhds (V / (1 : ℝ) ^ 2)) :=
    Filter.Tendsto.div tendsto_const_nhds h1 (by norm_num)
  simp only [one_pow, div_one] at h2
  exact h2

end QOU.ParticleInteractions.SilverRatioBetaDecayNull
