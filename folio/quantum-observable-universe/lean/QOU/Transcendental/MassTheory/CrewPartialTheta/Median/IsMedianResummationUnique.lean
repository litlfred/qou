import QOU.Transcendental.MassTheory.CrewPartialTheta.Median.IsBorelResummationUnique

/-!
# `IsMedianResummation.unique`

A step of `Median`.

Archimedean step: T2 IsMedianResummation.unique
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem IsMedianResummation.unique {φ : PowerSeries ℂ} {x v v' : ℂ} (h : IsMedianResummation φ x v)
    (h' : IsMedianResummation φ x v') : v = v' := by
  obtain ⟨p, m, hp, hm, rfl⟩ := h
  obtain ⟨p', m', hp', hm', rfl⟩ := h'
  obtain ⟨_, h1, h2⟩ := (hp.and hp').exists
  obtain ⟨_, h3, h4⟩ := (hm.and hm').exists
  rw [h1.unique h2, h3.unique h4]

end MathlibExt.PartialTheta
