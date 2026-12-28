import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.VolBall

/-!
# The volume of a ball in hyperbolic 3-space

The Riemannian volume of `(|dz|² + dt²)/t²` on the upper half-space is Lebesgue measure divided
by `t³` (`H3.vol`). `vol_ball`: a ball of radius `R` has volume `2π (sinh R cosh R - R)`.

**Proof.** In the coordinates the ball about `(z₀, t₀)` is a union of discs, of area
`π (2 t t₀ cosh R - t² - t₀²)` at the height `t ∈ (t₀ e^{-R}, t₀ e^R)`. Divide by `t³` and integrate.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/
