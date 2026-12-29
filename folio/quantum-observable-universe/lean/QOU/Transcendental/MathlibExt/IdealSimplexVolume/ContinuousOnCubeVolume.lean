import QOU.Transcendental.MathlibExt.IdealSimplexVolume.ContinuousSimplexQuad

/-!
# The volume integral of a simplex in three dimensions, step 6 of 7: `continuousOn_cubeVolume`

The overview is in `QOU.Transcendental.MathlibExt.IdealSimplexVolume`.

Archimedean step: T3 `MathlibExt.IdealSimplex.continuousOn_cubeVolume`
-/

set_option autoImplicit false

namespace MathlibExt.IdealSimplex

open MeasureTheory Set

/-- **The volume is a continuous function of the values, also for ideal vertices.** -/
theorem continuousOn_cubeVolume : ContinuousOn cubeVolume volDomain := by
  intro m hm
  obtain ⟨δ, hδ, h⟩ : ∃ δ : ℝ, 0 < δ ∧ ∀ i : Fin 10, 4 ≤ i.1 → δ < m i := by
    have : ∀ i : Fin 10, ∃ δ : ℝ, 0 < δ ∧ (4 ≤ i.1 → δ < m i) := fun i => by
      by_cases hi : 4 ≤ i.1
      · exact ⟨m i / 2, half_pos (hm.2 i hi), fun _ => half_lt_self (hm.2 i hi)⟩
      · exact ⟨1, one_pos, fun h => absurd h hi⟩
    choose δ h₁ h₂ using this
    exact ⟨Finset.univ.inf' ⟨0, Finset.mem_univ _⟩ δ, (Finset.lt_inf'_iff _).2 fun i _ => h₁ i,
      fun i hi => (Finset.inf'_le _ (Finset.mem_univ i)).trans_lt (h₂ i hi)⟩
  have hev : ∀ᶠ m' in nhdsWithin m volDomain, (∀ i, i.1 < 4 → 0 ≤ m' i) ∧ ∀ i : Fin 10, 4 ≤ i.1 → δ ≤ m' i := by
    have : ∀ᶠ m' in nhds m, ∀ i : Fin 10, 4 ≤ i.1 → δ ≤ m' i := by
      rw [Filter.eventually_all]
      intro i
      by_cases hi : 4 ≤ i.1
      · exact ((continuous_apply i).continuousAt (x := m) |>.eventually (lt_mem_nhds (h i hi))).mono fun m' h' _ => le_of_lt h'
      · exact Filter.Eventually.of_forall fun m' h' => absurd h' hi
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds this] with m' h₁ h₂ using ⟨h₁.1, h₂⟩
  have hbox : MeasurableSet openCube := measurableSet_Ioo.prod (measurableSet_Ioo.prod measurableSet_Ioo)
  have hmeas (m' : Fin 10 → ℝ) : Measurable (volKernel m') := by
    have : Measurable (simplexQuad m') := (continuous_simplexQuad.comp (Continuous.prodMk_right m')).measurable
    unfold volKernel
    fun_prop
  refine continuousWithinAt_of_dominated (bound := fun x => (δ ^ 2)⁻¹ * volBound x)
    (Filter.Eventually.of_forall fun m' => (hmeas m').aestronglyMeasurable) ?_
    (integrableOn_volBound.const_mul _) ?_
  · filter_upwards [hev] with m' h'
    exact (ae_restrict_iff' hbox).2 (Filter.Eventually.of_forall fun x hx => (volKernel_le hδ h'.1 h'.2 hx).2)
  · refine (ae_restrict_iff' hbox).2 (Filter.Eventually.of_forall fun x hx => ?_)
    have h₀ := (volKernel_le hδ hm.1 (fun i hi => (h i hi).le) hx).1
    have hc : Continuous fun m' : Fin 10 → ℝ => simplexQuad m' x := by unfold simplexQuad; fun_prop
    exact (ContinuousAt.div continuousAt_const (hc.continuousAt.pow 2) (pow_ne_zero 2 h₀.ne')).continuousWithinAt

end MathlibExt.IdealSimplex
