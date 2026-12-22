import QOU.Transcendental.MassTheory.SpuriousClosureBinding.SpuriousBindingPos
import QOU.Transcendental.MassTheory.SpuriousClosureBinding

/-!
# `SpuriousClosureBinding`, step 3 of 6: `spuriousPerNucleon_lt_log`

Split from `QOU.Transcendental.MassTheory.SpuriousClosureBinding` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 spuriousPerNucleon_lt_log
-/

namespace QOU.Mass.SpuriousClosureBinding

open QOU.Mass.ArchimedeanTraceBridge QOU.Mass.ClosureNormalisationDefect
variable {ι : Type*}

/-- **Per component the artefact is bounded by `log δ` and never reaches it.** For an `m+1`-component
assembly the spurious binding per component is `m·log δ/(m+1) < log δ`. -/
theorem spuriousPerNucleon_lt_log {δ : ℝ} (hδ : 1 < δ) (m : ℕ) :
    (m : ℝ) * Real.log δ / ((m : ℝ) + 1) < Real.log δ := by
  have hlog : 0 < Real.log δ := Real.log_pos hδ
  have hpos : (0:ℝ) < (m : ℝ) + 1 := by positivity
  rw [div_lt_iff₀ hpos]
  nlinarith

end QOU.Mass.SpuriousClosureBinding
