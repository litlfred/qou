import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.HasDerivWithinAtPrimitive

/-!
# Curves of smallest energy satisfy the geodesic equation: `continuous_fderiv_apply`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 continuous_fderiv_apply
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

lemma continuous_fderiv_apply (hg : ContDiff ℝ 1 g) :
    Continuous fun q : E × E × E × E => fderiv ℝ g q.1 q.2.1 q.2.2.1 q.2.2.2 := by
  have h := hg.continuous_fderiv one_ne_zero
  exact (((h.comp continuous_fst).clm_apply (continuous_fst.comp continuous_snd)).clm_apply
    (continuous_fst.comp (continuous_snd.comp continuous_snd))).clm_apply
      (continuous_snd.comp (continuous_snd.comp continuous_snd))

end general

end MathlibExt.KhesinClosed
