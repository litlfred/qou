import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.StateEqResidueSeries
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.ResidueSeriesStep
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Complex.Convex

/-!
# The second-order equation at `ζ = 0`

One step of the chain in `FigureEightResurgence.lean`.

The equation is known where the state integral is the residue series. Both sides are analytic in `b`.

Archimedean step: T3 state_step
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The three values at `ζ = 0, ±1/b`.** -/
theorem state_step {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℂ} (hb : 0 < b.re) :
    G b⁻¹ b + G (-b⁻¹) b = G 0 b := by
  let S : Set ℂ := {b | 0 < b.re}
  have cS : IsPreconnected S := (convex_halfSpace_re_gt 0).isPreconnected
  have nz : ∀ b ∈ S, b ≠ 0 := fun b hb h => by
    have h1 : 0 < b.re := hb
    rw [h] at h1; simp at h1
  have aG : ∀ f : ℂ → ℂ, (∀ b ∈ S, AnalyticAt ℂ f b) → AnalyticOnNhd ℂ (fun b => G (f b) b) S := fun f hf b hb =>
    AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun b : ℂ => (f b, b)) (hG.ana _ _ hb)
      ((hf b hb).prod analyticAt_id)
  have ai : ∀ b ∈ S, AnalyticAt ℂ (fun b : ℂ => b⁻¹) b := fun b hb => analyticAt_inv (nz b hb)
  have m : (1 + I : ℂ) ∈ S := by simp [S]
  refine AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq ((aG _ ai).add (aG _ fun b hb => (ai b hb).neg))
    (aG (fun _ => 0) fun b _ => analyticAt_const) cS m ?_ hb
  have o : ∀ᶠ b : ℂ in 𝓝 (1 + I), 0 < b.re ∧ 0 < b.im :=
    (continuous_re.continuousAt.eventually (lt_mem_nhds (by simp))).and
      (continuous_im.continuousAt.eventually (lt_mem_nhds (by simp)))
  filter_upwards [o] with b hb
  have := residueSeries_step hb.1 hb.2 (Or.inr rfl) 0
  change G b⁻¹ b + G (-b⁻¹) b = G 0 b
  rw [state_eq_residueSeries hG.ana hG.eq hb.1 hb.2, state_eq_residueSeries hG.ana hG.eq hb.1 hb.2,
    state_eq_residueSeries hG.ana hG.eq hb.1 hb.2]
  rw [zero_add, zero_sub, mul_zero, zero_mul, neg_zero, exp_zero] at this
  rw [this]; ring

end QOU.QCalculus.FigureEightResurgence
