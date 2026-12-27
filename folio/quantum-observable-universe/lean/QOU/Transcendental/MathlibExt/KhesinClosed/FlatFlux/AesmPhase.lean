import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.AeOffCurve

/-!
# The flux of a curl against the flat angle is a line integral: `aesm_phase`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 aesm_phase
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

lemma aesm_phase (hη : ClosedCurve 1 η) : AEStronglyMeasurable (phase 1 η)
    (volume : Measure R3) := by
  have ho : IsOpen {x | ∀ t ∈ Icc (0 : ℝ) 1, x ≠ η t} := by
    have h1 : {x | ∀ t ∈ Icc (0 : ℝ) 1, x ≠ η t} = (η '' Icc 0 1)ᶜ := by
      ext x
      exact ⟨fun h ⟨t, ht, e⟩ => h t ht e.symm, fun h t ht e => h ⟨t, ht, e.symm⟩⟩
    rw [h1]
    exact (isCompact_Icc.image_of_continuousOn hη.cont).isClosed.isOpen_compl
  have h2 := (continuousOn_phase_single hη).aestronglyMeasurable (μ := volume) ho.measurableSet
  rwa [Measure.restrict_eq_self_of_ae_mem] at h2
  filter_upwards [ae_off_curve hη 0] with x hx t ht e
  exact hx 0 ⟨t, ht, by rw [zero_smul, add_zero, e]⟩

end

end MathlibExt.KhesinClosed
