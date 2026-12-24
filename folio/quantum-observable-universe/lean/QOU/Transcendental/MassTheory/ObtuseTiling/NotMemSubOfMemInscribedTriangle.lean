import QOU.Transcendental.MassTheory.ObtuseTiling.VolumeChordLine

/-!
# `ObtuseTiling`, step 2 of 20: `notMem_sub_of_mem_inscribedTriangle`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T1 notMem_sub_of_mem_inscribedTriangle
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **A point of the triangle is never in the subtracted wedge** — and this
direction is STRICT, no null set needed.

`W_sub`'s chord condition is the strict complement of the triangle's `γ`-chord
(see `gamma_chord_of_notMem_sub`), so membership in the triangle refutes it
outright.  This is the cheap half of `T ⊆ RHS`; the other half is the covering
argument, which does need the edge lines. -/
theorem notMem_sub_of_mem_inscribedTriangle {R t α β γ : ℝ}
    {w : ℝ × ℝ} (hw : w ∈ inscribedTriangle R t α β γ) :
    w ∉ wedgeAt R (t + γ + π) (π - γ) := by
  intro hsub
  -- the triangle's γ-chord
  have htri : w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ) < R * Real.cos γ :=
    hw.1.1
  -- W_sub's chord says the opposite, strictly
  have hs := hsub.1
  have hc : Real.cos (t + γ + π) = -Real.cos (t + γ) := by simp [Real.cos_add]
  have hsn : Real.sin (t + γ + π) = -Real.sin (t + γ) := by simp [Real.sin_add]
  have hcψ : Real.cos (π - γ) = -Real.cos γ := by simp [Real.cos_pi_sub]
  rw [hc, hsn, hcψ] at hs
  linarith

end QOU.Archimedean.HyperbolicVolume
