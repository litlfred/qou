import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.Defs

/-!
# `GaroufalidisWheelerFigureEightReduction`, step 6 of 8: `omegaExt_analyticAt`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightReduction.lean`.

Archimedean step: T2 omegaExt_analyticAt
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology
open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

/-- `omegaExt J` is analytic where `J` is. -/
theorem omegaExt_analyticAt {J : ℂ → ℂ → ℂ}
    (hJa : ∀ z τ, τ ∈ slitPlane → AnalyticAt ℂ (fun p : ℂ × ℂ => J p.1 p.2) (z, τ))
    {x : ℂ × ℂ × ℂ} (hτ : x.2.2 ∈ slitPlane) (i k : Fin 2) :
    AnalyticAt ℂ (fun y : ℂ × ℂ × ℂ => omegaExt J y.1 y.2.2 i k) x := by
  have f1 : AnalyticAt ℂ (fun p : ℂ × ℂ × ℂ => p.1) x := analyticAt_fst
  have f2 : AnalyticAt ℂ (fun p : ℂ × ℂ × ℂ => p.2.2) x := analyticAt_snd.comp' analyticAt_snd
  have he : ∀ w, AnalyticAt ℂ e w := fun w => by
    unfold e; exact (analyticAt_const.mul analyticAt_id).cexp
  have hs : AnalyticAt ℂ
      (fun p : ℂ × ℂ × ℂ => (p.1 - (i : ℕ) + (1 - (k : ℕ)) * p.2.2, p.2.2)) x :=
    ((f1.sub analyticAt_const).add (analyticAt_const.mul f2)).prod f2
  exact (((he _).comp' f2).mul (((he _).comp' f1).pow 2)).neg.mul (analyticAt_const.mul
    (AnalyticAt.comp' (f := fun p : ℂ × ℂ × ℂ => (p.1 - (i : ℕ) + (1 - (k : ℕ)) * p.2.2, p.2.2))
      (hJa _ _ hτ) hs))

end QOU.QCalculus.GaroufalidisWheelerFigureEight
