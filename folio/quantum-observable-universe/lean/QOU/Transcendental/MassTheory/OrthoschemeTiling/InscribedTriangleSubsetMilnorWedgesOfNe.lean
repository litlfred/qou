import QOU.Transcendental.MassTheory.OrthoschemeTiling.PerpSignRelation

/-!
# `OrthoschemeTiling`, step 14 of 19: `inscribedTriangle_subset_milnorWedges_of_ne`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T3 inscribedTriangle_subset_milnorWedges_of_ne
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The covering.**

A point of the triangle that is off all three edge lines lies in one of the
three wedges.  The case split is on the signs of the three edge functionals;
`perp_sign_relation` kills the all-positive and all-negative branches, and each
of the six survivors is one application of `mem_wedgeAt_of_halfplanes`. -/
theorem inscribedTriangle_subset_milnorWedges_of_ne {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < π / 2) (hβ : β < π / 2) (hγ : γ < π / 2) (hsum : α + β + γ = π)
    {w : ℝ × ℝ} (hw : w ∈ inscribedTriangle R t α β γ)
    (hx : -(w.1 * Real.sin t) + w.2 * Real.cos t ≠ 0)
    (hy : -(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ) ≠ 0)
    (hz : -(w.1 * Real.sin (t + (2 * γ + 2 * α)))
            + w.2 * Real.cos (t + (2 * γ + 2 * α)) ≠ 0) :
    w ∈ milnorWedges R t α β γ := by
  obtain ⟨⟨h₁, h₂⟩, h₃⟩ := hw
  have hπ : 0 < π := Real.pi_pos
  have s2α : 0 < Real.sin (2 * α) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have s2β : 0 < Real.sin (2 * β) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have s2γ : 0 < Real.sin (2 * γ) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hrel := perp_sign_relation (t := t) (α := α) (β := β) (γ := γ) hsum w
  -- the three sector tests, named
  set x := -(w.1 * Real.sin t) + w.2 * Real.cos t with hxdef
  set y := -(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ) with hydef
  set z := -(w.1 * Real.sin (t + (2 * γ + 2 * α)))
              + w.2 * Real.cos (t + (2 * γ + 2 * α)) with hzdef
  -- membership in each wedge, from three half-planes
  have mem₁ : 0 < x → y < 0 → w ∈ wedgeAt R (t + γ) γ := by
    intro hxp hyn
    refine mem_wedgeAt_of_halfplanes hγ0 hγ h₁ ?_ ?_
    · rw [show t + γ + γ = t + 2 * γ by ring]; exact hyn
    · rw [show t + γ - γ = t by ring]; exact hxp
  have mem₂ : 0 < y → z < 0 → w ∈ wedgeAt R (t + 2 * γ + α) α := by
    intro hyp hzn
    refine mem_wedgeAt_of_halfplanes hα0 hα h₂ ?_ ?_
    · rw [show t + 2 * γ + α + α = t + (2 * γ + 2 * α) by ring]; exact hzn
    · rw [show t + 2 * γ + α - α = t + 2 * γ by ring]; exact hyp
  have mem₃ : 0 < z → x < 0 → w ∈ wedgeAt R (t + 2 * γ + 2 * α + β) β := by
    intro hzp hxn
    refine mem_wedgeAt_of_halfplanes hβ0 hβ h₃ ?_ ?_
    · rw [show t + 2 * γ + 2 * α + β + β = t + 2 * π by linarith,
        Real.sin_add_two_pi, Real.cos_add_two_pi]
      exact hxn
    · rw [show t + 2 * γ + 2 * α + β - β = t + (2 * γ + 2 * α) by ring]; exact hzp
  rcases hx.lt_or_gt with hxs | hxs
  · -- x < 0
    rcases hz.lt_or_gt with hzs | hzs
    · rcases hy.lt_or_gt with hys | hys
      · exact absurd hrel (by nlinarith)
      · exact Or.inl (Or.inr (mem₂ hys hzs))
    · exact Or.inr (mem₃ hzs hxs)
  · -- 0 < x
    rcases hy.lt_or_gt with hys | hys
    · exact Or.inl (Or.inl (mem₁ hxs hys))
    · rcases hz.lt_or_gt with hzs | hzs
      · exact Or.inl (Or.inr (mem₂ hys hzs))
      · exact absurd hrel (by nlinarith)

end QOU.Archimedean.HyperbolicVolume
