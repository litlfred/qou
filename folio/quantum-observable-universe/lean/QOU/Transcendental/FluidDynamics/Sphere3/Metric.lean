import QOU.Transcendental.FluidDynamics.Sphere3.Metric.IsClosedEmbeddingToSphere
import QOU.Transcendental.FluidDynamics.Sphere3.Metric.MemBallIff

/-!
# The unit 3-sphere with its geodesic distance

`S3` is the unit sphere of `ℝ⁴`. The distance of two points is the angle between them (`dist_eq`), at
most `π` (`dist_le_pi`). The topology is that of `ℝ⁴` (`isEmbedding_coords`).

Used for the spherical clause of DeTurck and Gluck, Theorem 7
(`QOU/Transcendental/FluidDynamics/DeTurckGluckS3H3`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/
