import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.MinimalMomentum

/-!
# Curves of smallest energy satisfy the geodesic equation: `Minimal.hasDeriv`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 Minimal.hasDeriv
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

section momentum

variable {a b : ℝ} {S : Set ℝ} {w w' : ℝ → E}

/-- A curve whose velocity agrees almost everywhere with a continuous function is of class `C¹`. -/
lemma Minimal.hasDeriv [FiniteDimensional ℝ E] (h : Minimal g a b S w w') (hab : a < b)
    {v : ℝ → E} (hvc : ContinuousOn v (Icc a b)) (hae : ∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = v t) :
    ∀ t ∈ Icc a b, HasDerivWithinAt w (v t) (Icc a b) t := by
  haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
  have h1 := hasDerivWithinAt_primitive hab hvc hae
  have hi : IntervalIntegrable w' volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hab.le]
    obtain ⟨B, hB⟩ := h.bound
    haveI : IsFiniteMeasure (volume.restrict (Ioc a b)) :=
      ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
    exact Integrable.of_bound h.meas B ((ae_restrict_iff' measurableSet_Ioc).2 hB)
  have h2 : ∀ t ∈ Icc a b, w t = (∫ r in a..t, w' r) + w a := fun t ht => by
    rw [integral_eq_of_hasDerivAt_off_countable_of_le w w' ht.1 h.countable
      (h.cont.mono (Icc_subset_Icc_right ht.2))
      (fun r hr => h.deriv r ⟨⟨hr.1.1, hr.1.2.trans_le ht.2⟩, hr.2⟩)
      (hi.mono_set (uIcc_subset_uIcc left_mem_uIcc (by rwa [uIcc_of_le hab.le]))), sub_add_cancel]
  exact fun t ht => ((h1 t ht).add_const (w a)).congr h2 (h2 t ht)

end momentum

end general

end MathlibExt.KhesinClosed
