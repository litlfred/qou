import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Cast
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.EqOfConvex
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.ExistsPathHom
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.ExistsPotential
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.PullHomVal

/-!
# Additive functions of paths

An additive function of the paths in a space `U`, invariant under homotopies with fixed ends, is a homomorphism of the fundamental groupoid into an
abelian group `A`. On a simply connected space it is the difference of a potential (`PathHom.exists_potential`). A homomorphism of the loops at one
point of a path connected space extends to all paths (`exists_pathHom`).

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/
