import QOU.Transcendental.MassTheory.SpuriousClosureBinding.FreeEnergyAbsorb
import QOU.Transcendental.MassTheory.SpuriousClosureBinding

/-!
# `SpuriousClosureBinding`, step 6 of 6: `spuriousBinding_absorbed_eq_zero`

Split from `QOU.Transcendental.MassTheory.SpuriousClosureBinding` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 spuriousBinding_absorbed_eq_zero
-/

namespace QOU.Mass.SpuriousClosureBinding

open QOU.Mass.ArchimedeanTraceBridge QOU.Mass.ClosureNormalisationDefect
variable {ι : Type*}

/-- **With the level factor restored, the spurious binding is exactly zero.** The same
non-interacting assembly that registered `m · log δ` in `spuriousBinding_eq` registers nothing once
the `δ^{level}` normalisation is applied. So the artefact is a defect of the *unnormalised*
convention, not of the physics — and the fix is the normalisation the framework already uses for the
writhe. -/
theorem spuriousBinding_absorbed_eq_zero {δ : ℝ} (hδ : δ ≠ 0) (s : Finset ι) (k : ι → ℕ)
    {t : ι → ℝ} (ht : ∀ i ∈ s, 0 < t i) (m : ℕ) :
    (∑ i ∈ s, freeEnergy (δ ^ (k i) * closureNorm δ (k i) (t i)))
        - freeEnergy (δ ^ ((∑ i ∈ s, k i) + m)
            * closureNorm δ ((∑ i ∈ s, k i) + m) (∏ i ∈ s, t i))
      = 0 := by
  have hl : ∀ i ∈ s, freeEnergy (δ ^ (k i) * closureNorm δ (k i) (t i)) = freeEnergy (t i) :=
    fun i _ => freeEnergy_absorb hδ (k i) (t i)
  rw [Finset.sum_congr rfl hl, closureNorm_absorb hδ]
  unfold freeEnergy
  rw [Real.log_prod s t (fun i hi => ne_of_gt (ht i hi))]
  ring

end QOU.Mass.SpuriousClosureBinding
