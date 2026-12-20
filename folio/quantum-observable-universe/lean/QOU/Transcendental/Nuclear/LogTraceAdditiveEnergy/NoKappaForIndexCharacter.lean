import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy.LogEnergyQsqRatio
import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy

/-!
# `LogTraceAdditiveEnergy`, step 9 of 10: `no_kappa_for_index_character`

Split from `QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_kappa_for_index_character
-/

namespace QOU.QBeta.LogTraceAdditiveEnergy

open QOU.MathlibExt.DisjointBlockTrace

/-- **P3's sign problem survives the log.** With `q > 1`, no `κ` makes the proton (index
character `q²` above the neutron) lighter, `κ · 2 log q < 0`, while giving a writhe-`+3` electron
(index character `q³`, shared by the ruled Hopf electron `σ₀σ₁σ₀ ∈ B₃` and backup trefoil `σ₀³ ∈ B₂`)
positive energy, `κ · 3 log q > 0`. -/
theorem no_kappa_for_index_character (q : ℝ) (hq : 1 < q) :
    ¬ ∃ κ : ℝ, κ * (2 * Real.log q) < 0 ∧ 0 < κ * (3 * Real.log q) := by
  rintro ⟨κ, h1, h2⟩
  have hl : 0 < Real.log q := Real.log_pos hq
  rcases lt_trichotomy κ 0 with hk | hk | hk
  · nlinarith
  · subst hk; simp at h1
  · nlinarith

end QOU.QBeta.LogTraceAdditiveEnergy
