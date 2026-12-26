import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.BaseLoopExistsLift
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.LoopLiftTrans
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.LoopLiftUnique

/-!
# The composition law for Pontryagin's invariant

Fix two disjoint closed curves `X`, `Y`, a base point `b`, and two loops with the linking numbers `(1, 0)` and `(0, 1)`. A lift of a loop is
compared with the product of powers of the lifts of these two loops. The degree of the quotient is an integer `ζ` modulo `2 r`. It depends only on
the homotopy class of the loop, and `ζ (c c') = ζ c + ζ c' - 2 lk (c, X) lk (c', Y)`.

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/
