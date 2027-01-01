import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.BddMul

/-!
# The two transforms and their difference equations: `Bdd.laplace`

A step of `Equation`.

Archimedean step: T2 Bdd.laplace
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- **The transform of a bounded function is bounded on the path.** -/
theorem Bdd.laplace {h : ℂ → ℂ} (hh : L.Bdd h) (n : ℕ) : L.Bdd fun u =>
    L.laplace h (u + n * L.ℓ) := by
  have hc : ContinuousOn (L.laplace h) L.D := (differentiableOn_laplace hh).continuousOn
  have h1 : L.D.domRestrict (L.D.indicator (L.laplace h)) = L.D.domRestrict (L.laplace h) :=
    funext fun x => Set.indicator_of_mem x.2 _
  have h0 : L.Dᶜ.domRestrict (L.D.indicator (L.laplace h)) = fun _ => 0 :=
    funext fun x => Set.indicator_of_notMem x.2 _
  have hm : Measurable (L.D.indicator (L.laplace h)) :=
    measurable_of_restrict_of_restrict_compl L.D_open.measurableSet
      (by rw [h1]; exact hc.restrict.measurable) (by rw [h0]; exact measurable_const)
  obtain ⟨-, C, hC⟩ := hh
  obtain ⟨B, hB⟩ := L.bdd
  have hmem : ∀ s, L.ω s + n * L.ℓ ∈ L.D := fun s => L.D_add _ (L.ω_mem s) n
  refine ⟨(hm.comp (L.ω_meas.add_const (n * L.ℓ))).aestronglyMeasurable.congr
    (.of_forall fun s => Set.indicator_of_mem (hmem s) _), B * |C|, fun s => ?_⟩
  refine (norm_laplace_le (hmem s) fun s => (hC s).trans (le_abs_self C)).trans ?_
  rw [kernelNorm_add_nat]
  exact mul_le_mul_of_nonneg_right (hB s) (abs_nonneg C)

end MathlibExt.TwoLevel.LaplaceKernel
