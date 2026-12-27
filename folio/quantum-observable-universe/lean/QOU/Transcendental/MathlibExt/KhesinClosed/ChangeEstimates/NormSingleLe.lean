import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates.ExistsPairEstimates

/-!
# Estimates under a change of charts: `norm_single_le`

One step towards `cross_change`; see `ChangeEstimates.lean`.

Archimedean step: T2 norm_single_le
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma norm_single_le (i : Fin 3) : ‖(Pi.single i 1 : E3)‖ ≤ 1 :=
  (pi_norm_le_iff_of_nonneg zero_le_one).2 fun j => by
    rcases eq_or_ne j i with rfl | h
    · simp
    · simp [h]

end MathlibExt.KhesinClosed
