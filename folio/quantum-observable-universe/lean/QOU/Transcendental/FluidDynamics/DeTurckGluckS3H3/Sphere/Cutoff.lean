import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.IsCut

/-!
# Cutoff functions at the identity of the 3-sphere

`χ n z = θ((n+1)(1 - re z) - 1)` with a smooth `θ` that is `0` on `(-∞, 0]` and `1` on `[1, ∞)`. The flux of the gradient of the fundamental
solution of the Laplacian through the shell where `χ n` varies tends to `1`; this follows from the volume `2π²` of `S³`, since the Laplacian
of that function is the constant `-1/(2π²)` off the pole.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/
