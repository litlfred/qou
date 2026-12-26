/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.StateLine.TopStrip

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `analyticAt_integrand`

The state integral along a line, and its analyticity in the parameters.

Archimedean step: T3 `analyticAt_integrand`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open MathlibExt.QPochhammerTheta (qPochInf)

variable {ι : Type*} [Fintype ι]

/-- the state integral over the line `c + ℝ d` -/
noncomputable def stateLine (c d z : ℂ) (A B : ι → ℂ) (τ : ℂ) : ℂ := ∫ s : ℝ, integrand z A B τ (c + s * d) * d

/-- the integrand decays exponentially, uniformly near `u₀` -/
def UnifDecay {P : Type*} [TopologicalSpace P] (c d z : P → ℂ) (A B : P → ι → ℂ) (T : P → ℂ) (u₀ : P) : Prop :=
  ∃ δ > 0, ∃ C, ∀ᶠ u in 𝓝 u₀, ∀ s : ℝ, OffPoles (A u) (B u) (T u) (c u + s * d u) ∧
      ‖integrand (z u) (A u) (B u) (T u) (c u + s * d u)‖ ≤ C * Real.exp (-(δ * |s|))

theorem analyticAt_integrand {z T y : ℂ → ℂ} {A B : ℂ → ι → ℂ} {u : ℂ} (h : T u ∈ slitPlane)
    (ho : OffPoles (A u) (B u) (T u) (y u)) (hz : AnalyticAt ℂ z u) (hT : AnalyticAt ℂ T u) (hy : AnalyticAt ℂ y u)
    (hA' : ∀ i, AnalyticAt ℂ (fun u => A u i) u) (hB : ∀ i, AnalyticAt ℂ (fun u => B u i) u) :
    AnalyticAt ℂ (fun u => integrand (z u) (A u) (B u) (T u) (y u)) u := by
  unfold integrand
  refine AnalyticAt.mul ?_ ((analyticAt_e _).comp_of_eq ((hy.mul hz).div hT (slitPlane_ne_zero h)) rfl)
  refine Finset.analyticAt_fun_prod _ fun i _ => AnalyticAt.mul ?_ ?_
  · exact (analyticAt_faddeevPhi h (ho i).1).comp_of_eq (f := fun u => (y u + A u i, T u)) ((hy.add (hA' i)).prod hT) rfl
  · exact (analyticAt_faddeevRecip h (ho i).2).comp_of_eq (f := fun u => (y u + B u i, T u)) ((hy.add (hB i)).prod hT) rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
