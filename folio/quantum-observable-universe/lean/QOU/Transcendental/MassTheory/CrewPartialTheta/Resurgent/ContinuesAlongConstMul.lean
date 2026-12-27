import QOU.Transcendental.MassTheory.CrewPartialTheta.Resurgent.ContinuesAlongAdd

/-!
# `ContinuesAlong.const_mul`

A step of `Resurgent`.

Archimedean step: T2 ContinuesAlong.const_mul
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

theorem ContinuesAlong.const_mul {G : ℂ → ℂ} {γ : ℝ → ℂ} (h : ContinuesAlong G γ) (c : ℂ) :
    ContinuesAlong (fun p => c * G p) γ := by
  obtain ⟨F, h0, h1, h2⟩ := h
  refine ⟨fun t p => c * F t p, h0.mono fun p hp => by simp only [hp],
    fun t ht => analyticAt_const.mul (h1 t ht), fun t ht => ?_⟩
  exact (h2 t ht).mono fun s h3 => h3.mono fun p hp => by simp only [hp]

end MathlibExt.PartialTheta
