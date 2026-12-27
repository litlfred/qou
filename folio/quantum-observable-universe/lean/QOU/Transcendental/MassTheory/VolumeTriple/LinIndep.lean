import QOU.Transcendental.MassTheory.VolumeTriple.Iff
import Mathlib.RingTheory.AlgebraicIndependent.Basic

/-!
# Algebraic independence implies the linear independence conjecture

`conj:hyperbolic-volume-transcendence` implies `conj:borel-zagier-qou-volumes`: a linear relation
is a polynomial relation of degree one.

Archimedean step: T3 qouVolumesLinIndep
-/

namespace QOU.Transcendental.VolumeTriple

open QOU.Archimedean

/-- **If the three volumes are algebraically independent, then they are linearly independent
over `ℚ`.** -/
theorem qouVolumesLinIndep (h : VolumeTripleAlgebraicallyIndependent) :
    Volumes.QOUVolumesLinIndep :=
  (volumeTriple_iff.mp h).linearIndependent

end QOU.Transcendental.VolumeTriple
