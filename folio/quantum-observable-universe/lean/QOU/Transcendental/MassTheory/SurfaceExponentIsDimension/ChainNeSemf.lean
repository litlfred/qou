import QOU.Transcendental.MassTheory.SurfaceExponentIsDimension.PerNucleonExpExponentInj

/-!
# `SurfaceExponentIsDimension`, step 4 of 5: `chain_ne_semf`

Split from `QOU.Transcendental.MassTheory.SurfaceExponentIsDimension` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SurfaceExponentIsDimension.lean`.

Archimedean step: T3 chain_ne_semf
-/

namespace QOU.Mass.SurfaceExponentIsDimension
open QOU.Mass.CoordinationSurfaceDeficit

/-- **The chain cannot be the SEMF surface law.** The `d = 1` chain law `ε − ε/A` and any
`d ≠ 1` law with the same amplitude differ at some `A > 0`. In particular the SEMF's `p = 1/3`
(a three-dimensional cluster) is not reachable by the production word's path graph, whatever
`ε` is. -/
theorem chain_ne_semf (ε : ℝ) (hε : ε ≠ 0) (p : ℝ) (hp : p ≠ 1) :
    ∃ A : ℝ, 0 < A ∧ perNucleonExp ε ε 1 A ≠ perNucleonExp ε ε p A := by
  by_contra hcon
  push_neg at hcon
  exact hp (perNucleonExp_exponent_inj ε ε 1 p hε (fun A hA => hcon A hA)).symm

end QOU.Mass.SurfaceExponentIsDimension
