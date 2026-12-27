import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.TaylorLe

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `mem_uIcc_of_sq`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 mem_uIcc_of_sq
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct

/-- A time with the same sign and a smaller size lies between `0` and the other time. -/
lemma mem_uIcc_of_sq {σ τ : ℝ} (h : τ ^ 2 ≤ σ * τ) : τ ∈ uIcc 0 σ := by
  rw [mem_uIcc]
  rcases lt_trichotomy τ 0 with h0 | h0 | h0
  · right; exact ⟨by nlinarith, h0.le⟩
  · rw [h0]; exact (le_total 0 σ).imp (fun h => ⟨le_rfl, h⟩) fun h => ⟨h, le_rfl⟩
  · left; exact ⟨h0.le, by nlinarith⟩

end MathlibExt.KhesinClosed
