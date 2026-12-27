import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.PiecewiseC1Const

/-!
# Crossing numbers and winding numbers add up over edges: `edgeSign_congr`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 edgeSign_congr
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section cross

variable {μ : ThreeForm I M} {G : ℂ → M} {e e' : ℝ → M} {X X' Y : Finset (ℂ × ℝ)}

lemma edgeSign_congr {t : ℝ} (h : e' =ᶠ[𝓝 t] e) (w : ℂ) :
    edgeSign μ G e' w t = edgeSign μ G e w t := by
  have h1 : (vel (I := I) e' t : KhesinCorrected.E3) = vel (I := I) e t := by
    unfold vel
    rw [h.mfderiv_eq]
    rfl
  exact congrArg (fun v => SignType.sign (triple μ (G w) (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ))
    (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I) v)) h1

end cross

end MathlibExt.KhesinClosed
