import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.MinimalHasDeriv

/-!
# Curves of smallest energy satisfy the geodesic equation: `hasDeriv_force`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 hasDeriv_force
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

section momentum

variable {a b : ℝ} {S : Set ℝ} {w w' : ℝ → E}

/-- The primitive of the force. -/
lemma hasDeriv_force (hab : a < b) (hg : ContDiff ℝ 2 g) (e : E) {v : ℝ → E}
    (hc : ContinuousOn w (Icc a b)) (hvc : ContinuousOn v (Icc a b))
    (hae : ∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = v t) : ∀ t ∈ Icc a b,
    HasDerivWithinAt (fun t => ∫ r in a..t, fderiv ℝ g (w r) e (w' r) (w' r))
      (fderiv ℝ g (w t) e (v t) (v t)) (Icc a b) t := by
  have hdg := continuous_fderiv_apply (hg.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2))
  have hF := continuousOn_quad hdg e hc hvc
  exact hasDerivWithinAt_primitive hab hF (hae.mono fun t h1 ht => by rw [h1 ht])

end momentum

end general

end MathlibExt.KhesinClosed
