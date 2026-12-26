import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.IsCommDegPathGroup
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.IsUISq

/-!
# The group of paths of maps of the 2-torus into the 3-sphere

For a map `f` into the unit imaginary quaternions, `pathGroup f` is the group of the paths `W` of periodic maps into the unit quaternions whose
two ends commute with `f`. The paths with both ends `1` close up to maps of the 3-torus. Their degree is additive, and unchanged by
conjugation in the whole group (`isCommDeg_pathGroup`).

-- Ref: [dgkmsv2009] §2 and §3.
-/
