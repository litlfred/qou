import QOU.Transcendental.MassTheory.ObtuseTiling.PerpSecondPosOfObtuse

/-!
# `ObtuseTiling`, step 7 of 20: `inscribedTriangle_subset_obtuseWedges_of_ne`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 inscribedTriangle_subset_obtuseWedges_of_ne
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **THE OBTUSE COVERING.**  A point of the triangle off the single edge line
`perp_{t+2γ+2α} = 0` lies in `W_α` or in `W_β`.

Both cone bounds are already established, so the case split is on that one
functional and each branch is one application of `mem_wedgeAt_of_halfplanes`
(available because `α` and `β` are acute — which is what `γ` obtuse buys).

Compare the acute statement, which needs all THREE edge functionals nonzero. -/
theorem inscribedTriangle_subset_obtuseWedges_of_ne {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 ≤ γ)
    (hsum : α + β + γ = π) {w : ℝ × ℝ} (hw : w ∈ inscribedTriangle R t α β γ)
    (hz : -(w.1 * Real.sin (t + (2 * γ + 2 * α)))
            + w.2 * Real.cos (t + (2 * γ + 2 * α)) ≠ 0) :
    w ∈ wedgeAt R (t + 2 * γ + α) α ∪ wedgeAt R (t + 2 * γ + 2 * α + β) β := by
  -- `α, β < π/2` needs only `γ ≥ π/2`, so it is derived here rather than via
  -- `acute_of_obtuse_third`, whose hypothesis is strict.
  have hα : α < π / 2 := by linarith
  have hβ : β < π / 2 := by linarith
  have hπ : 0 < π := Real.pi_pos
  have hx := perp_start_neg_of_obtuse hα0 hβ0 hγ hsum hw
  have hy := perp_second_pos_of_obtuse hα0 hβ0 hγ hsum hw
  obtain ⟨⟨-, h₂⟩, h₃⟩ := hw
  rcases hz.lt_or_gt with hzs | hzs
  · -- `perp_{t+2γ+2α} < 0`: the point is in `W_α`
    refine Or.inl (mem_wedgeAt_of_halfplanes hα0 hα h₂ ?_ ?_)
    · rw [show t + 2 * γ + α + α = t + (2 * γ + 2 * α) by ring]; exact hzs
    · rw [show t + 2 * γ + α - α = t + 2 * γ by ring]; exact hy
  · -- `perp_{t+2γ+2α} > 0`: the point is in `W_β`
    refine Or.inr (mem_wedgeAt_of_halfplanes hβ0 hβ h₃ ?_ ?_)
    · rw [show t + 2 * γ + 2 * α + β + β = t + 2 * π by linarith,
        Real.sin_add_two_pi, Real.cos_add_two_pi]
      exact hx
    · rw [show t + 2 * γ + 2 * α + β - β = t + (2 * γ + 2 * α) by ring]; exact hzs

end QOU.Archimedean.HyperbolicVolume
