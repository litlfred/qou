import QOU.Core.Basic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.CategoricalFoundations
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QCollatz`, step 1 of 4: definitions

Split from `QOU.Transcendental.InformationTheory.QCollatz`: definitions the later steps use, with no archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.
-/

namespace QOU.Substrate

-- ═══════════════════════════════════════════════════════════════
-- §1. The q-integer and its basic properties
-- ═══════════════════════════════════════════════════════════════

/-- The q-integer `[k]_q = (qᵏ - 1)/(q - 1)` -/
noncomputable def qIntGeo (q : ℝ) (k : ℕ) : ℝ :=
  (q ^ k - 1) / (q - 1)
end QOU.Substrate
