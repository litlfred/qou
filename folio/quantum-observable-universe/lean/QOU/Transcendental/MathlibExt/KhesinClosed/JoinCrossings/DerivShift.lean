import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.ContinuousOnRev

/-!
# Crossings of a disc with joined and reversed curves: `deriv_shift`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 deriv_shift
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a a' : ℝ} {η η' : ℝ → E3}

lemma deriv_shift (f : ℝ → E3) (a t : ℝ) : deriv (fun s => f (s - a)) t = deriv f (t - a) :=
  deriv_comp_sub_const f a t

end

end MathlibExt.KhesinClosed
