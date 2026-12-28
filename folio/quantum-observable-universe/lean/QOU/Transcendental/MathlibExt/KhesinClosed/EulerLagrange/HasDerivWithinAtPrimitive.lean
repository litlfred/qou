import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.ExistsEquiv

/-!
# Curves of smallest energy satisfy the geodesic equation: `hasDerivWithinAt_primitive`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 hasDerivWithinAt_primitive
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

/-- An integral of a function that agrees almost everywhere with a continuous one. -/
lemma hasDerivWithinAt_primitive {a b : ℝ} (hab : a < b) {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] {f F : ℝ → E} (hF : ContinuousOn F (Icc a b))
    (h : ∀ᵐ t : ℝ, t ∈ Ioo a b → f t = F t) :
    ∀ t ∈ Icc a b, HasDerivWithinAt (fun t => ∫ r in a..t, f r) (F t) (Icc a b) t := by
  let F' : ℝ → E := IccExtend hab.le ((Icc a b).restrict F)
  have hc : Continuous F' := (continuousOn_iff_continuous_restrict.1 hF).Icc_extend'
  have he : ∀ t ∈ Icc a b, F' t = F t := fun t ht => IccExtend_of_mem hab.le _ ht
  have h1 : ∀ t ∈ Icc a b, ∫ r in a..t, f r = ∫ r in a..t, F' r := fun t ht => by
    refine intervalIntegral.integral_congr_ae ?_
    have hb : ∀ᵐ r : ℝ, r ≠ b := (countable_singleton b).ae_notMem _
    filter_upwards [h, hb] with r h2 h3 hr
    rw [uIoc_of_le ht.1] at hr
    have h4 : r ∈ Ioo a b := ⟨hr.1, lt_of_le_of_ne (hr.2.trans ht.2) h3⟩
    rw [h2 h4, he r (Ioo_subset_Icc_self h4)]
  intro t ht
  have h2 : HasDerivAt (fun t => ∫ r in a..t, F' r) (F' t) t :=
    intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable _ _)
      (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt
  rw [he t ht] at h2
  exact h2.hasDerivWithinAt.congr h1 (h1 t ht)

end MathlibExt.KhesinClosed
