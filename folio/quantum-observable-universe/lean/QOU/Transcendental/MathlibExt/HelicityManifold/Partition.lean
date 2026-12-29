import QOU.Transcendental.MathlibExt.HelicityManifold.Partition.SumMfderivEqZero

/-!
# Partitions of unity in boxes

Archimedean step: T3 `exists_partition`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **A finite partition of unity in boxes**, near a compact set. -/
theorem exists_partition [T2Space M] [SigmaCompactSpace M] {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ)
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I) ∨ range I = {u | 0 ≤ u 0}) {K : Set M}
    (hK : IsCompact K) : ∃ (F : Finset M) (ρ : M → M → ℝ) (θ : M → OneForm I M) (C : M → Set M)
      (O : M → Set E3) (σ : M → ℝ), (∀ i, IsBox I μ i (O i) (σ i)) ∧
      (∀ i, extChartAt I i i ∈ interior (range I) → O i ⊆ range I) ∧ (∀ i, IsCompact (C i)) ∧
      (∀ i, C i ⊆ (extChartAt I i).source ∩ extChartAt I i ⁻¹' O i) ∧
      (∀ i, SmoothOne (θ i)) ∧ (∀ i x, HasMFDerivAt I 𝓘(ℝ, ℝ) (ρ i) x (θ i x)) ∧
      (∀ i, ∀ x ∉ C i, ρ i x = 0 ∧ θ i x = 0) ∧ ∀ x ∈ K, ∀ᶠ y in 𝓝 x, ∑ i ∈ F, ρ i y = 1 := by
  haveI : LocallyCompactSpace H := I.locallyCompactSpace
  haveI : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace H M
  have hb : ∀ x : M, ∃ O σ, IsBox I μ x O σ ∧
      (extChartAt I x x ∈ interior (range I) → O ⊆ range I) := fun x => by
    obtain ⟨O, σ, h⟩ := exists_box hμ (fun x u hu => density_ne_zero hμ hu) x (hI x)
    by_cases hx : extChartAt I x x ∈ interior (range I)
    · refine ⟨O ∩ interior (range I), σ, ⟨h.isOpen.inter isOpen_interior, ⟨h.mem, hx⟩,
        fun u hu => h.sub ⟨hu.1.1, hu.2⟩, fun u hu => h.sign u ⟨hu.1.1, hu.2⟩,
        Or.inl fun u hu => interior_subset hu.2⟩, fun _ u hu => interior_subset hu.2⟩
    · exact ⟨O, σ, h, fun h1 => absurd h1 hx⟩
  choose O σ hO hOI using hb
  have hW : ∀ x, IsOpen ((extChartAt I x).source ∩ extChartAt I x ⁻¹' O x) := fun x =>
    (continuousOn_extChartAt x).isOpen_inter_preimage (isOpen_extChartAt_source x) (hO x).isOpen
  have hc : ∀ x, ∃ C, IsCompact C ∧ x ∈ interior C ∧
      C ⊆ (extChartAt I x).source ∩ extChartAt I x ⁻¹' O x := fun x =>
    exists_compact_subset (hW x) ⟨mem_extChartAt_source x, (hO x).mem⟩
  choose C hC hxC hCO using hc
  obtain ⟨f, hf⟩ := SmoothPartitionOfUnity.exists_isSubordinate I (s := (univ : Set M))
    isClosed_univ (fun x => interior (C x)) (fun x => isOpen_interior)
    fun x _ => mem_iUnion.2 ⟨x, hxC x⟩
  have hfin : {i | ((tsupport (f i)) ∩ K).Nonempty}.Finite :=
    (f.locallyFinite.closure).finite_nonempty_inter_compact hK
  have hr : ∀ i x, HasMFDerivAt I 𝓘(ℝ, ℝ) (f i) x (mfderiv I 𝓘(ℝ, ℝ) (f i) x) := fun i x =>
    (((f i).contMDiff x).mdifferentiableAt (by simp)).hasMFDerivAt
  refine ⟨hfin.toFinset, fun i => f i, fun i x => mfderiv I 𝓘(ℝ, ℝ) (f i) x, C, O, σ, hO, hOI, hC,
    hCO, fun i => smoothOne_mfderiv ((f i).contMDiff.of_le two_le_infty), hr, fun i x hx => ?_,
    fun x hx => ?_⟩
  · have h1 : x ∉ tsupport (f i) := fun h => hx (interior_subset (hf i h))
    have h2 : (f i : M → ℝ) =ᶠ[𝓝 x] fun _ => 0 := notMem_tsupport_iff_eventuallyEq.1 h1
    refine ⟨h2.eq_of_nhds, ?_⟩
    exact hasMFDerivAt_unique (hr i x)
      ((hasMFDerivAt_const (I := I) (I' := 𝓘(ℝ, ℝ)) (0 : ℝ) x).congr_of_eventuallyEq h2)
  · filter_upwards [f.eventually_finsupport_subset x] with y hy
    refine f.sum_finsupport' y (mem_univ y) (hy.trans fun i hi => ?_)
    rw [Finite.mem_toFinset]
    exact ⟨x, (f.mem_fintsupport_iff x i).1 hi, hx⟩

end

end MathlibExt.HelicityManifold
