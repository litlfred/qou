import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.BendNe
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.CharMapEq
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.ContDiffBend
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.DegIntBendZero
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.DegIntCongr
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.DegIntRot
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.DegIntUnitV
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.NrmRot
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.StereoInj

/-!
# The degrees of the characteristic map of a three-component link: `degInt_charMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `degInt_charMap`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The degree of the characteristic map on a coordinate torus is the linking number, in the projection from the fixed point. -/
lemma degInt_charMap {b c : ℝ} {η ζ : ℝ → S3} (hη : S3.ClosedCurve b η) (hζ : S3.ClosedCurve c ζ)
    (hd : ∀ t ∈ Icc 0 b, ∀ u ∈ Icc 0 c, η t ≠ ζ u) {p : S3} (h1 : ∀ t ∈ Icc 0 b, η t ≠ p) (h2 : ∀ u ∈ Icc 0 c, ζ u ≠ p) :
    degInt b c (fun t u => charMap p (η t) (ζ u)) = link p b c η ζ := by
  have hA := hη.stereo h1
  have hB := hζ.stereo h2
  have hx : TorusLoop b fun t => stereo p (η t) := ⟨hA.nonneg, hA.cont, hA.closed, hA.ex⟩
  have hy : TorusLoop c fun u => stereo p (ζ u) := ⟨hB.nonneg, hB.cont, hB.closed, hB.ex⟩
  have hne : ∀ t ∈ Icc 0 b, ∀ u ∈ Icc 0 c, stereo p (η t) ≠ stereo p (ζ u) := fun t ht u hu e =>
    hd t ht u hu (stereo_inj (h1 t ht) (h2 u hu) e)
  obtain ⟨B, hr⟩ := ae_rect_reg hx hy
  have hdiff : ∀ᵐ q ∂rectMeas b c, DifferentiableAt ℝ (fun t => bendMap (1, stereo p (η t), stereo p (ζ q.2))) q.1 ∧
      DifferentiableAt ℝ (fun u => bendMap (1, stereo p (η q.1), stereo p (ζ u))) q.2 := by
    filter_upwards [hr] with q hq
    have hb := contDiff_bend.differentiable (by norm_num) (1, stereo p (η q.1), stereo p (ζ q.2))
    exact ⟨DifferentiableAt.comp (g := bendMap) q.1 hb
        ((differentiableAt_const _).prodMk (hq.1.1.differentiableAt.prodMk (differentiableAt_const _))),
      DifferentiableAt.comp (g := bendMap) q.2 hb
        ((differentiableAt_const _).prodMk ((differentiableAt_const _).prodMk hq.1.2.differentiableAt))⟩
  have hbne : ∀ᵐ q ∂rectMeas b c, rotL p (bendMap (1, stereo p (η q.1), stereo p (ζ q.2))) ≠ 0 := by
    filter_upwards [ae_rect b c] with q hq e
    refine nrm_ne (bend_ne 1 (hne _ hq.1 _ hq.2)) ?_
    rw [← nrm_rot p, e, nrm]; simp
  calc degInt b c (fun t u => charMap p (η t) (ζ u))
      = degInt b c fun t u => unitV (rotL p (bendMap (1, stereo p (η t), stereo p (ζ u)))) :=
        degInt_congr fun t ht u hu => charMap_eq (h1 t ht) (h2 u hu)
    _ = degInt b c fun t u => rotL p (bendMap (1, stereo p (η t), stereo p (ζ u))) := by
        refine degInt_unitV ?_
        filter_upwards [hdiff, hbne] with q h3 h4
        exact ⟨h4, (rotL p).differentiableAt.comp q.1 h3.1, (rotL p).differentiableAt.comp q.2 h3.2⟩
    _ = -degInt b c fun t u => bendMap (1, stereo p (η t), stereo p (ζ u)) := degInt_rot p hdiff
    _ = -degInt b c fun t u => bendMap (0, stereo p (η t), stereo p (ζ u)) := by
        rw [degInt_homotopy hx hy contDiff_bend fun τ _ t ht u hu => bend_ne τ (hne t ht u hu)]
    _ = link p b c η ζ := by rw [degInt_bend_zero hx hy, neg_neg]; rfl

end QOU.TripleLinking
