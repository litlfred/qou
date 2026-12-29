import QOU.Transcendental.MassTheory.CrewPartialTheta.Resurgent.ContinuesAlongOfAnalytic

/-!
# `ContinuesAlong.congr`

A step of `Resurgent`.

Archimedean step: T2 ContinuesAlong.congr
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

theorem ContinuesAlong.congr {G G' : ℂ → ℂ} {γ : ℝ → ℂ} (h : ContinuesAlong G γ)
    (hG : G =ᶠ[𝓝 (γ 0)] G') : ContinuesAlong G' γ := by
  obtain ⟨F, h0, h1, h2⟩ := h
  exact ⟨F, h0.trans hG, h1, h2⟩

end MathlibExt.PartialTheta
