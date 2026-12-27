import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.IsOpenEmbeddingCoords

/-!
# Hyperbolic 3-space, upper half-space model

`H3` is the set of pairs `(z, t)`, `z ∈ ℂ`, `t > 0`, with the distance
`cosh d = 1 + (|z - z'|² + (t - t')²) / (2 t t')` of the metric `(|dz|² + dt²)/t²` (`cosh_dist`).
The distance of two points is that of the points `i t` and `|z - z'| + i t'` of the upper half-plane,
which gives the triangle inequality. The topology is that of `ℂ × ℝ` (`isOpenEmbedding_coords`).

Used for the hyperbolic clause of DeTurck and Gluck, Theorem 7
(`QOU/Transcendental/FluidDynamics/DeTurckGluckS3H3`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/
