import QOU.Transcendental.FluidDynamics.Sphere3.Volume.VolBall

/-!
# The volume of a ball in the 3-sphere

The volume of `S³` is Mathlib's surface measure of the unit sphere of `ℝ⁴`: a set has four times the
volume of the cone over it in the unit ball. `vol_ball`: a ball of radius `R ≤ π` has volume
`2π (R - sin R cos R)`.

**Proof.** Turn the centre to the first basis vector and write `ℝ⁴ = ℝ × ℝ³`. The cone is
`{(t, y) : t > cos R |(t, y)|, |(t, y)| < 1}`. Integrate over the spheres `|y| = r`, and use polar
coordinates `t = s cos θ`, `r = s sin θ`: the volume is `4π ∫₀¹ s³ ds ∫₀^R sin² θ dθ`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/
