import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.PiecewiseC1Cseg

/-!
# Cones over spread points: `vel_cseg`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 vel_cseg
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The velocity of a segment of a chart. -/
lemma vel_cseg {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (p q : R3) (t : ℝ) :
    vel (I := I) (cseg k p q) t =
      mfderiv 𝓘(ℝ, R3) I k.symm (p + t • (q - p)) (q - p) := by
  have h1 : HasFDerivAt (fun t : ℝ => p + t • (q - p)) ((1 : ℝ →L[ℝ] ℝ).smulRight (q - p)) t := by
    simpa using (((hasDerivAt_id t).smul_const (q - p)).const_add p).hasFDerivAt
  have h2 := (hk.mdiff_symm (p + t • (q - p))).hasMFDerivAt.comp t h1.hasMFDerivAt
  unfold vel
  change mfderiv 𝓘(ℝ, ℝ) I (k.symm ∘ fun t => p + t • (q - p)) t (1 : ℝ) = _
  rw [h2.mfderiv]
  change mfderiv 𝓘(ℝ, R3) I k.symm (p + t • (q - p)) ((1 : ℝ) • (q - p)) = _
  rw [one_smul]

end

end

end MathlibExt.KhesinClosed
