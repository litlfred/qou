import QOU.Transcendental.MathlibExt.KhesinClosed.CurvePieces
import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Measure.Hausdorff

/-!
# An orbit almost never meets a given curve

`g` is the flow of a field with a potential on a closed `3`-manifold, and `b` a piecewise `C¹`
curve. The points whose orbit meets the curve form a null set (`orbit_meets_null`): they are the
points `g_{-s} (b t)`, a Lipschitz image of a set of the plane.

Archimedean step: T2 the Hausdorff dimension of a Lipschitz image
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A Lipschitz image of a set of the plane is a null set of `ℝ³`. -/
lemma volume_lipschitz_image {f : ℝ × ℝ → E3} {s : Set (ℝ × ℝ)} {C : ℝ≥0}
    (hf : LipschitzOnWith C f s) : volume (f '' s) = 0 := by
  have h1 : dimH (f '' s) < ((3 : ℝ≥0) : ℝ≥0∞) := by
    refine (hf.dimH_image_le.trans (dimH_mono (subset_univ s))).trans_lt ?_
    rw [Real.dimH_univ_eq_finrank]
    simp
    norm_num
  have h2 : (Measure.hausdorffMeasure ((3 : ℝ≥0) : ℝ) : Measure E3) (f '' s) = 0 :=
    hausdorffMeasure_of_dimH_lt h1
  have h3 : ((3 : ℝ≥0) : ℝ) = (Module.finrank ℝ E3 : ℝ) := by simp
  rw [h3] at h2
  exact (Measure.absolutelyContinuous_isAddHaarMeasure volume
    (Measure.hausdorffMeasure (Module.finrank ℝ E3 : ℝ))) h2

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M}

/-- A set that is null in a chart is null. -/
lemma chart_null (hν : IsVolumeMeasure μ ν) (x₀ : M) {C : Set E3} (hC : volume C = 0) :
    ν ((extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' C) = 0 := by
  have ho : IsOpen (extChartAt I x₀).source := isOpen_extChartAt_source x₀
  have hm : AEMeasurable (extChartAt I x₀) (ν.restrict (extChartAt I x₀).source) :=
    (continuousOn_extChartAt x₀).aemeasurable ho.measurableSet
  have h1 : (ν.restrict (extChartAt I x₀).source).map (extChartAt I x₀) C = 0 := by
    rw [hν x₀]
    refine ((withDensity_absolutelyContinuous _ _).trans Measure.absolutelyContinuous_restrict) hC
  have h2 := le_antisymm ((Measure.le_map_apply hm C).trans h1.le) (zero_le _)
  rwa [Measure.restrict_apply' ho.measurableSet, inter_comm] at h2

variable [IsManifold I ∞ M] [T2Space M] [CompactSpace M] {ξ : Field I M} {g : ℝ → M → M}

/-- The points whose orbit meets the curve `b` at a time in `T`. -/
def meets (g : ℝ → M → M) (b : ℝ → M) (T : Set ℝ) : Set M := {x | ∃ s, ∃ t ∈ T, g s x = b t}

/-- Near one time of the curve. -/
lemma meets_null_near (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g)
    {b : ℝ → M} {a c : ℝ} (hb : ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc a c)) {t₀ : ℝ} (ht : t₀ ∈ Icc a c) :
    ∃ U ∈ 𝓝[Icc a c] t₀, ν (meets g b U) = 0 := by
  obtain ⟨r, Y, K, Ξ, G, w, F, V, hV, hx, hVs, ε, hε, hbox⟩ := exists_flow_box h hg (b t₀)
  set e := extChartAt I (b t₀)
  obtain ⟨C, U, hU, hL⟩ := exists_lipschitz_coord hb ht (mem_extChartAt_source (I := I) (b t₀))
  have hbV : b ⁻¹' V ∈ 𝓝[Icc a c] t₀ :=
    (hb.continuousOn t₀ ht).preimage_mem_nhdsWithin (hV.mem_nhds hx)
  refine ⟨U ∩ b ⁻¹' V, inter_mem hU hbV, ?_⟩
  set W := U ∩ b ⁻¹' V
  let f : ℝ × ℝ → E3 := fun p => G p.1 (e (b p.2))
  have hf : LipschitzOnWith (Real.toNNReal Ξ + Real.toNNReal (Real.exp (K * ε)) * C) f
      (Ioo (-ε) ε ×ˢ W) := by
    refine LipschitzOnWith.of_dist_le_mul fun p hp q hq => ?_
    have d1 : dist (f p) (G q.1 (e (b p.2))) ≤ Real.toNNReal Ξ * dist p.1 q.1 :=
      (lipschitz_time F.flow.deriv F.flow.bound _).dist_le_mul p.1 q.1
    have d2 : dist (G q.1 (e (b p.2))) (f q) ≤ Real.toNNReal (Real.exp (K * ε)) *
        (C * dist p.2 q.2) := by
      refine ((lipschitz_space F.flow.zero F.flow.deriv F.flow.lipschitz q.1).dist_le_mul _ _).trans
        (mul_le_mul ?_ (hL.dist_le_mul _ hp.2.1 _ hq.2.1) dist_nonneg (by positivity))
      exact NNReal.coe_le_coe.2 (Real.toNNReal_le_toNNReal (Real.exp_le_exp.2
        (mul_le_mul_of_nonneg_left (abs_lt.2 hq.1).le K.2)))
    refine (dist_triangle _ (G q.1 (e (b p.2))) _).trans ((add_le_add d1 d2).trans ?_)
    have h1 : dist p.1 q.1 ≤ dist p q := le_max_left _ _
    have h2 : dist p.2 q.2 ≤ dist p q := le_max_right _ _
    push_cast
    rw [add_mul, mul_assoc]
    gcongr
  -- the points that reach the curve in a short time
  let N : Set M := {z | ∃ s, |s| < ε ∧ ∃ t ∈ W, g s z = b t}
  have hN : ν N = 0 := by
    refine measure_mono_null (fun z hz => ?_) (chart_null hν (b t₀) (volume_lipschitz_image hf))
    obtain ⟨s, hs, t, ht, hz⟩ := hz
    have hs' : |(-s)| < ε := by rwa [abs_neg]
    have h1 := hbox (b t) ht.2 (-s) hs'
    rw [← hz, flow_neg_cancel h hg] at h1
    refine ⟨h1.1, (-s, t), ⟨abs_lt.1 hs', ht⟩, ?_⟩
    simp only [f]
    rw [← hz]
    exact h1.2.1.symm
  refine measure_mono_null (t := ⋃ n : ℤ, g (n * (ε / 2)) ⁻¹' N) ?_
    (measure_iUnion_null fun n => (flow_pres h hν hg _).quasiMeasurePreserving.preimage_null hN)
  rintro x ⟨s, t, ht, hx⟩
  refine mem_iUnion.2 ⟨⌊s / (ε / 2)⌋, s - ⌊s / (ε / 2)⌋ * (ε / 2), ?_, t, ht, ?_⟩
  · have h2 : 0 < ε / 2 := by linarith
    have h3 := Int.floor_le (s / (ε / 2))
    have h4 := Int.lt_floor_add_one (s / (ε / 2))
    rw [le_div_iff₀ h2] at h3
    rw [div_lt_iff₀ h2] at h4
    rw [abs_lt]
    constructor <;> linarith
  · rw [← flow_add_manifold h hg, sub_add_cancel, hx]

/-- **An orbit almost never meets a given curve.** -/
theorem orbit_meets_null (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g)
    {b : ℝ → M} {L : ℝ} (hb : PiecewiseC1 I b L) : ν (meets g b (Icc 0 L)) = 0 := by
  have e : ∀ (b : ℝ → M) (T : Set ℝ), meets g b T = {x | ∃ t ∈ T, ∃ s, g s x = b t} := by
    intro b T
    ext x
    exact ⟨fun ⟨s, t, ht, h⟩ => ⟨t, ht, s, h⟩, fun ⟨t, ht, s, h⟩ => ⟨s, t, ht, h⟩⟩
  rw [e]
  refine null_of_near (R := fun x p => ∃ s, g s x = p) (fun b a c hb t₀ ht => ?_) hb
  obtain ⟨U, hU, h0⟩ := meets_null_near h hν hg hb ht
  exact ⟨U, hU, by rw [← e]; exact h0⟩

end

end MathlibExt.KhesinClosed
