import QOU.Transcendental.MassTheory.SpuriousClosureBinding.SpuriousPerNucleonMono
import QOU.Transcendental.MassTheory.SpuriousClosureBinding

/-!
# `SpuriousClosureBinding`, step 5 of 6: `freeEnergy_absorb`

Split from `QOU.Transcendental.MassTheory.SpuriousClosureBinding` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 freeEnergy_absorb
-/

namespace QOU.Mass.SpuriousClosureBinding

open QOU.Mass.ArchimedeanTraceBridge QOU.Mass.ClosureNormalisationDefect
variable {ι : Type*}

/-- The free energy of the absorbed amplitude is that of the bare trace. -/
theorem freeEnergy_absorb {δ : ℝ} (hδ : δ ≠ 0) (k : ℕ) (t : ℝ) :
    freeEnergy (δ ^ k * closureNorm δ k t) = freeEnergy t := by
  rw [closureNorm_absorb hδ]

end QOU.Mass.SpuriousClosureBinding
