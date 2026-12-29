import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths.PiecewiseC1Join

/-!
# Paths that move every small set into one place: `gauge_vel_congr`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 gauge_vel_congr
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The speed of a curve depends only on the curve near the time. -/
lemma gauge_vel_congr (ℓ : Gauge I M) {c c' : ℝ → M} {s : ℝ} (h : c =ᶠ[𝓝 s] c') :
    ℓ (c s) (vel c s) = ℓ (c' s) (vel c' s) := by
  have key : ∀ (p q : M) (D : ℝ →L[ℝ] E3), p = q →
      ℓ p (D 1 : TangentSpace I p) = ℓ q (D 1 : TangentSpace I q) := by
    rintro p _ D rfl; rfl
  unfold vel
  rw [h.mfderiv_eq]
  exact key _ _ (mfderiv 𝓘(ℝ, ℝ) I c' s) h.eq_of_nhds

end

end MathlibExt.KhesinClosed
