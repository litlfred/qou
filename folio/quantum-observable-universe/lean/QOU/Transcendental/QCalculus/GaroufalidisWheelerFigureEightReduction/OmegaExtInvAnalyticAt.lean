import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.OmegaExtAnalyticAt

/-!
# `GaroufalidisWheelerFigureEightReduction`, step 7 of 8: `omegaExtInv_analyticAt`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightReduction.lean`.

Archimedean step: T2 omegaExtInv_analyticAt
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology
open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

/-- So is its inverse: the determinant is elementary and has no zeros. -/
theorem omegaExtInv_analyticAt {J : ℂ → ℂ → ℂ}
    (hJa : ∀ z τ, τ ∈ slitPlane → AnalyticAt ℂ (fun p : ℂ × ℂ => J p.1 p.2) (z, τ))
    {x : ℂ × ℂ × ℂ} (hτ : x.2.2 ∈ slitPlane) (i k : Fin 2) :
    AnalyticAt ℂ (fun y : ℂ × ℂ × ℂ => omegaExtInv J y.1 y.2.2 i k) x := by
  have f1 : AnalyticAt ℂ (fun p : ℂ × ℂ × ℂ => p.1) x := analyticAt_fst
  have f2 : AnalyticAt ℂ (fun p : ℂ × ℂ × ℂ => p.2.2) x := analyticAt_snd.comp' analyticAt_snd
  have he : ∀ w, AnalyticAt ℂ e w := fun w => by
    unfold e; exact (analyticAt_const.mul analyticAt_id).cexp
  have h0 := slitPlane_ne_zero hτ
  have g1 := (he _).comp' (analyticAt_const (v := (-1 : ℂ)) |>.div f2 h0)
  have g2 := (he _).comp' (f1.div f2 h0)
  have hd : AnalyticAt ℂ (fun y : ℂ × ℂ × ℂ => detOmegaS y.1 y.2.2) x :=
    (((f2.inv h0).mul (g1.inv (e_ne_zero _))).mul ((g2.inv (e_ne_zero _)).pow 2)).mul
      (((he _).comp' f2).mul (((he _).comp' f1).pow 2))
  have hne : detOmegaS x.1 x.2.2 ≠ 0 := by simp [detOmegaS, h0, e_ne_zero]
  exact (hd.inv hne).mul (analyticAt_const.mul (omegaExt_analyticAt hJa hτ _ _))

end QOU.QCalculus.GaroufalidisWheelerFigureEight
