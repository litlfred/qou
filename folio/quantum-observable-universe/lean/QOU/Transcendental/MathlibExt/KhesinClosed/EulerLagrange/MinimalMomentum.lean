import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.MinimalVariation

/-!
# Curves of smallest energy satisfy the geodesic equation: `Minimal.momentum`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 Minimal.momentum
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

section momentum

variable {a b : ℝ} {S : Set ℝ} {w w' : ℝ → E}

/-- The momentum is a primitive of the force. -/
lemma Minimal.momentum [FiniteDimensional ℝ E] (h : Minimal g a b S w w') (hab : a < b)
    (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (e : E) :
    IntervalIntegrable (fun t => fderiv ℝ g (w t) e (w' t) (w' t)) volume a b ∧
    ∃ c : ℝ, ∀ᵐ t : ℝ, t ∈ Ioo a b →
      2 * g (w t) (w' t) e = (∫ r in a..t, fderiv ℝ g (w r) e (w' r) (w' r)) + c := by
  have cA : Continuous fun p : E × E => fderiv ℝ g p.1 e p.2 p.2 :=
    (continuous_fderiv_apply (hg.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2))).comp
      (by fun_prop : Continuous fun p : E × E => (p.1, e, p.2, p.2))
  have cp : Continuous fun p : E × E => 2 * g p.1 p.2 e := continuous_const.mul
    (((hg.continuous.comp continuous_fst).clm_apply continuous_snd).clm_apply continuous_const)
  have iA := h.integrable_comp hab cA
  have ip := h.integrable_comp hab cp
  have hv := fun k hk hk0 => h.variation hab hg hs e (k := k) hk hk0
  have hc := fun t ht => continuousAt_pair cA (h.deriv t ht).continuousAt (h.contDeriv t ht)
  exact ⟨iA, du_bois_reymond hab h.countable iA ip hc hv⟩

end momentum

end general

end MathlibExt.KhesinClosed
