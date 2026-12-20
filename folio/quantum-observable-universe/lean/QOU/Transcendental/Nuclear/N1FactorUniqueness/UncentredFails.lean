import QOU.Transcendental.Nuclear.N1FactorUniqueness.CLimit
import QOU.Transcendental.Nuclear.N1FactorUniqueness

/-!
# `N1FactorUniqueness`, step 6 of 8: `uncentred_fails`

Split from `QOU.Transcendental.Nuclear.N1FactorUniqueness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 uncentred_fails
-/

namespace QOU.QBeta.N1FactorUniqueness

open Real

/-- **CONTROL — the forcing has teeth.**

If bar-invariance held for every `c`, everything above would be vacuous.  It
does not: the *un-recentred* cosine (`c = 0`, the convention-C form) is
bar-invariant only in the degenerate case `δ = 2kπ`.  Stated for arbitrary `δ`
rather than at one sample point, and proved from `phase_forced` itself. -/
theorem uncentred_fails {δ : ℝ} (hδ : ∀ k : ℤ, δ ≠ 2 * k * π) :
    ¬ BarInvariant δ 0 1 := by
  intro h
  obtain ⟨k, hk⟩ := (phase_forced (δ := δ) (c := 0) (K := 1) one_ne_zero).mp h
  exact hδ k (by linarith [hk])

end QOU.QBeta.N1FactorUniqueness
