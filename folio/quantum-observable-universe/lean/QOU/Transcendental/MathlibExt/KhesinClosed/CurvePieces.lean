import QOU.Transcendental.MathlibExt.KhesinCorrected
import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# A set of points that meet a piecewise `C¹` curve is null if it is null near each time

`R x p` is a relation between points, such as "the orbit of `x` passes through `p`". If near each
time of each `C¹` curve the points `x` that are related to a point of the curve form a null set,
then so do the points that are related to some point of a given piecewise `C¹` curve
(`null_of_near`).

Archimedean step: T2 compactness of an interval, and a countable union of null sets
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- In a chart a `C¹` curve is Lipschitz near each time. -/
lemma exists_lipschitz_coord [IsManifold I ∞ M] {b : ℝ → M} {a c : ℝ}
    (hb : ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc a c)) {t₀ : ℝ} (ht : t₀ ∈ Icc a c) {x₀ : M}
    (hx : b t₀ ∈ (extChartAt I x₀).source) :
    ∃ C : ℝ≥0, ∃ U ∈ 𝓝[Icc a c] t₀, LipschitzOnWith C (fun t => extChartAt I x₀ (b t)) U := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞)
    (WithTop.coe_le_coe.2 (le_top : (1 : ℕ∞) ≤ ⊤))
  have hd : ContDiffWithinAt ℝ 1 (fun t => extChartAt I x₀ (b t)) (Icc a c) t₀ := by
    have h1 : ContMDiffAt I 𝓘(ℝ, E3) 1 (extChartAt I x₀) (b t₀) :=
      contMDiffAt_extChartAt' (by simpa using hx)
    exact contMDiffWithinAt_iff_contDiffWithinAt.1 (h1.comp_contMDiffWithinAt t₀ (hb t₀ ht))
  exact hd.exists_lipschitzOnWith (convex_Icc a c)

variable [MeasurableSpace M] {ν : Measure M}

/-- **From near each time to the whole curve.** -/
theorem null_of_near {R : M → M → Prop}
    (h : ∀ (b : ℝ → M) (a c : ℝ), ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc a c) → ∀ t₀ ∈ Icc a c,
      ∃ U ∈ 𝓝[Icc a c] t₀, ν {x | ∃ t ∈ U, R x (b t)} = 0)
    {b : ℝ → M} {L : ℝ} (hb : PiecewiseC1 I b L) : ν {x | ∃ t ∈ Icc 0 L, R x (b t)} = 0 := by
  have hI : ∀ (b : ℝ → M) (a c : ℝ), ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc a c) →
      ν {x | ∃ t ∈ Icc a c, R x (b t)} = 0 := by
    intro b a c hb
    refine isCompact_Icc.induction_on (p := fun T => ν {x | ∃ t ∈ T, R x (b t)} = 0) ?_ ?_ ?_ ?_
    · simp
    · intro S T hST hT
      refine measure_mono_null (t := {x | ∃ t ∈ T, R x (b t)}) ?_ hT
      rintro x ⟨t, ht, e⟩
      exact ⟨t, hST ht, e⟩
    · intro S T hS hT
      refine measure_mono_null ?_ (measure_union_null hS hT)
      rintro x ⟨t, ht | ht, e⟩
      · exact Or.inl ⟨t, ht, e⟩
      · exact Or.inr ⟨t, ht, e⟩
    · exact fun t ht => h b a c hb t ht
  obtain ⟨S, hS⟩ := hb
  let Q : Set (ℚ × ℚ) := {q | 0 ≤ (q.1 : ℝ) ∧ (q.1 : ℝ) < q.2 ∧ (q.2 : ℝ) ≤ L ∧
    Disjoint (Ioo (q.1 : ℝ) q.2) (S : Set ℝ)}
  let P : Set ℝ := ({0, L} : Set ℝ) ∪ S
  have hP : P.Countable := ((countable_singleton L).insert 0).union S.countable_toSet
  have h1 : ∀ p : ℝ, ν {x | R x (b p)} = 0 := fun p => by
    refine measure_mono_null ?_ (hI (fun _ => b p) 0 1 contMDiffOn_const)
    exact fun x e => ⟨0, by simp, e⟩
  have h2 : ν (⋃ p ∈ P, {x | R x (b p)}) = 0 := (measure_biUnion_null_iff hP).2 fun p _ => h1 p
  have h3 : ν (⋃ q ∈ Q, {x | ∃ t ∈ Icc (q.1 : ℝ) q.2, R x (b t)}) = 0 :=
    (measure_biUnion_null_iff (to_countable Q)).2 fun q hq =>
      hI b _ _ (hS _ _ hq.1 hq.2.1 hq.2.2.1 hq.2.2.2)
  refine measure_mono_null ?_ (measure_union_null h2 h3)
  rintro x ⟨t, ht, e⟩
  by_cases htP : t ∈ P
  · exact Or.inl (mem_iUnion₂.2 ⟨t, htP, e⟩)
  have h0 : 0 < t := lt_of_le_of_ne ht.1 fun h => htP (Or.inl (Or.inl h.symm))
  have hL : t < L := lt_of_le_of_ne ht.2 fun h => htP (Or.inl (Or.inr h))
  have hn : Ioo 0 L ∩ (S : Set ℝ)ᶜ ∈ 𝓝 t :=
    inter_mem (Ioo_mem_nhds h0 hL) (S.finite_toSet.isClosed.isOpen_compl.mem_nhds
      fun h => htP (Or.inr h))
  obtain ⟨u, v, ⟨hu, hv⟩, huv⟩ := mem_nhds_iff_exists_Ioo_subset.1 hn
  obtain ⟨q1, h4, h5⟩ := exists_rat_btwn hu
  obtain ⟨q2, h6, h7⟩ := exists_rat_btwn hv
  have hsub : Ioo (q1 : ℝ) q2 ⊆ Ioo u v := Ioo_subset_Ioo h4.le h7.le
  have g1 := (huv ⟨h4, h5.trans hv⟩).1
  have g2 := (huv ⟨hu.trans h6, h7⟩).1
  refine Or.inr (mem_iUnion₂.2 ⟨(q1, q2), ⟨g1.1.le, h5.trans h6, g2.2.le, ?_⟩, t,
    ⟨h5.le, h6.le⟩, e⟩)
  exact disjoint_left.2 fun z hz => (huv (hsub hz)).2

end MathlibExt.KhesinClosed
