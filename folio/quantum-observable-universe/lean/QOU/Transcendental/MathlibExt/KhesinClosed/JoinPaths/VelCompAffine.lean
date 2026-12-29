import QOU.Transcendental.MathlibExt.KhesinClosed.ChartTranslation
import MathlibExt.CurvePieces.Joined

/-!
# Paths that move every small set into one place: `vel_comp_affine`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 vel_comp_affine
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The velocity of a path that is run through at another speed. -/
lemma vel_comp_affine {c : ℝ → M} {k d s : ℝ}
    (h : MDifferentiableAt 𝓘(ℝ, ℝ) I c (k * s + d)) :
    vel (I := I) (fun s => c (k * s + d)) s = k • vel (I := I) c (k * s + d) := by
  have h1 : HasFDerivAt (fun s : ℝ => k * s + d) ((1 : ℝ →L[ℝ] ℝ).smulRight k) s := by
    have := ((hasDerivAt_id s).const_mul k).add_const d
    refine this.hasFDerivAt.congr_fderiv ?_
    ext
    simp
  have h2 := (h.hasMFDerivAt.comp s h1.hasMFDerivAt).mfderiv
  change (mfderiv 𝓘(ℝ, ℝ) I (c ∘ fun s => k * s + d) s) (1 : ℝ) = _
  rw [h2]
  change mfderiv 𝓘(ℝ, ℝ) I c (k * s + d) ((1 : ℝ) • k) = k • mfderiv 𝓘(ℝ, ℝ) I c (k * s + d) (1 : ℝ)
  exact ((mfderiv 𝓘(ℝ, ℝ) I c (k * s + d)).map_smul (1 : ℝ) k).trans
    ((one_smul ℝ _).trans ((congrArg (mfderiv 𝓘(ℝ, ℝ) I c (k * s + d)) (show k = k • (1 : ℝ) by simp)).trans
      ((mfderiv 𝓘(ℝ, ℝ) I c (k * s + d)).map_smul k (1 : ℝ))))

end

end MathlibExt.KhesinClosed
