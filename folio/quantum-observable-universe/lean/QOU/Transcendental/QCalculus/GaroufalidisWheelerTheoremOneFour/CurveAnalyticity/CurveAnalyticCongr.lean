/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.OsgoodLemma.DifferentiableAtIntegralOfDominated
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.CauchyIntegral

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `CurveAnalytic.congr`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `CurveAnalytic.congr`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

/-- `f` is continuous at `y` and differentiable along every analytic curve through `y` -/
def CurveAnalytic (f : E → ℂ) (y : E) : Prop :=
  ContinuousAt f y ∧ ∀ (u : ℂ → E) (s : ℂ), AnalyticAt ℂ u s → u s = y → DifferentiableAt ℂ (fun s => f (u s)) s

/-- analyticity in several variables, in the form continuity and analyticity along curves -/
def MultiAnalytic (f : E → ℂ) (x : E) : Prop := ∀ᶠ y in 𝓝 x, CurveAnalytic f y

variable {f g : E → ℂ} {x : E}

theorem CurveAnalytic.congr (h : CurveAnalytic f x) (e : g =ᶠ[𝓝 x] f) : CurveAnalytic g x :=
  ⟨h.1.congr e.symm, fun u s hu hs => (h.2 u s hu hs).congr_of_eventuallyEq
    ((show Tendsto u (𝓝 s) (𝓝 x) from hs ▸ hu.continuousAt).eventually e)⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
