import QOU.Transcendental.MathlibExt.KhesinClosed.SplitTwo
import QOU.Transcendental.MathlibExt.KhesinClosed.MeanOfSums

/-!
# The mean of the error: `exists_linkFun`

One step towards `error_mean`; see `ErrorMean.lean`.

Archimedean step: T2 exists_linkFun
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
  [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]

/-- **The linking number as a measurable function**, zero for loops that meet. -/
theorem exists_linkFun (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) {Z : Type*} [MeasurableSpace Z] {X Y : Z → ℝ → M}
    (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X z t)
    (hY : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => Y z t)
    (lX : ∀ z, IsLoop I (X z)) (lY : ∀ z, IsLoop I (Y z)) :
    ∃ L : Z → ℝ, Measurable L ∧ (∀ z, ∀ n : ℤ, Link μ (X z) (Y z) n → L z = n) ∧
      ∀ z, (∀ n : ℤ, ¬ Link μ (X z) (Y z) n) → L z = 0 := by
  have h1 : ∀ z, ∃ v : ℝ, (∀ n : ℤ, Link μ (X z) (Y z) n → v = n) ∧
      ((∀ n : ℤ, ¬ Link μ (X z) (Y z) n) → v = 0) := fun z => by
    by_cases h : ∃ n : ℤ, Link μ (X z) (Y z) n
    · obtain ⟨n, hn⟩ := h
      exact ⟨n, fun m hm => congrArg _ (Link.unique hI hμ (lY z) hn hm),
        fun h => absurd hn (h n)⟩
    · exact ⟨0, fun n hn => absurd ⟨n, hn⟩ h, fun _ => rfl⟩
  choose L hL hL0 using h1
  refine ⟨L, fun S _ => ?_, hL, hL0⟩
  have hm := measurableSet_link hI hμ hX hY lX lY
  have h2 : L ⁻¹' S = (⋃ n ∈ {n : ℤ | (n : ℝ) ∈ S}, {z | Link μ (X z) (Y z) n}) ∪
      ((⋃ n : ℤ, {z | Link μ (X z) (Y z) n})ᶜ ∩ {_z | (0 : ℝ) ∈ S}) := by
    ext z
    simp only [mem_preimage, mem_union, mem_iUnion, mem_setOf_eq, exists_prop, mem_inter_iff,
      mem_compl_iff, not_exists]
    constructor
    · intro h
      by_cases h3 : ∃ n : ℤ, Link μ (X z) (Y z) n
      · obtain ⟨n, hn⟩ := h3
        exact Or.inl ⟨n, hL z n hn ▸ h, hn⟩
      · have h4 : ∀ n : ℤ, ¬ Link μ (X z) (Y z) n := fun n hn => h3 ⟨n, hn⟩
        exact Or.inr ⟨h4, hL0 z h4 ▸ h⟩
    · rintro (⟨n, h3, h4⟩ | ⟨h3, h4⟩)
      · rw [hL z n h4]; exact h3
      · rw [hL0 z h3]; exact h4
  rw [h2]
  exact (MeasurableSet.biUnion (to_countable _) fun n _ => hm n).union
    ((MeasurableSet.iUnion hm).compl.inter (MeasurableSet.const _))

end

end MathlibExt.KhesinClosed
