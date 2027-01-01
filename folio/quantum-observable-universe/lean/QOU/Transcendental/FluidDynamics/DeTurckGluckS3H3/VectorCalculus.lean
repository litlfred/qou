import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus.Defs

/-!
# Gradient, divergence and curl on the 3-sphere and in hyperbolic 3-space

Vector fields are read in the positive orthonormal frames `y i, y j, y k` of `S³` and `t ∂₁, t ∂₂, t ∂₃` of the upper half-space, so a field
is a map to `ℝ³`. A map on `S³` is of class `Cⁿ` when its extension to `ℝ⁴ \ 0`, constant on the rays, is; a map on `H³` when it is of
class `Cⁿ` in the coordinates.

`D V y a` is the derivative at `y` along the frame vector `a`, and `cov V y a` the covariant derivative for the Levi-Civita connection:
* on `S³` it is `D V y a + a × V(y)`, since the derivative in `ℝ⁴` of `y b` along `y a` is `y a b`, with the tangential part `y (a × b)`;
* on `H³` it is `H3.covDeriv`, which is metric and without torsion (`H3.covDeriv_torsion`).

Then `div V = ∑ i, ⟨e i, cov V (e i)⟩` and `curl V = ∑ i, e i × cov V (e i)`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/
