import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.ExistsInfiniteEnergy

/-!
# A Biot–Savart field of infinite energy

Let `V i` be a smooth field with support near the base point, positive multiple of the coordinate field `∂/∂kᵢ` for the coordinates
`k = Y/c` of the projective model. At the distance `ρ` the field `BS(V i)` has at least the length `κ/cosh ρ` at the points where the
direction `i` is not close to the radius. For `i = 0` and `i = 1` together these are all points outside a ball. Since `1/cosh² ρ` is not
integrable, at least one of the two fields `BS(V 0)`, `BS(V 1)` has infinite energy. So property (1) of the source does not hold for all
smooth fields of compact support.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/
