import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.ExistsParamLift
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.SwingHalf
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.SwingZero

/-!
# Lifts of families of loops in the complement of two curves

A loop `c` in the complement of two closed curves gives a loop of maps of the 2-torus into the 2-sphere. A family of loops with a fixed base
point lifts to a continuous family of paths in the unit quaternions, which start at `1` and end at `exp (2π (a·x) f)` (`exists_param_lift`).

-- Ref: [dgkmsv2009] §3 and §5.
-/
