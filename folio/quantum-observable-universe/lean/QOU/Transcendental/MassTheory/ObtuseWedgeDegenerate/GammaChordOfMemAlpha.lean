import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.GammaChordOfNotMemSub

/-!
# `ObtuseWedgeDegenerate`, step 17 of 18: `gamma_chord_of_mem_alpha`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 gamma_chord_of_mem_alpha
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The `γ`-chord for a point of `W_α` outside `W_sub`.**  Both cone
conditions come from `W_α` itself: the lower edge is shared with `W_sub`, and
the upper is `wedgeAt_alpha_perp_upper_of_obtuse`. -/
theorem gamma_chord_of_mem_alpha {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π)
    {w : ℝ × ℝ} (hw : w ∈ wedgeAt R (t + 2 * γ + α) α)
    (hnot : w ∉ wedgeAt R (t + γ + π) (π - γ)) :
    w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ) ≤ R * Real.cos γ := by
  obtain ⟨hα, -⟩ := acute_of_obtuse_third hα0 hβ0 hγ hsum
  have hlo : 0 < -(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ) := by
    have h := wedgeAt_lower hα0 hα w hw
    rwa [show t + 2 * γ + α - α = t + 2 * γ by ring] at h
  exact gamma_chord_of_notMem_sub hα0 hβ0 hγ hsum hlo
    (wedgeAt_alpha_perp_upper_of_obtuse hα0 hβ0 hγ hsum w hw) hnot

end QOU.Archimedean.HyperbolicVolume
