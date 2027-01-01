import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths.VelCompAffine

/-!
# Paths that move every small set into one place: `ae_mdifferentiableAt_of_piecewise`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 ae_mdifferentiableAt_of_piecewise
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A piecewise `C¹` curve is differentiable at almost every time. -/
lemma ae_mdifferentiableAt_of_piecewise {c : ℝ → M} {L : ℝ} (h : PiecewiseC1 I c L) :
    ∀ᵐ s : ℝ, s ∈ Icc 0 L → MDifferentiableAt 𝓘(ℝ, ℝ) I c s := by
  obtain ⟨S, hS⟩ := h
  have h0 : (volume : Measure ℝ) (({0, L} : Set ℝ) ∪ S) = 0 :=
    (((countable_singleton L).insert 0).union S.countable_toSet).measure_zero _
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h0] with s hs hsI
  have h1 : 0 < s := lt_of_le_of_ne hsI.1 fun h => hs (Or.inl (Or.inl h.symm))
  have h2 : s < L := lt_of_le_of_ne hsI.2 fun h => hs (Or.inl (Or.inr h))
  have hn : Ioo 0 L ∩ (S : Set ℝ)ᶜ ∈ 𝓝 s :=
    inter_mem (Ioo_mem_nhds h1 h2) (S.finite_toSet.isClosed.isOpen_compl.mem_nhds
      fun h => hs (Or.inr h))
  obtain ⟨u, v, ⟨hu, hv⟩, huv⟩ := mem_nhds_iff_exists_Ioo_subset.1 hn
  obtain ⟨u', hu', hu''⟩ := exists_between hu
  obtain ⟨v', hv', hv''⟩ := exists_between hv
  have hsub : Icc u' v' ⊆ Ioo u v := fun z hz => ⟨hu'.trans_le hz.1, hz.2.trans_lt hv''⟩
  have h3 := hS u' v' (huv (hsub ⟨le_rfl, (hu''.trans hv').le⟩)).1.1.le (hu''.trans hv')
    (huv (hsub ⟨(hu''.trans hv').le, le_rfl⟩)).1.2.le
    (disjoint_left.2 fun z hz => (huv (hsub (Ioo_subset_Icc_self hz))).2)
  exact (h3.contMDiffAt (Icc_mem_nhds hu'' hv')).mdifferentiableAt one_ne_zero

end

end MathlibExt.KhesinClosed
