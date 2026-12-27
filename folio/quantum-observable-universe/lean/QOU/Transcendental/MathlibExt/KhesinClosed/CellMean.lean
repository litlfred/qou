import QOU.Transcendental.MathlibExt.KhesinClosed.CellMean.MeanUnitTime

/-!
# The mean linking number with a small loop

The unit loop `legLoop g C 1 y` runs along the orbit of `y` for the time one, and is closed through
a point `m` by paths `C`. The mean over `y` of its linking number with a small loop `b` in a chart
is the integral along `b` of a potential of the field (`cell_mean`). The parts of the angle along
the closing paths cancel in the mean, because the flow preserves the volume (`coboundary_mean`).

Archimedean step: T2 cell_mean kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {ξ : Field I M} {g : ℝ → M → M}

/-- **The mean linking number of the unit loops with a small loop.** -/
theorem cell_mean [SimplyConnectedSpace M] (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν)
    (hg : IsFlow ξ g) {α : OneForm I M} (hα : IsPotential μ ξ α) {m : M} {C : M → ℝ → M}
    (hC : Fam I ν m fun (_ : Unit) y => C y) (hC0 : ∀ y, C y 0 = y) (hC1 : ∀ y, C y 1 = m)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    {b : ℝ → M} (hb : IsLoop I b) (hbk : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ k.source)
    (hbm : ∀ t ∈ Icc (0 : ℝ) 1, b t ≠ m) {L : M → ℝ} (hL : AEStronglyMeasurable L ν)
    (hLn : ∀ᵐ y ∂ν, ∀ n : ℤ, Link μ (legLoop g C 1 y) b n → L y = n) :
    Integrable L ν ∧ ∫ y, L y ∂ν = ∫ t in Ioc (0 : ℝ) 1, α (b t) (vel b t) := by
  have hμ := h.volume
  have hI := h.interior
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
  let η := fun t => k (b t)
  have hη : ClosedCurve 1 η := closedCurve_chart hk hb hbk
  obtain ⟨ρ, B, hB0, hρ, hB⟩ := exists_bounds hη
  let R := ρ + B + 1
  have hR : ρ + B < R := by simp [R]
  obtain ⟨f1, f2⟩ := integral_fluxDens hμ hν h.smooth hα hk hx hσ hb.piecewise hbk hη
  obtain ⟨o1, o2⟩ := mean_unit_time h hν hg f1
  let ℓ : M → ℝ := fun y => (2 * Real.pi)⁻¹ * flatTurn k η (C y)
  have hCb : ∀ᵐ y ∂ν, Apart (C y) b := hC.misses () b hb.piecewise hbm
  have hσ2 : ((σ : ℤ) : ℝ) * ((σ : ℤ) : ℝ) = 1 := by
    cases σ <;> simp at hσ0 ⊢
  -- the bound for the closing paths
  obtain ⟨F, hF, hFi, hℓ⟩ : ∃ F : M → ℝ≥0∞, Measurable F ∧ ∫⁻ y, F y ∂ν ≠ ⊤ ∧
      ∀ᵐ y ∂ν, ENNReal.ofReal |ℓ y| ≤ F y := by
    obtain ⟨A, -, hA⟩ := hC.speed _ (isGauge_chart hk R)
    have hbc := continuousOn_of_piecewise hb.piecewise
    have hoff := offFam_curve (ν := ν) (Q := Unit) hbc hbm
    have m1 : Measurable fun z : M × ℝ => C z.1 (cut z.2) := measurable_cut (hC.meas ())
      fun y => continuousOn_of_piecewise (hC.smooth () y)
    have m2 : Measurable fun z : M × ℝ => b (cut z.2) :=
      (hbc.comp_continuous continuous_cut cut_mem).measurable.comp measurable_snd
    obtain ⟨K, hK, h1⟩ := mean_dbl hI hμ hν hC hoff.off hoff.meas (fun _ => m1) (fun _ => m2) hk R
    have m4 : Measurable fun z : M × M => dbl k R (C z.1) b :=
        measurable_dbl (e := fun _ => b) m1 m2
    have m3 : Measurable fun y => dbl k R (C y) b := m4.comp (measurable_id.prodMk measurable_id)
    have hfin : ∫⁻ y, dbl k R (C y) b ∂ν ≠ ⊤ := by
      have h2 := h1 () ()
      rw [lintegral_prod _ m4.aemeasurable] at h2
      simp only [lintegral_const] at h2
      rw [lintegral_mul_const _ m3] at h2
      rcases eq_or_ne (ν univ) 0 with h0 | h0
      · rw [Measure.measure_univ_eq_zero.1 h0]; simp
      · exact fun h3 => hK (top_le_iff.1 (by rwa [h3, ENNReal.top_mul h0] at h2))
    let c := ENNReal.ofReal (2 * Real.pi)⁻¹ * (ENNReal.ofReal (8 * Real.pi) *
      ENNReal.ofReal (6 * (A * B)))
    refine ⟨fun y => c * dbl k R (C y) b, m3.const_mul _, ?_, ?_⟩
    · rw [lintegral_const_mul _ m3]
      exact ENNReal.mul_ne_top (by simp only [c]; finiteness) hfin
    · filter_upwards [hCb] with y hy
      have h3 := flatTurn_le hk hη hbk (hC.smooth () y) hy hρ hB0 hB hR
      have h4 := absGauss_le_kap (k := k) (R := R) (continuousOn_of_piecewise (hC.smooth () y))
        (chart_speed hk (hC.smooth () y) (hA () y))
        (fun t ht => ⟨hbk t ht, (hρ t ht).trans (by linarith)⟩) (E := B) (by
          rw [Measure.restrict_congr_set Ioc_ae_eq_Icc, ae_restrict_iff' measurableSet_Icc] at hB
          exact hB)
      simp only [ℓ]
      rw [abs_mul, abs_of_pos (by positivity), ENNReal.ofReal_mul (by positivity), mul_assoc,
        mul_assoc]
      exact mul_le_mul_left' (h3.trans (mul_le_mul_left' h4 _)) _
  have hsplit : ∀ᵐ y ∂ν, ((σ : ℤ) : ℝ) * L y - ∫ s in (0 : ℝ)..1, fluxDens ξ k η (g s y) =
      ℓ (g 1 y) - ℓ y := by
    have e1 : (⟨1, right_mem_Icc.2 zero_le_one⟩ : Icc (0 : ℝ) 1).1 = 1 := rfl
    filter_upwards [hLn, hCb, (flow_pres h hν hg 1).quasiMeasurePreserving.ae hCb,
      (fam_orbit h hν hg m).misses ⟨1, right_mem_Icc.2 zero_le_one⟩ b hb.piecewise hbm]
      with y c1 c2 c3 c4
    have p1 : PiecewiseC1 I (orb g 1 y) 1 :=
      (fam_orbit h hν hg m).smooth ⟨1, right_mem_Icc.2 zero_le_one⟩ y
    have c4 : Apart (orb g 1 y) b := c4
    have p2 := hC.smooth () (g 1 y)
    have p3 := hC.smooth () y
    have j1 : C (g 1 y) 1 = rev 1 (C y) 0 := by rw [hC1, rev, sub_zero, hC1]
    have p4 := piecewiseC1_jn p2 (piecewiseC1_rev p3) j1
    have j2 : orb g 1 y 1 = jn (C (g 1 y)) (rev 1 (C y)) 0 := by rw [jn_zero, hC0, orb, one_mul]
    have pV : IsLoop I (legLoop g C 1 y) :=
      ⟨piecewiseC1_jn p1 p4 j2, legLoop_closed hg.zero hC0 1 y⟩
    let S : Set M := {x | ∀ t ∈ Icc (0 : ℝ) 1, x ≠ b t}
    have s3 : ∀ t ∈ Icc (0 : ℝ) 1, rev 1 (C y) t ∈ S := rev_mem (A := S) c2
    have s4 : ∀ t ∈ Icc (0 : ℝ) 1, jn (C (g 1 y)) (rev 1 (C y)) t ∈ S := jn_mem (A := S) c3 s3
    have sV : Apart (legLoop g C 1 y) b := jn_mem (A := S) c4 s4
    have hdk : ∀ c : ℝ → M, Apart c b → ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        c s ≠ k.symm (η t) := fun c hc s hs t ht => by
      rw [k.left_inv (hbk t ht)]; exact hc s hs t ht
    obtain ⟨n, hn⟩ := exists_link hI hμ pV hb sV
    have w1 := (hn.eq_windingNo hk hσ0 hσ hb hbk).2
    have w2 := flatTurn_loop hk.target hη (continuousOn_of_piecewise pV.piecewise) (hdk _ sV)
      pV.closed
    have w3 : flatTurn k η (legLoop g C 1 y) = flatTurn k η (orb g 1 y) +
        (flatTurn k η (C (g 1 y)) + - flatTurn k η (C y)) := by
      rw [legLoop, flatTurn_jn hk.target hη (continuousOn_of_piecewise p1) (hdk _ c4) j2
        (continuousOn_of_piecewise p4) (hdk _ s4), flatTurn_jn hk.target hη
          (continuousOn_of_piecewise p2) (hdk _ c3) j1 (continuousOn_rev
            (continuousOn_of_piecewise p3)) (hdk _ s3), flatTurn_rev hk.target hη
              (continuousOn_of_piecewise p3) (hdk _ c2)]
    have e2 : orb g 1 y = fun s => g s y := funext fun s => by rw [orb, one_mul]
    have w4 := flatTurn_orbit hk hη p1 (ξ := ξ) (by rw [e2]; exact hg.deriv y) (hdk _ c4) hρ hB0 hB
        hR
    rw [e2] at w4
    rw [w3, e2, w4] at w2
    have hp := Real.pi_pos.ne'
    rw [c1 n hn, w1, ← mul_assoc, hσ2, one_mul]
    simp only [ℓ]
    field_simp
    linarith
  obtain ⟨d1, d2⟩ := coboundary_mean (flow_pres h hν hg 1) ((hL.const_mul _).sub o1.1) hF hFi hℓ
    hsplit
  have hσL : Integrable (fun y => ((σ : ℤ) : ℝ) * L y) ν := by
    refine (d1.add o1).congr (Eventually.of_forall fun y => ?_)
    simp
  have hLi : Integrable L ν := by
    refine (hσL.const_mul ((σ : ℤ) : ℝ)).congr (Eventually.of_forall fun y => ?_)
    beta_reduce; rw [← mul_assoc, hσ2, one_mul]
  refine ⟨hLi, ?_⟩
  have d3 : ((σ : ℤ) : ℝ) * ∫ y, L y ∂ν = ∫ x, fluxDens ξ k η x ∂ν := by
    rw [← o2, ← sub_eq_zero, ← integral_const_mul, ← integral_sub hσL o1]; exact d2
  rw [f2] at d3
  have d4 := congrArg (fun r => ((σ : ℤ) : ℝ) * r) d3
  beta_reduce at d4
  rwa [← mul_assoc, ← mul_assoc, hσ2, one_mul, one_mul] at d4

end

end MathlibExt.KhesinClosed
