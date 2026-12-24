/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.PoleSets
import Mathlib.Analysis.Meromorphic.Basic

/-!
# The integrand is analytic off its two families of poles

Archimedean step: T3 `analyticAt_integrand`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension

variable {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- Joint analyticity in the parameters and the variable. -/
theorem analyticAt_integrand {b z w : E → ℂ} {A B : ι → E → ℂ} {y₀ : E} (hb0 : 0 < (b y₀).re) (hb : AnalyticAt ℂ b y₀)
    (hz : AnalyticAt ℂ z y₀) (hw : AnalyticAt ℂ w y₀) (hA : ∀ i, AnalyticAt ℂ (A i) y₀) (hB : ∀ i, AnalyticAt ℂ (B i) y₀)
    (h1 : w y₀ ∉ leftPoles (b y₀) fun i => B i y₀) (h2 : w y₀ ∉ rightPoles (b y₀) fun i => A i y₀) :
    AnalyticAt ℂ (fun y => integrand (b y) (z y) (fun i => A i y) (fun i => B i y) (w y)) y₀ := by
  simp only [leftPoles, rightPoles, mem_setOf_eq, not_exists] at h1 h2
  unfold integrand
  refine ((Finset.analyticAt_fun_prod _ fun j _ => ?_).mul (Finset.analyticAt_fun_prod _ fun j _ => ?_)).mul ?_
  · exact AnalyticAt.comp (g := fun p : ℂ × ℂ => extension p.2 p.1) (f := fun y => (w y + B j y, b y))
      (analyticAt_extension' hb0 (h1 j)) ((hw.add (hB j)).prod hb)
  · exact AnalyticAt.comp (g := fun p : ℂ × ℂ => recip p.2 p.1) (f := fun y => (w y + A j y, b y))
      (analyticAt_recip hb0 (h2 j)) ((hw.add (hA j)).prod hb)
  · have h3 : AnalyticAt ℂ (fun y => -(2 * Real.pi * I * z y * w y)) y₀ :=
      ((AnalyticAt.mul (f := fun _ : E => 2 * Real.pi * I) analyticAt_const hz).mul hw).neg
    exact AnalyticAt.comp (g := exp) analyticAt_cexp h3

theorem analyticAt_integrand_left {b z w : ℂ} {A B : ι → ℂ} (hb0 : 0 < b.re) (h1 : w ∉ leftPoles b B)
    (h2 : w ∉ rightPoles b A) : AnalyticAt ℂ (integrand b z A B) w :=
  analyticAt_integrand (b := fun _ => b) (z := fun _ => z) (A := fun i _ => A i) (B := fun i _ => B i) (w := fun w => w)
    hb0 analyticAt_const analyticAt_const analyticAt_id (fun _ => analyticAt_const) (fun _ => analyticAt_const) h1 h2

theorem meromorphicAt_recip {b : ℂ} (hb : 0 < b.re) (w : ℂ) : MeromorphicAt (recip b) w := by
  have h1 : MeromorphicAt (fun w => extension b (b + b⁻¹ - w)) w :=
    MeromorphicAt.comp_analyticAt (f := extension b) (meromorphicAt_extension hb _) (by fun_prop)
  have h2 : AnalyticAt ℂ (gauss b) w := by unfold gauss; fun_prop
  exact h1.div h2.meromorphicAt

theorem meromorphicAt_integrand {b z : ℂ} {A B : ι → ℂ} (hb : 0 < b.re) (w : ℂ) :
    MeromorphicAt (integrand b z A B) w := by
  unfold integrand
  refine ((MeromorphicAt.fun_prod fun j => ?_).mul (MeromorphicAt.fun_prod fun j => ?_)).mul ?_
  · exact MeromorphicAt.comp_analyticAt (f := extension b) (meromorphicAt_extension hb _) (by fun_prop)
  · exact MeromorphicAt.comp_analyticAt (f := recip b) (meromorphicAt_recip hb _) (by fun_prop)
  · exact AnalyticAt.meromorphicAt (by fun_prop)

end Complex.Faddeev
