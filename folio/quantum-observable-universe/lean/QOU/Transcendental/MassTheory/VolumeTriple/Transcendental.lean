import QOU.Transcendental.MassTheory.VolumeTriple.Iff
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental

/-!
# Algebraic independence makes each volume transcendental

Conditional on the open conjecture `VolumeTripleAlgebraicallyIndependent`.

Archimedean step: T3 transcendental_volumes
-/

namespace QOU.Transcendental.VolumeTriple

open QOU.Archimedean

/-- **If the three volumes are algebraically independent, then each one is transcendental.** -/
theorem transcendental_volumes (h : VolumeTripleAlgebraicallyIndependent) :
    Transcendental ℚ Volumes.volFigureEightSeries ∧ Transcendental ℚ Volumes.volFiveTwoBloch ∧
      Transcendental ℚ Volumes.volBorromeanSeries :=
  have h := (volumeTriple_iff.mp h).transcendental
  ⟨h 0, h 1, h 2⟩

end QOU.Transcendental.VolumeTriple
