import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.DegreeCommutator
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.EndClass
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Structure

/-!
# The end of a lift determines the degrees of the loop

Let `W` be a path of maps from `1` to `exp (2π (a·x) f)`. The loop `W f W̄` has the degrees `a 1` and `-a 0` on the tori of the coordinates
`(1, 2)` and `(2, 0)` (`end_class`). The degree of the commutator of two such paths follows (`degree_commutator`).

-- Ref: [dgkmsv2009] §2 and §3.
-/
