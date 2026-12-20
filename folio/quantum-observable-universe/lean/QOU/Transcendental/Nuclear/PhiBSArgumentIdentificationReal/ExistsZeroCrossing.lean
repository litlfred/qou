import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ReadoutPhiB
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal

/-!
# `PhiBSArgumentIdentificationReal`, step 6 of 10: `exists_zero_crossing`

Split from `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_zero_crossing
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- **Intermediate-value zero crossing** for a continuous leak map `S` on `(1, ∞)`
taking opposite signs at `1 < a ≤ c`. -/
theorem exists_zero_crossing {S : ℝ → ℝ} (hS : ContinuousOn S (Set.Ioi 1))
    {a c : ℝ} (ha : 1 < a) (hac : a ≤ c) (hSa : 0 < S a) (hSc : S c < 0) :
    ∃ q ∈ Set.Icc a c, S q = 0 := by
  have hsub : Set.Icc a c ⊆ Set.Ioi 1 := fun x hx => lt_of_lt_of_le ha hx.1
  have hmem : (0 : ℝ) ∈ Set.Icc (S c) (S a) := ⟨hSc.le, hSa.le⟩
  obtain ⟨q, hq, hq0⟩ := intermediate_value_Icc' hac (hS.mono hsub) hmem
  exact ⟨q, hq, hq0⟩

end QOU.QBeta.PhiBSArgumentIdentification
