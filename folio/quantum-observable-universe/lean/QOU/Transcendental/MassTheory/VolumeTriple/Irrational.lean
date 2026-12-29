import QOU.Transcendental.MassTheory.VolumeTriple.Transcendental
import Mathlib.NumberTheory.Real.Irrational

/-!
# Algebraic independence implies the irrationality conjecture

`conj:hyperbolic-volume-transcendence` implies `conj:single-volume-irrationality`.

Archimedean step: T3 qouVolumesIrrational
-/

namespace QOU.Transcendental.VolumeTriple

open QOU.Archimedean

/-- **If the three volumes are algebraically independent, then each one is irrational.** -/
theorem qouVolumesIrrational (h : VolumeTripleAlgebraicallyIndependent) :
    Volumes.QOUVolumesIrrational := by
  have key {x : ℝ} (hx : Transcendental ℚ x) : Irrational x := by
    rintro ⟨r, rfl⟩
    exact hx (isAlgebraic_algebraMap r)
  obtain ⟨h₁, h₂, h₃⟩ := transcendental_volumes h
  exact ⟨key h₁, key h₂, key h₃⟩

end QOU.Transcendental.VolumeTriple
