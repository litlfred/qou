import QOU.Transcendental.MassTheory.OrthoschemeTiling.MemWedgeAtOfHalfplanes

/-!
# `OrthoschemeTiling`, step 4 of 19: `wedgeAt_lt_chord_next`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T3 wedgeAt_lt_chord_next
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 3. `⊆` — a wedge lies inside its neighbours' chord half-planes -/

/-- **The wedge fits inside the chord half-plane of its NEXT neighbour.**

The identity in the header, item 2.  Note there is no `0 < R` hypothesis: the
wedge's own chord slack `G₃` comes straight from membership, so a degenerate
`R` makes the wedge empty and the statement vacuous rather than false. -/
theorem wedgeAt_lt_chord_next {R θ ψ ψ' : ℝ}
    (hψ0 : 0 < ψ) (hψ : ψ < π / 2) (hψ'0 : 0 < ψ') (hψ' : ψ' < π / 2) :
    ∀ w ∈ wedgeAt R θ ψ,
      w.1 * Real.cos (θ + ψ + ψ') + w.2 * Real.sin (θ + ψ + ψ') < R * Real.cos ψ' := by
  intro w hw
  have hπ : 0 < π := Real.pi_pos
  have hcψ : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  have hcψ' : 0 < Real.cos ψ' := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ'⟩
  have hs : 0 < Real.sin (ψ + ψ') :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hG₂ : 0 < -(-(w.1 * Real.sin (θ + ψ)) + w.2 * Real.cos (θ + ψ)) := by
    have := wedgeAt_upper hψ0 hψ w hw; linarith
  have hG₃ : 0 < R * Real.cos ψ - (w.1 * Real.cos θ + w.2 * Real.sin θ) := by
    have := hw.1; linarith
  have key :
      Real.cos ψ * (R * Real.cos ψ'
          - (w.1 * Real.cos (θ + ψ + ψ') + w.2 * Real.sin (θ + ψ + ψ')))
        = Real.sin (ψ + ψ') * (-(-(w.1 * Real.sin (θ + ψ)) + w.2 * Real.cos (θ + ψ)))
          + Real.cos ψ' * (R * Real.cos ψ - (w.1 * Real.cos θ + w.2 * Real.sin θ)) := by
    simp only [Real.sin_add, Real.cos_add]
    linear_combination
      (-(Real.cos ψ') * (w.1 * Real.cos θ + w.2 * Real.sin θ)) * Real.sin_sq_add_cos_sq ψ
  nlinarith [mul_pos hs hG₂, mul_pos hcψ' hG₃]

end QOU.Archimedean.HyperbolicVolume
