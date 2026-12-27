import QOU.Transcendental.MassTheory.CrewPartialTheta.NaturalBoundary

/-!
# `continuesAlong_of_analytic`

A step of `Resurgent`.

Archimedean step: T2 continuesAlong_of_analytic
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

/-- The germ of `G` at `γ 0` continues analytically along the path `γ : [0, 1] → ℂ`: there is a
family of analytic germs `F t` at `γ t`, locally constant in `t`, which starts with `G`. -/
def ContinuesAlong (G : ℂ → ℂ) (γ : ℝ → ℂ) : Prop :=
  ∃ F : ℝ → ℂ → ℂ, F 0 =ᶠ[𝓝 (γ 0)] G ∧ (∀ t ∈ Icc (0 : ℝ) 1, AnalyticAt ℂ (F t) (γ t)) ∧
    ∀ t ∈ Icc (0 : ℝ) 1, ∀ᶠ s in 𝓝[Icc 0 1] t, F s =ᶠ[𝓝 (γ s)] F t

/-- A resurgent germ at `0` with singular points in `S`: the set `S` is closed and discrete, and
the germ continues analytically along every path from `0` which avoids `S`. -/
def IsResurgentGerm (G : ℂ → ℂ) (S : Set ℂ) : Prop :=
  (∀ R : ℝ, (S ∩ Metric.closedBall 0 R).Finite) ∧ ∀ γ : ℝ → ℂ, Continuous γ → γ 0 = 0 →
    (∀ t ∈ Icc (0 : ℝ) 1, γ t ∉ S) → ContinuesAlong G γ

theorem continuesAlong_of_analytic {G : ℂ → ℂ} {γ : ℝ → ℂ}
    (h : ∀ t ∈ Icc (0 : ℝ) 1, AnalyticAt ℂ G (γ t)) : ContinuesAlong G γ :=
  ⟨fun _ => G, EventuallyEq.rfl, h, fun _ _ => .of_forall fun _ => EventuallyEq.rfl⟩

end MathlibExt.PartialTheta
