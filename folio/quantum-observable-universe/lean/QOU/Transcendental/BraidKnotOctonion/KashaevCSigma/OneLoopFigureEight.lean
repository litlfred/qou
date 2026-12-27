import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.OneLoopVolumeConjecture

/-!
# `prop:figure-eight-one-loop-asymptotics`: the three statements, bundled

Collects `CuspedSolution.four_mul_oneLoop_sq_of_fig` (`4 τ² = -3`, any commutative ring in which `2`
is invertible), `norm_oneLoop_figureEight` (`|τ| = |cot (5π/6)| / 2`) and `tendsto_kashaev_oneLoop`
(the leading constant of the Kashaev invariant is `(2 |τ|)^{-1/2}`). No new archimedean step.
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology OneLoop OneLoopTorsion

/-- **`prop:figure-eight-one-loop-asymptotics`**, items 1–3. -/
-- Ref: [leitner2026] prop:figure-eight-one-loop-asymptotics
theorem figureEight_oneLoop_asymptotics :
    (∀ {A : Type*} [CommRing A] [Invertible (2 : A)] {w : Aˣ} (hw : (w : A) * w - w + 1 = 0)
      {S : CuspedSolution A}, Relation.EqvGen CuspedSolution.Move (figSolution hw) S →
      ∀ c : Choice S.tri, c.loop = S.loop → 4 * oneLoop S.tri S.shape c ^ 2 = -3) ∧
    ∀ {w : ℂˣ} (hw : (w : ℂ) * w - w + 1 = 0) {S : CuspedSolution ℂ},
      Relation.EqvGen CuspedSolution.Move (figSolution hw) S → ∀ c : Choice S.tri, c.loop = S.loop →
      ‖oneLoop S.tri S.shape c‖ = |cos (5 * π / 6) / sin (5 * π / 6)| / 2 ∧
      Tendsto (fun N : ℕ => kashaev N / ((N : ℝ) * √N * exp ((N : ℝ) * VOL_4_1 / (2 * π))))
        atTop (𝓝 (√(2 * ‖oneLoop S.tri S.shape c‖))⁻¹) :=
  ⟨fun hw _ h c hc => CuspedSolution.four_mul_oneLoop_sq_of_fig hw h c hc,
    fun hw _ h c hc => ⟨norm_oneLoop_figureEight hw h c hc, tendsto_kashaev_oneLoop hw h c hc⟩⟩

end QOU.Knot.FigureEightVolume
