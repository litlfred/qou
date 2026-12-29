import QOU.Transcendental.MathlibExt.QDiffSummation.LaurentCoeff

/-!
# Laurent coefficients commute with bounded operators

Archimedean step: T1 laurentCoeff_comp
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]

theorem laurentCoeff_comp (L : E →L[ℂ] F) {f : ℂ → E} (hf : DifferentiableOn ℂ f {0}ᶜ) (n : ℤ) :
    laurentCoeff (fun z => L (f z)) n = L (laurentCoeff f n) := by
  have hc : ContinuousOn (fun w : ℂ => w ^ (-n - 1) • f w) (sphere 0 1) := fun w hw => by
    have hw0 : w ≠ 0 := by rintro rfl; simp at hw
    exact ((continuousAt_zpow₀ _ _ (Or.inl hw0)).smul
      (hf.continuousOn.continuousAt (isOpen_compl_singleton.mem_nhds hw0))).continuousWithinAt
  have hi := (circleIntegrable_iff (R := 1)).1 (hc.circleIntegrable zero_le_one)
  rw [laurentCoeff, laurentCoeff, map_smul, circleIntegral, circleIntegral,
    ← L.intervalIntegral_comp_comm hi]
  simp only [map_smul]

end MathlibExt.QDiffSummation
