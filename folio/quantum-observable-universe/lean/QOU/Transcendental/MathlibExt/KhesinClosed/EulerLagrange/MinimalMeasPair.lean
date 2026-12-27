import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.ContinuousOnQuad

/-!
# Curves of smallest energy satisfy the geodesic equation: `Minimal.meas_pair`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 Minimal.meas_pair
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

section momentum

variable {a b : ℝ} {S : Set ℝ} {w w' : ℝ → E}

lemma Minimal.meas_pair (h : Minimal g a b S w w') :
    AEStronglyMeasurable (fun t => (w t, w' t)) (volume.restrict (Ioc a b)) :=
  ((h.cont.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc).prodMk h.meas

end momentum

end general

end MathlibExt.KhesinClosed
