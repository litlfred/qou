import QOU.Transcendental.QCalculus.GaroufalidisWheelerCocycleExtension.Defs

/-!
# `GaroufalidisWheelerCocycleExtension`, step 2 of 3: `regularAt_act`

One archimedean step per module; the overview is in `GaroufalidisWheelerCocycleExtension.lean`.

Archimedean step: T2 regularAt_act
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerSlash

open Complex
open scoped MatrixGroups


variable {P A ι : Type*} [NormedAddCommGroup P] [NormedSpace ℂ P]

/-- Regularity passes to compositions with the action. -/
theorem regularAt_act {entry : ι → ι → A → ℂ} {good mer : ℂ × P × ℂ → Prop}
    (hgood : ∀ γ x, jfac γ x.2.2 ≠ 0 → good x → good (actPt γ x))
    (hmer : ∀ γ x, jfac γ x.2.2 ≠ 0 → mer x → mer (actPt γ x))
    {F : ℂ × P × ℂ → A} {γ : SL(2, ℤ)} {x : ℂ × P × ℂ} (hj : jfac γ x.2.2 ≠ 0)
    (hF : RegularAt entry good mer F (actPt γ x)) :
    RegularAt entry good mer (fun y => F (actPt γ y)) x := by
  refine ⟨fun h i k => ?_, fun h i k => ?_⟩
  swap
  · -- rescaling `z` preserves meromorphy
    obtain ⟨n, hn⟩ := hF.2 (hmer γ _ hj h) i k
    have hd : AnalyticAt ℂ (fun w : ℂ => w / jfac γ x.2.2) x.1 :=
      analyticAt_id.div analyticAt_const hj
    refine ⟨n, ((analyticAt_const (v := jfac γ x.2.2 ^ n)).smul
      (AnalyticAt.comp (f := fun w : ℂ => w / jfac γ x.2.2) hn hd)).congr
        (Filter.Eventually.of_forall fun w => ?_)⟩
    simp only [smul_eq_mul, Pi.mul_apply, Function.comp_apply]
    rw [← mul_assoc, ← mul_pow, actPt, ← sub_div, mul_div_cancel₀ _ hj]
    rfl
  have aτ : AnalyticAt ℂ (fun y : ℂ × P × ℂ => y.2.2) x := analyticAt_snd.comp analyticAt_snd
  have au : AnalyticAt ℂ (fun y : ℂ × P × ℂ => y.2.1) x := analyticAt_fst.comp analyticAt_snd
  have aj : AnalyticAt ℂ (fun y : ℂ × P × ℂ => jfac γ y.2.2) x :=
    (analyticAt_const.mul aτ).add analyticAt_const
  have an : AnalyticAt ℂ (fun y : ℂ × P × ℂ => nfac γ y.2.2) x :=
    (analyticAt_const.mul aτ).add analyticAt_const
  have h' : AnalyticAt ℂ (actPt (P := P) γ) x :=
    (analyticAt_fst.div aj hj).prod (((aj.inv hj).smul au).prod (an.div aj hj))
  exact AnalyticAt.comp (f := actPt γ) (hF.1 (hgood γ _ hj h) i k) h'

end QOU.QCalculus.GaroufalidisWheelerSlash
