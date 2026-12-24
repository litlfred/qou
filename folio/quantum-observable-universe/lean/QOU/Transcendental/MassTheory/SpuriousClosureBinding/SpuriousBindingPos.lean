import QOU.Transcendental.MassTheory.SpuriousClosureBinding

/-!
# `SpuriousClosureBinding`, step 2 of 6: `spuriousBinding_pos`

Split from `QOU.Transcendental.MassTheory.SpuriousClosureBinding` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 spuriousBinding_pos
-/

namespace QOU.Mass.SpuriousClosureBinding

open QOU.Mass.ArchimedeanTraceBridge QOU.Mass.ClosureNormalisationDefect
variable {ι : Type*}

/-- **The artefact always has the sign of binding.** For `δ > 1` and at least one joining, the
spurious term is strictly positive — it can never present as anti-binding, so a sign check cannot
detect it. -/
theorem spuriousBinding_pos {δ : ℝ} (hδ : 1 < δ) {m : ℕ} (hm : 0 < m) :
    0 < (m : ℝ) * Real.log δ := by
  have hlog : 0 < Real.log δ := Real.log_pos hδ
  have hm' : (0:ℝ) < (m : ℝ) := by exact_mod_cast hm
  exact mul_pos hm' hlog

end QOU.Mass.SpuriousClosureBinding
