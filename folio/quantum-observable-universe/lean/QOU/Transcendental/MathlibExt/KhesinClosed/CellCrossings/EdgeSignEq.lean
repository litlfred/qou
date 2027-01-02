import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.KhesinClosed.CellCrossings.MCrossUnique

/-!
# The boundary of a small cell and a disc: `edgeSign_eq`

One step towards `windingNo_cell`; see `CellCrossings.lean`.

Archimedean step: T2 edgeSign_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The sign of a crossing, in the chart. -/
lemma edgeSign_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {μ : ThreeForm I M}
    {σ : SignType} (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ) {G : ℂ → M} {e : ℝ → M}
    {w : ℂ} {t : ℝ} (hG : MDifferentiableAt 𝓘(ℝ, ℂ) I G w) (he : MDifferentiableAt 𝓘(ℝ, ℝ) I e t)
    (h : G w = e t) (hx : G w ∈ k.source) :
    edgeSign μ G e w t = chartSign k G (fun s => k (e s)) w t * σ := by
  have hG' : ∀ v : ℂ, mfderiv I 𝓘(ℝ, R3) k (G w) (mfderiv 𝓘(ℝ, ℂ) I G w v) =
      fderiv ℝ (fun z => k (G z)) w v := fun v => by
    have h1 := mfderiv_comp w (hk.mdiff hx) hG
    have h2 := congrArg (fun T => T v) h1
    rw [← mfderiv_eq_fderiv_model]
    exact h2.symm
  have key : ∀ y (hy : y = e t) (hyk : y ∈ k.source),
      (mfderiv I 𝓘(ℝ, R3) k y : KhesinCorrected.E3 →L[ℝ] R3) (vel (I := I) e t) =
        deriv (fun s => k (e s)) t := by
    rintro y rfl hyk
    have h1 := mfderiv_comp t (hk.mdiff hyk) he
    have h2 := congrArg (fun T => T (1 : ℝ)) h1
    have h3 : deriv (fun s => k (e s)) t = fderiv ℝ (fun s => k (e s)) t 1 := rfl
    rw [h3, ← mfderiv_eq_fderiv_model]
    exact h2.symm
  have h3 := form_eq hk μ hx (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ)) (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I)
    (vel (I := I) e t : KhesinCorrected.E3)
  rw [hG', hG'] at h3
  have h4 : triple μ (G w) (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ)) (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I)
      (vel (I := I) e t) = det3 (fderiv ℝ (fun z => k (G z)) w 1)
        (fderiv ℝ (fun z => k (G z)) w Complex.I) (deriv (fun s => k (e s)) t) *
          chartDensity μ k (k (G w)) := by
    rw [← key _ h hx]
    exact h3
  rw [edgeSign, h4, sign_mul, hσ, chartSign]

end MathlibExt.KhesinClosed
