import QOU.Transcendental.MathlibExt.KhesinClosed.LegQuad.DomSpread

/-!
# Linking numbers with the quadrilaterals of the end loops

The linking numbers of the unit loops with the quadrilaterals have a bound with a bounded mean
(`leg_quad`), and the linking numbers of two quadrilaterals are bounded (`quad_quad`): two straight
segments have an absolute Gauss integral of at most `1/2`.

Archimedean step: T2 leg_quad kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M}
variable [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

include hI hμ hν hk hρ in
/-- **The linking numbers of the unit loops with the quadrilaterals** have a bound with a bounded
mean. -/
theorem leg_quad [IsFiniteMeasure ν] {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M}
    (hg : IsFlow ξ g) (A B z z' : R3) : ∃ F : Icc (0 : ℝ) 1 → ℝ → M × M → ℝ≥0∞, Dom ν F ∧
      ∀ (p : Icc (0 : ℝ) 1) T x y, ∀ n : ℤ,
          Link μ (legLoop g (cone k ρ z) p x) (bdry (quad k ρ A B z' (g T y) y 0)
        (quad k ρ A B z' (g T y) y 1) (quad k ρ A B z' (g T y) y 2) (quad k ρ A B z' (g T y) y 3)) n
            →
          ENNReal.ofReal |(n : ℝ)| ≤ F p T (x, y) := by
  let R := bd A B z' + 4 * (2 * bd A B z') + 1
  have hgm : ∀ t, Measurable (g t) := fun t => (flow_pres h hν hg t).measurable
  obtain ⟨c, hc, hs⟩ := hρ.spread
  have fo := fam_orbit h hν hg (k.symm z)
  have fρ := hρ.fam (k.symm z)
  obtain ⟨A₁, -, a1⟩ := fo.speed _ (isGauge_chart hk R)
  obtain ⟨A₂, -, a2⟩ := fρ.speed _ (isGauge_chart hk R)
  let e : Fin 4 → ℝ → M → ℝ → M := fun i T y => quad k ρ A B z' (g T y) y i
  have hem : ∀ i T, Measurable fun w : M × ℝ => e i T w.1 (cut w.2) := fun i T =>
    measurable_quad hk hρ ((hgm T).comp measurable_fst) measurable_fst A B z' i
      (continuous_cut.measurable.comp measurable_snd)
  have d0 : Dom (P := Icc (0 : ℝ) 1) (Q := ℝ) ν fun _ _ _ => 1 :=
    ⟨ν univ * ν univ, by finiteness, fun _ _ => ⟨measurable_const, by
      rw [lintegral_const, one_mul, ← univ_prod_univ, Measure.prod_prod]⟩⟩
  have d1 := fun i => dom_spread hI hμ hν hk R
    (fun p x => continuousOn_of_piecewise (fo.smooth p x)) fo.meas ENNReal.one_ne_top
      (fun p t _ A hA => by
        rw [one_mul]
        exact ((flow_pres h hν hg _).measure_preimage hA.nullMeasurableSet).le) (hem i)
  have d2 := fun i => dom_spread hI hμ hν hk R (s := fun (p : Icc (0 : ℝ) 1) x => ρ (g p x))
    (fun p x => continuousOn_of_piecewise (hρ.piecewise (g p x)))
      (fun p t ht => (fρ.meas () t ht).comp (hgm p)) hc
        (fun p t ht A hA => by
          have m2 : MeasurableSet {x | ρ x t ∈ A} := fρ.meas () t ht hA
          exact ((flow_pres h hν hg p).measure_preimage m2.nullMeasurableSet).le.trans
            (hs t ht A hA)) (hem i)
  have d3 := fun i => dom_spread hI hμ hν hk R (s := fun (_ : Icc (0 : ℝ) 1) x => ρ x)
    (fun _ x => continuousOn_of_piecewise (hρ.piecewise x)) (fun _ => fρ.meas ()) hc
      (fun _ => hs) (hem i)
  refine ⟨fun p T => legF k R (ENNReal.ofReal (6 * (A₁ * (2 * bd A B z'))))
      (ENNReal.ofReal (6 * (A₂ * (2 * bd A B z')))) g ρ (fun T i y => quad k ρ A B z' (g T y) y i)
        p T, (Dom.sum _ fun i => ((d1 i).const_mul ENNReal.ofReal_ne_top).add
    ((((d2 i).const_mul ENNReal.ofReal_ne_top).add d0).add
      (((d3 i).const_mul ENNReal.ofReal_ne_top).add d0))).const_mul (by norm_num),
        fun p T x y n hn => ?_⟩
  exact leg_quad_le hμ hk hρ A B z z' rfl T y
    ⟨(fam_leg hI hμ hν hk hρ h hg z).smooth p x, legLoop_closed hg.zero
      (fun x => (isPath_cone hk hρ z x).1) _ _⟩ (fo.smooth p x) (a1 p x) (a2 ()) hn

end

end MathlibExt.KhesinClosed
