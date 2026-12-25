import QOU.Transcendental.MassTheory.ClosureNormalisationDefect
import Mathlib.Tactic
import QOU.Core.SpuriousClosureBinding

/-!
# SpuriousClosureBinding: the archimedean step

The algebraic part of this module lives in `QOU.Core.SpuriousClosureBinding` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `spuriousBinding_eq` (kept with it, because their statements or proofs are analytic or use it: `spuriousBinding_pos`, `spuriousPerNucleon_lt_log`, `spuriousPerNucleon_mono`, `closureNorm_absorb`, `freeEnergy_absorb`, `spuriousBinding_absorbed_eq_zero`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 spuriousBinding_eq

Archimedean step: T3 spuriousBinding_eq. The other statements are one per module in the `SpuriousClosureBinding/` chain; import `QOU.Transcendental.MassTheory.SpuriousClosureBinding.SpuriousBindingAbsorbedEqZero` for all of them.
-/
namespace QOU.Mass.SpuriousClosureBinding

open QOU.Mass.ArchimedeanTraceBridge QOU.Mass.ClosureNormalisationDefect

variable {ι : Type*}

/-- **A non-interacting assembly registers binding `m · log δ`.** The left-hand side is the
mass-deficit binding — sum over isolated components minus the assembled value — for an assembly whose
*only* difference from its parts is the closure normalisation. It is not zero. -/
theorem spuriousBinding_eq {δ : ℝ} (hδ : 0 < δ) (s : Finset ι) (k : ι → ℕ)
    {t : ι → ℝ} (ht : ∀ i ∈ s, 0 < t i) (m : ℕ) :
    (∑ i ∈ s, freeEnergy (closureNorm δ (k i) (t i)))
        - freeEnergy (closureNorm δ ((∑ i ∈ s, k i) + m) (∏ i ∈ s, t i))
      = m * Real.log δ := by
  rw [freeEnergy_closureNorm_assemble hδ s k ht m]
  ring

/-- **Absorbing the closure normalisation.** Multiplying by `δ^{level}` — the `d^{level}` slot of
`MarkovMoves.normFactor` with `d = δ` — recovers the unnormalised trace exactly. -/
theorem closureNorm_absorb {δ : ℝ} (hδ : δ ≠ 0) (k : ℕ) (t : ℝ) :
    δ ^ k * closureNorm δ k t = t := by
  unfold closureNorm
  field_simp

end QOU.Mass.SpuriousClosureBinding
