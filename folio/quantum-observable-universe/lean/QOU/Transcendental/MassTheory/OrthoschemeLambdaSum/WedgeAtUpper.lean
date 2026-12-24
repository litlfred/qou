import QOU.Transcendental.MassTheory.OrthoschemeLambdaSum.InnerPerpRotL

/-!
# `OrthoschemeLambdaSum`, step 2 of 7: `wedgeAt_upper`

Split from `QOU.Transcendental.MassTheory.OrthoschemeLambdaSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeLambdaSum.lean`.

Archimedean step: T3 wedgeAt_upper
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The wedge lies strictly below its upper edge**: the line through the
origin in direction `θ + ψ`. -/
theorem wedgeAt_upper {R θ ψ : ℝ} (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    ∀ w ∈ wedgeAt R θ ψ,
      -(w.1 * Real.sin (θ + ψ)) + w.2 * Real.cos (θ + ψ) < 0 := by
  intro w hw
  rw [wedgeAt_eq_image] at hw
  obtain ⟨v, hv, rfl⟩ := hw
  rw [inner_perp_rotL]
  have hπ : 0 < π := Real.pi_pos
  have hcos : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  have hx : 0 < v.1 := wedge_fst_pos hψ0 hψ hv
  have habs : |v.2| < v.1 * Real.tan ψ := hv.2
  rw [Real.tan_eq_sin_div_cos,
    show v.1 * (Real.sin ψ / Real.cos ψ) = v.1 * Real.sin ψ / Real.cos ψ by ring,
    lt_div_iff₀ hcos] at habs
  have := mul_le_mul_of_nonneg_right (le_abs_self v.2) hcos.le
  linarith

end QOU.Archimedean.HyperbolicVolume
