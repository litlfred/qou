import QOU.Transcendental.MassTheory.CrewPartialTheta.Resurgent.ContinuesAlongCongr

/-!
# `ContinuesAlong.add`

A step of `Resurgent`.

Archimedean step: T2 ContinuesAlong.add
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

theorem ContinuesAlong.add {G G' : ℂ → ℂ} {γ : ℝ → ℂ} (h : ContinuesAlong G γ)
    (h' : ContinuesAlong G' γ) : ContinuesAlong (fun p => G p + G' p) γ := by
  obtain ⟨F, h0, h1, h2⟩ := h
  obtain ⟨F', h0', h1', h2'⟩ := h'
  refine ⟨fun t p => F t p + F' t p, h0.add h0', fun t ht => (h1 t ht).add (h1' t ht),
    fun t ht => ?_⟩
  filter_upwards [h2 t ht, h2' t ht] with s h3 h4 using h3.add h4

end MathlibExt.PartialTheta
