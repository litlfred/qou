/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SimplePoles.AdmUpper

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `SimplePole.step`

Simple poles and their residues.

Archimedean step: T3 `SimplePole.step`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- `f` has at `a` at most a simple pole, with residue `r` -/
def SimplePole (f : ℂ → ℂ) (a r : ℂ) : Prop := ∃ U : ℂ → ℂ, AnalyticAt ℂ U a ∧ U a = r ∧ ∀ᶠ y in 𝓝[≠] a, f y = U y / (y - a)

theorem SimplePole.step {f G : ℂ → ℂ} {a r v : ℂ} (h : SimplePole f a r) (hG : AnalyticAt ℂ G a) (hf : ∀ᶠ y in 𝓝[≠] a, f (y + v) = G y * f y) :
    SimplePole f (a + v) (G a * r) := by
  obtain ⟨U, hU, rfl, hu⟩ := h
  refine ⟨fun y => G (y - v) * U (y - v), ?_, by simp, ?_⟩
  · have h1 : AnalyticAt ℂ (fun y : ℂ => y - v) (a + v) := analyticAt_id.sub analyticAt_const
    exact (hG.mul hU).comp_of_eq h1 (by simp)
  · have ht : Tendsto (fun y : ℂ => y - v) (𝓝[≠] (a + v)) (𝓝[≠] a) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have : ContinuousAt (fun y : ℂ => y - v) (a + v) := by fun_prop
        have := this.tendsto; simp only [add_sub_cancel_right] at this
        exact this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with y hy hy'
        exact hy (by simp only [mem_singleton_iff] at hy' ⊢; rw [← hy']; ring)
    filter_upwards [ht.eventually hf, ht.eventually hu] with y h1 h2
    rw [sub_add_cancel] at h1
    rw [h1, h2, sub_sub, add_comm v a]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
