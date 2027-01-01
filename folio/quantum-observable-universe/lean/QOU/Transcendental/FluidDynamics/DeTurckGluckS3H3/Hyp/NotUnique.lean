import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.ExistsOtherOperator
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.IsCompactTsupportTurn

/-!
# The four properties do not determine the operator on `H³`

The integral of a derivative of a field of compact support along the flows that act from the right vanishes, if the points are inverted,
because the volume is invariant from the left. Hence `λ(V) = ∫ V₂(x⁻¹) dx` vanishes on gradients and on fields without divergence. Let `W`
be a field of compact support that turns around the vertical axis. It has no divergence. So `V ↦ BS(V) + λ(V) W` has all four properties
of the source, and it is not `BS`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/
