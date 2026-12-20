import QOU.Transcendental.InformationTheory.QCollatz.GeometricMeanContraction
import QOU.Core.Basic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.CategoricalFoundations
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QCollatz`, step 4 of 4: `contact_threshold_lt_two`

Split from `QOU.Transcendental.InformationTheory.QCollatz` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 contact_threshold_lt_two
-/

namespace QOU.Substrate

-- ═══════════════════════════════════════════════════════════════
-- §6. Contact threshold (supplementary — uses Real.log)
-- ═══════════════════════════════════════════════════════════════

/-- **One-sided: `v* < 2`** (equivalently `[3] < [2]²`).

    This docstring previously announced the two-sided `1 < v* < 2`, which the
    statement and proof below never established. The lower half `1 < v*`
    (equivalently `[2] < [3]`) is proved in
    `QOU.AppendixSurreals.CollatzThreeForms.one_lt_contactThreshold`, and the
    two-sided form is `contactThreshold_mem_Ioo` there. The lower half is what
    rules out a *single* halving per tripling, so it is load-bearing for the
    claim that the integer threshold is exactly two.

    Since v* < 2 is proved algebraically ([3] < [2]²), the integer
    condition ⟨v⟩ ≥ 2 (two halvings per tripling) suffices — and
    avoids transcendental quantities entirely. -/
-- Ref: [collatz1937]
theorem contact_threshold_lt_two (q : ℝ) (hq : q > 0) (hq1 : q ≠ 1) :
    Real.log (qIntGeo q 3) / Real.log (qIntGeo q 2) < 2 := by
  -- Strategy: [3] < [2]² and [2] > 1, so log[3] < log([2]²) = 2·log[2]
  have h2pos : qIntGeo q 2 > 0 := qInt_two_pos q hq hq1
  have h3pos : qIntGeo q 3 > 0 := qInt_three_pos q hq hq1
  have h2gt1 : qIntGeo q 2 > 1 := by rw [qInt_two q hq1]; linarith
  have hlog2pos : Real.log (qIntGeo q 2) > 0 := Real.log_pos h2gt1
  rw [div_lt_iff₀ hlog2pos]
  have h2cast : (2 : ℝ) * Real.log (qIntGeo q 2) = Real.log ((qIntGeo q 2) ^ 2) := by
    rw [Real.log_pow]; push_cast; ring
  rw [h2cast]
  have hsq : qIntGeo q 3 < (qIntGeo q 2) ^ 2 := qInt3_lt_qInt2_sq q hq hq1
  exact Real.log_lt_log h3pos hsq

end QOU.Substrate
