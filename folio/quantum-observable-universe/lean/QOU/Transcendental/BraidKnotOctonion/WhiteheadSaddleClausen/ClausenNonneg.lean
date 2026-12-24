import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.GridPrimGe

/-!
# `WhiteheadSaddleClausen`, step 23 of 28: `clausen_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 clausen_nonneg
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- `clausen ≥ 0` on `[0,π]` (the positive lobe): `clausen(0)=clausen(π)=0`,
    increasing to the max at `π/3`, then decreasing. -/
theorem clausen_nonneg {θ : ℝ} (h0 : 0 ≤ θ) (h2 : θ ≤ π) : 0 ≤ QOU.Knot.clausen θ := by
  have hpi := Real.pi_pos
  have hderiv_nonpos : ∀ t : ℝ, π / 3 ≤ t → t < 2 * π →
      Real.sin (t / 2) ≥ 1 / 2 → deriv QOU.Knot.clausen t ≤ 0 := by
    intro t ht1 ht2 hsin
    rw [(QOU.Knot.hasDerivAt_clausen (by linarith) ht2).deriv]
    exact neg_nonpos_of_nonneg (Real.log_nonneg (by linarith [hsin]))
  have hmono : MonotoneOn QOU.Knot.clausen (Set.Icc 0 (π / 3)) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) QOU.Knot.continuous_clausen.continuousOn ?_ ?_
    · rw [interior_Icc]; intro t ht
      exact (QOU.Knot.hasDerivAt_clausen ht.1 (by linarith [ht.2, hpi])).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      rw [(QOU.Knot.hasDerivAt_clausen ht.1 (by linarith [ht.2, hpi])).deriv]
      have hsnn : (0 : ℝ) ≤ Real.sin (t / 2) :=
        Real.sin_nonneg_of_nonneg_of_le_pi (by linarith [ht.1]) (by linarith [ht.2, hpi])
      refine neg_nonneg.2 (Real.log_nonpos (by linarith [hsnn]) ?_)
      have hsm : Real.sin (t / 2) ≤ 1 / 2 := by
        rw [show (1 : ℝ) / 2 = Real.sin (π / 6) by rw [Real.sin_pi_div_six]]
        exact Real.strictMonoOn_sin.monotoneOn ⟨by linarith [ht.1, ht.2, hpi], by linarith [ht.1, ht.2, hpi]⟩
          ⟨by linarith [hpi], by linarith [hpi]⟩ (by linarith [ht.2])
      linarith [hsm]
  have hanti : AntitoneOn QOU.Knot.clausen (Set.Icc (π / 3) π) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc _ _) QOU.Knot.continuous_clausen.continuousOn ?_ ?_
    · rw [interior_Icc]; intro t ht
      exact (QOU.Knot.hasDerivAt_clausen (by linarith [ht.1, hpi]) (by linarith [ht.2, hpi])).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      refine hderiv_nonpos t (le_of_lt ht.1) (by linarith [ht.2, hpi]) ?_
      have hsm : Real.sin (π / 6) ≤ Real.sin (t / 2) := by
        exact Real.strictMonoOn_sin.monotoneOn ⟨by linarith [hpi], by linarith [hpi]⟩
          ⟨by linarith [ht.1, ht.2, hpi], by linarith [ht.1, ht.2, hpi]⟩ (by linarith [ht.1])
      rw [Real.sin_pi_div_six] at hsm; linarith [hsm]
  rcases le_total θ (π / 3) with hle | hge
  · calc (0 : ℝ) = QOU.Knot.clausen 0 := QOU.Knot.clausen_zero.symm
      _ ≤ QOU.Knot.clausen θ := hmono ⟨le_refl 0, by linarith [hpi]⟩ ⟨h0, hle⟩ h0
  · calc (0 : ℝ) = QOU.Knot.clausen π := QOU.Knot.clausen_pi.symm
      _ ≤ QOU.Knot.clausen θ := hanti ⟨hge, h2⟩ ⟨by linarith [hpi], le_refl π⟩ h2

end QOU.Knot.WhiteheadSaddle
