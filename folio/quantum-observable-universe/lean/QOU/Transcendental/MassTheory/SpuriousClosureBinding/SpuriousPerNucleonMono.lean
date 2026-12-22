import QOU.Transcendental.MassTheory.SpuriousClosureBinding.SpuriousPerNucleonLtLog
import QOU.Transcendental.MassTheory.SpuriousClosureBinding

/-!
# `SpuriousClosureBinding`, step 4 of 6: `spuriousPerNucleon_mono`

Split from `QOU.Transcendental.MassTheory.SpuriousClosureBinding` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 spuriousPerNucleon_mono
-/

namespace QOU.Mass.SpuriousClosureBinding

open QOU.Mass.ArchimedeanTraceBridge QOU.Mass.ClosureNormalisationDefect
variable {ι : Type*}

/-- **It does not vanish in the large-assembly limit — it saturates.** The per-component artefact is
monotone increasing in the component count, so it approaches the constant `log δ` from below rather
than washing out. A constant per-nucleon offset is exactly the shape of a plateau, which is why this
is worth stating rather than dismissing as small. -/
theorem spuriousPerNucleon_mono {δ : ℝ} (hδ : 1 < δ) (m : ℕ) :
    (m : ℝ) * Real.log δ / ((m : ℝ) + 1)
      ≤ ((m : ℝ) + 1) * Real.log δ / (((m : ℝ) + 1) + 1) := by
  have hlog : 0 < Real.log δ := Real.log_pos hδ
  have h1 : (0:ℝ) < (m : ℝ) + 1 := by positivity
  have h2 : (0:ℝ) < ((m : ℝ) + 1) + 1 := by positivity
  rw [div_le_div_iff₀ h1 h2]
  nlinarith

end QOU.Mass.SpuriousClosureBinding
