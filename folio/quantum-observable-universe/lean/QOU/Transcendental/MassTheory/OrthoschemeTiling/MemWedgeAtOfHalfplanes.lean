import QOU.Transcendental.MassTheory.OrthoschemeTiling.PerpSubExpand

/-!
# `OrthoschemeTiling`, step 3 of 19: `mem_wedgeAt_of_halfplanes`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T3 mem_wedgeAt_of_halfplanes
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 2. The wedge is exactly three half-planes

`wedgeAt_upper` / `wedgeAt_lower` are the forward direction.  This is the
converse, and it is what lets the covering argument put a point back INTO a
wedge from linear inequalities alone. -/

/-- **The converse of `wedgeAt_upper` / `wedgeAt_lower`.**

Being strictly inside the chord half-plane and strictly on the correct side of
each of the two edge lines puts a point in the wedge.  Together with
`wedgeAt_upper` / `wedgeAt_lower` this says the wedge IS the intersection of
those three half-planes. -/
theorem mem_wedgeAt_of_halfplanes {R θ ψ : ℝ} (hψ0 : 0 < ψ) (hψ : ψ < π / 2)
    {w : ℝ × ℝ}
    (hchord : w.1 * Real.cos θ + w.2 * Real.sin θ < R * Real.cos ψ)
    (hup : -(w.1 * Real.sin (θ + ψ)) + w.2 * Real.cos (θ + ψ) < 0)
    (hlo : 0 < -(w.1 * Real.sin (θ - ψ)) + w.2 * Real.cos (θ - ψ)) :
    w ∈ wedgeAt R θ ψ := by
  have hπ : 0 < π := Real.pi_pos
  have hcos : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  rw [perp_add_expand] at hup
  rw [perp_sub_expand] at hlo
  set p := w.1 * Real.cos θ + w.2 * Real.sin θ with hp
  set q := -(w.1 * Real.sin θ) + w.2 * Real.cos θ with hq
  -- `hup` : q cos ψ < p sin ψ ;  `hlo` : −q cos ψ < p sin ψ
  refine ⟨hchord, ?_⟩
  rw [Real.tan_eq_sin_div_cos,
    show p * (Real.sin ψ / Real.cos ψ) = p * Real.sin ψ / Real.cos ψ by ring, abs_lt]
  refine ⟨?_, ?_⟩
  · rw [neg_lt, lt_div_iff₀ hcos]; linarith
  · rw [lt_div_iff₀ hcos]; linarith

end QOU.Archimedean.HyperbolicVolume
