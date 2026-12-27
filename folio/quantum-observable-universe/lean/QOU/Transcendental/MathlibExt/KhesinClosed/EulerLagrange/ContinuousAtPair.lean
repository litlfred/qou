import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.ContDiffEnergy

/-!
# Curves of smallest energy satisfy the geodesic equation: `continuousAt_pair`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 continuousAt_pair
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

/-- A curve of smallest energy, with finitely many corners. -/
structure Minimal (g : E → E →L[ℝ] E →L[ℝ] ℝ) (a b : ℝ) (S : Set ℝ) (w w' : ℝ → E) :
    Prop where
  cont : ContinuousOn w (Icc a b)
  countable : S.Countable
  deriv : ∀ t ∈ Ioo a b \ S, HasDerivAt w (w' t) t
  contDeriv : ∀ t ∈ Ioo a b \ S, ContinuousAt w' t
  meas : AEStronglyMeasurable w' (volume.restrict (Ioc a b))
  bound : ∃ B, ∀ᵐ t : ℝ, t ∈ Ioc a b → ‖w' t‖ ≤ B
  min : ∀ φ φ' : ℝ → E, (∀ t, HasDerivAt φ (φ' t) t) → Continuous φ' → φ a = 0 → φ b = 0 →
    ∫ t in a..b, g (w t) (w' t) (w' t) ≤
      ∫ t in a..b, g (w t + φ t) (w' t + φ' t) (w' t + φ' t)

omit [NormedSpace ℝ E] in
lemma continuousAt_pair {F : E × E → ℝ} (hF : Continuous F) {w w' : ℝ → E} {t : ℝ}
    (h1 : ContinuousAt w t) (h2 : ContinuousAt w' t) : ContinuousAt (fun t => F (w t, w' t)) t :=
  hF.continuousAt.comp (h1.prodMk h2)

end general

end MathlibExt.KhesinClosed
