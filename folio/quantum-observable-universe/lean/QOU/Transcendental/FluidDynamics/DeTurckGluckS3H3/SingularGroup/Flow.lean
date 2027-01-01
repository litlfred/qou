import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.IntegralFlow

/-!
# Differentiation along left translations on a locally compact group

`g a` are one-parameter subgroups of a group `G` with a left-invariant measure. `HasFlow g V V'` says that the continuous map `V` has the
continuous derivative `V' a` along the flow `x ↦ g a s * x`. For compactly supported `V` the integral of `V' a` is zero
(`integral_flow`), and `y ↦ ∫ k(x) V(y x) dx` can be differentiated under the integral when `k` is integrable on compact sets
(`hasDerivAt_conv`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7 (the integrations by parts; the reduction to one point by translation is ours).
-/
