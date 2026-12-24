import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.NormPhiLe

/-!
# `TwistFillingNZ`, step 15 of 17: `phi_lipschitz`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 phi_lipschitz
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem phi_lipschitz {x y : ℂ} (hx : ‖x‖ ≤ 1 / 4) (hy : ‖y‖ ≤ 1 / 4) :
    ‖phi y - phi x‖ ≤ 1 / 4 * ‖y - x‖ := by
  set S := Metric.closedBall (0 : ℂ) (1 / 4)
  have hmem : ∀ z, ‖z‖ ≤ 1 / 4 → z ∈ S := fun z hz => by simpa [S] using hz
  refine Convex.norm_image_sub_le_of_norm_hasDerivWithin_le (f' := fun z => I * (sch z - 1))
    (fun z hz => ?_) (fun z hz => ?_) (convex_closedBall 0 _) (hmem x hx) (hmem y hy)
  · have hz' : ‖z‖ ≤ 1 / 4 := by simpa [S] using hz
    have h := hasDerivAt_ell (im_abs_lt_of_norm_le hz')
    have h2 : HasDerivAt phi (I * sch z - I * 1) z := by
      have := ((h.sub_const (I * (Real.pi / 2 : ℝ))).sub ((hasDerivAt_id z).const_mul I))
      exact this
    convert h2.hasDerivWithinAt using 1; ring
  · have hz' : ‖z‖ ≤ 1 / 4 := by simpa [S] using hz
    rw [norm_mul, Complex.norm_I, one_mul]
    have := norm_sch_sub_one_le hz'
    nlinarith [norm_nonneg z]

end QOU.Transcendental.TwistFillingNZ
