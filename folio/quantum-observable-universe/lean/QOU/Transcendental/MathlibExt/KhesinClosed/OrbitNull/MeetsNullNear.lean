import QOU.Transcendental.MathlibExt.KhesinClosed.OrbitNull.ChartNull

/-!
# An orbit almost never meets a given curve: `meets_null_near`

One step towards `orbit_meets_null`; see `OrbitNull.lean`.

Archimedean step: T2 meets_null_near
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M}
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

end

end MathlibExt.KhesinClosed
