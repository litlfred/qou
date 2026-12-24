import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.WedgeAtBetaPerpLowerOfObtuse

/-!
# `ObtuseWedgeDegenerate`, step 16 of 18: `gamma_chord_of_notMem_sub`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 gamma_chord_of_notMem_sub
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The `γ`-chord from non-membership in `W_sub`.**  Given the two cone
conditions, `w ∉ W_sub` forces the triangle's `γ`-chord inequality, non-strictly.
The `≤` is sharp: `w` on the chord line lies in neither side, which is why the
decomposition is an a.e. identity and not a set equality. -/
theorem gamma_chord_of_notMem_sub {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π)
    {w : ℝ × ℝ}
    (hlo : 0 < -(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ))
    (hup : -(w.1 * Real.sin (t + 2 * π)) + w.2 * Real.cos (t + 2 * π) < 0)
    (hnot : w ∉ wedgeAt R (t + γ + π) (π - γ)) :
    w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ) ≤ R * Real.cos γ := by
  by_contra hcon
  push_neg at hcon
  refine hnot (mem_wedgeAt_of_halfplanes (R := R) (θ := t + γ + π) (ψ := π - γ)
    (by linarith) (by linarith) ?_ ?_ ?_)
  · -- W_sub's chord is the strict complement of the triangle's γ-chord
    have hc : Real.cos (t + γ + π) = -Real.cos (t + γ) := by
      simp [Real.cos_add]
    have hs : Real.sin (t + γ + π) = -Real.sin (t + γ) := by
      simp [Real.sin_add]
    have hcψ : Real.cos (π - γ) = -Real.cos γ := by simp [Real.cos_pi_sub]
    rw [hc, hs, hcψ]
    linarith
  · rwa [show t + γ + π + (π - γ) = t + 2 * π by ring]
  · rwa [show t + γ + π - (π - γ) = t + 2 * γ by ring]

end QOU.Archimedean.HyperbolicVolume
