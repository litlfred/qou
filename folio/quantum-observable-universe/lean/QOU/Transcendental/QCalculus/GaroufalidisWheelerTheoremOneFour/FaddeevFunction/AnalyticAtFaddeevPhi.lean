/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevFunction.SbNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `analyticAt_faddeevPhi`

Faddeev's quantum dilogarithm in the variables `y`, `τ`, with quasi-periods `1` and `τ`.

Archimedean step: T3 `analyticAt_faddeevPhi`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem analyticAt_faddeevPhi {τ y : ℂ} (h : τ ∈ slitPlane) (hy : ¬ LatCone τ (-y)) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (y, τ) := by
  have hb := sqrtBranch_re_pos h
  have hb0 := sb_ne h
  have ha : AnalyticAt ℂ sqrtBranch τ := analyticAt_id.cpow analyticAt_const h
  have h2 : AnalyticAt ℂ (fun p : ℂ × ℂ => sqrtBranch p.2) (y, τ) := ha.comp_of_eq analyticAt_snd rfl
  have h3 : AnalyticAt ℂ (fun p : ℂ × ℂ => ((p.1 / sqrtBranch p.2, sqrtBranch p.2) : ℂ × ℂ)) (y, τ) :=
    (analyticAt_fst.div h2 hb0).prod h2
  have h4 := analyticAt_extension (w := y / sqrtBranch τ) hb (fun m n h => hy ⟨m, n, by
    rw [div_mul_cancel₀ _ hb0, sqrtBranch_mul_self] at h; rw [h]; ring⟩)
  exact h4.comp_of_eq h3 rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
