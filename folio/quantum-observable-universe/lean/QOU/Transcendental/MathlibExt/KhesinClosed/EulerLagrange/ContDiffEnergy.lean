import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.FderivEnergy

/-!
# Curves of smallest energy satisfy the geodesic equation: `contDiff_energy`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 contDiff_energy
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

lemma contDiff_energy (hg : ContDiff ℝ 2 g) :
    ContDiff ℝ 1 fun p : E × E => g p.1 p.2 p.2 :=
  (((hg.of_le (by norm_num)).comp contDiff_fst).clm_apply contDiff_snd).clm_apply contDiff_snd

end general

end MathlibExt.KhesinClosed
