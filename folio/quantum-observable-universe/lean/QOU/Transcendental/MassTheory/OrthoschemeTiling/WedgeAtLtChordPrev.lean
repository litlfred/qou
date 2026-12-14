import QOU.Transcendental.MassTheory.OrthoschemeTiling.WedgeAtLtChordNext

/-!
# `OrthoschemeTiling`, step 5 of 19: `wedgeAt_lt_chord_prev`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T3 wedgeAt_lt_chord_prev
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The wedge fits inside the chord half-plane of its PREVIOUS neighbour** —
the mirror of `wedgeAt_lt_chord_next`, with the same certificate. -/
theorem wedgeAt_lt_chord_prev {R θ ψ ψ' : ℝ}
    (hψ0 : 0 < ψ) (hψ : ψ < π / 2) (hψ'0 : 0 < ψ') (hψ' : ψ' < π / 2) :
    ∀ w ∈ wedgeAt R θ ψ,
      w.1 * Real.cos (θ - ψ - ψ') + w.2 * Real.sin (θ - ψ - ψ') < R * Real.cos ψ' := by
  intro w hw
  have hπ : 0 < π := Real.pi_pos
  have hcψ : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  have hcψ' : 0 < Real.cos ψ' := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ'⟩
  have hs : 0 < Real.sin (ψ + ψ') :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hG₂ : 0 < -(w.1 * Real.sin (θ - ψ)) + w.2 * Real.cos (θ - ψ) :=
    wedgeAt_lower hψ0 hψ w hw
  have hG₃ : 0 < R * Real.cos ψ - (w.1 * Real.cos θ + w.2 * Real.sin θ) := by
    have := hw.1; linarith
  have key :
      Real.cos ψ * (R * Real.cos ψ'
          - (w.1 * Real.cos (θ - ψ - ψ') + w.2 * Real.sin (θ - ψ - ψ')))
        = Real.sin (ψ + ψ') * (-(w.1 * Real.sin (θ - ψ)) + w.2 * Real.cos (θ - ψ))
          + Real.cos ψ' * (R * Real.cos ψ - (w.1 * Real.cos θ + w.2 * Real.sin θ)) := by
    simp only [Real.sin_sub, Real.cos_sub, Real.sin_add]
    linear_combination
      (-(Real.cos ψ') * (w.1 * Real.cos θ + w.2 * Real.sin θ)) * Real.sin_sq_add_cos_sq ψ
  nlinarith [mul_pos hs hG₂, mul_pos hcψ' hG₃]

end QOU.Archimedean.HyperbolicVolume
