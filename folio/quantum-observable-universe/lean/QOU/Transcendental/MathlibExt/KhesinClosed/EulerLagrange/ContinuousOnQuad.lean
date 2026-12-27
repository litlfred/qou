import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.ContinuousAtPair

/-!
# Curves of smallest energy satisfy the geodesic equation: `continuousOn_quad`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 continuousOn_quad
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

omit [NormedSpace ℝ E] in
lemma continuousOn_quad {F : E × E × E × E → ℝ} (hF : Continuous F) {w v : ℝ → E} {A : Set ℝ}
    (e : E) (h1 : ContinuousOn w A) (h2 : ContinuousOn v A) :
    ContinuousOn (fun t => F (w t, e, v t, v t)) A :=
  hF.comp_continuousOn (h1.prodMk (continuousOn_const.prodMk (h2.prodMk h2)))

end general

end MathlibExt.KhesinClosed
