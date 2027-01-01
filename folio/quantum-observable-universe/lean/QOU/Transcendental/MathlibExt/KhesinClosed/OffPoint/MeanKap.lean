import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.LintegralCompOffLe

/-!
# The mean of the kernel over two families of curves: `mean_kap`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 mean_kap
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [MeasurableSpace M] {ν : Measure M} {P Q : Type*} {m : M}
variable [BorelSpace M]
variable [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}

/-- **The mean of the kernel along two families of curves.** -/
theorem mean_kap [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    {e : Q → M → ℝ → M} (he : Off ν m e) (hem : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun y => e q y
        t)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      ∫⁻ x, ∫⁻ y, kap k R (a p x s) (e q y t) ∂ν ∂ν ≤ C := by
  obtain ⟨D, hD, h1⟩ := exists_kap_le hI hμ hν hk R
  obtain ⟨U, hU, c, hc, h2⟩ := he
  obtain ⟨V, hV, B, hB, h3⟩ := kap_far hk.target R (interior_mem_nhds.2 hU)
  obtain ⟨C, hC, h4⟩ := ha.spread V hV
  have hfin : ν univ ≠ ⊤ := measure_ne_top _ _
  refine ⟨C * D * ν univ + (c * D + B * ν univ) * ν univ, by finiteness, fun p q s hs t ht => ?_⟩
  have hm : Measurable fun z : M × M => kap k R (a p z.1 s) (e q z.2 t) :=
    (measurable_kap k R).comp (((ha.meas p s hs).comp measurable_fst).prodMk
      ((hem q t ht).comp measurable_snd))
  rcases h4 p s hs with h5 | h5
  · refine le_trans ?_ le_add_self
    refine (lintegral_mono (g := fun _ => c * D + B * ν univ) fun x => ?_).trans_eq
      (lintegral_const _)
    have h6 := lintegral_comp_off_le (hem q t ht) isOpen_interior.measurableSet
      (fun A hA hAU => h2 q t ht A hA (hAU.trans interior_subset))
      ((measurable_kap k R).comp (measurable_const.prodMk measurable_id) :
        Measurable fun w => kap k R (a p x s) w) fun w hw => h3 _ (h5 x) w hw
    refine h6.trans (add_le_add (mul_le_mul_right ?_ _) le_rfl)
    exact (lintegral_congr fun y => kap_symm R (a p x s) y).trans_le (h1 _)
  · refine le_trans ?_ le_self_add
    rw [lintegral_lintegral_swap hm.aemeasurable]
    exact (lintegral_mono fun y => lintegral_kap_comp_le h1 (ha.meas p s hs) h5 _).trans_eq
      (lintegral_const _)

end

end MathlibExt.KhesinClosed
