import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.CharMapSwap
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.ConfFNe
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.DegreesCharMap
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.NrmUnitV

/-!
# The degrees of the characteristic map of a three-component link

`degrees_charMap`: the characteristic map `T³ → S²` of a three-component link in `S³` has the pairwise linking numbers as its
degrees on the coordinate tori. In the stereographic projection from a point `x` of one component, `F(x, y, z)` is a positive
multiple of a reflection of `A - B - A × B`, where `A` and `B` are the images of `y` and `z`. Since `(A - B) · (A × B) = 0`,
the maps `A - B - τ A × B` have no zero for any `τ`; for `τ = 0` the degree integral is Gauss's integral.

`confF_ne`: `F` has no zero on triples of distinct points.

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/
