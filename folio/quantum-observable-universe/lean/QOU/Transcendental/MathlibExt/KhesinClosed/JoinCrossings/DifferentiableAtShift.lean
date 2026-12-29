import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings

/-!
# Crossings of a disc with joined and reversed curves: `differentiableAt_shift`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 differentiableAt_shift
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma differentiableAt_shift {f : ℝ → E3} {a t : ℝ} (h : DifferentiableAt ℝ f (t - a)) :
    DifferentiableAt ℝ (fun s => f (s - a)) t :=
  DifferentiableAt.comp t h (differentiableAt_id.sub_const a)

end MathlibExt.KhesinClosed
