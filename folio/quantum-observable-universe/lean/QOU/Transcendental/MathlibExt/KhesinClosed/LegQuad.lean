import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops

/-!
# Linking numbers with the quadrilaterals of the end loops

The linking numbers of the unit loops with the quadrilaterals have a bound with a bounded mean
(`leg_quad`), and the linking numbers of two quadrilaterals are bounded (`quad_quad`): two straight
segments have an absolute Gauss integral of at most `1/2`.

Archimedean step: T2 the kernel `1/r²` is integrable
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

section quads

variable (hμ : IsVolumeForm μ) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

omit [BorelSpace M] [IsManifold I ∞ M] in
include hk hρ in
lemma quad_in (A B z : R3) (x' x : M) (i : Fin 4) : (∀ t ∈ Icc (0 : ℝ) 1,
    quad k ρ A B z x' x i t ∈ k.source ∧ nrm (k (quad k ρ A B z x' x i t)) ≤ bd A B z) ∧
      ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
        nrm (deriv (fun t => k (quad k ρ A B z x' x i t)) t) ≤ 2 * bd A B z := by
  obtain ⟨p, q, hp, hq, h1⟩ := quad_seg hρ A B z x' x i
  rw [h1]
  refine ⟨fun t ht => ⟨hk.symm_mem _, ?_⟩, Eventually.of_forall fun t _ => ?_⟩
  · rw [chart_cseg hk.target]; exact nrm_segment_le hp hq ht
  · rw [deriv_cseg hk.target, sub_eq_add_neg]
    have := nrm_add_le q (-p)
    rw [nrm_neg] at this
    linarith

lemma bd_nonneg (A B z : R3) : 0 ≤ bd A B z := by
  unfold bd; linarith [nrm_nonneg A, nrm_nonneg B, nrm_nonneg z]

omit [BorelSpace M] in
include hμ hk hρ in
/-- **The linking numbers of two quadrilaterals** are bounded. -/
theorem quad_quad (A B z z' : R3) (x' x y' y : M) (n : ℤ) (hn : Link μ
    (bdry (quad k ρ A B z x' x 0) (quad k ρ A B z x' x 1) (quad k ρ A B z x' x 2)
      (quad k ρ A B z x' x 3))
    (bdry (quad k ρ A B z' y' y 0) (quad k ρ A B z' y' y 1) (quad k ρ A B z' y' y 2)
      (quad k ρ A B z' y' y 3)) n) : ENNReal.ofReal |(n : ℝ)| ≤ 64 := by
  have hq := quad_smooth (ρ := ρ) hk A B z x' x
  have h1 := link_cell_gauss (ρ := bd A B z') (E := 2 * bd A B z') hμ hk
    (mul_nonneg zero_le_two (bd_nonneg A B z')) (lt_add_one _)
    (isLoop_bdry (quad_ends A B z x' x) (hq 0) (hq 1) (hq 2) (hq 3))
    (e := quad k ρ A B z' y' y) (quad_ends A B z' y' y) (quad_smooth hk A B z' y' y)
    (fun i => (quad_in hk hρ A B z' y' y i).1) (fun i => (quad_in hk hρ A B z' y' y i).2) hn
  refine h1.trans ?_
  have h2 : ∀ i j, absGauss k (bd A B z' + 4 * (2 * bd A B z') + 1) (quad k ρ A B z x' x j)
      (quad k ρ A B z' y' y i) ≤ 1 := fun i j => by
    obtain ⟨p, q, -, -, h1⟩ := quad_seg hρ A B z' y' y i
    obtain ⟨p', q', -, -, h2⟩ := quad_seg hρ A B z x' x j
    rw [h1, h2]
    refine (absGauss_cseg_le hk.target _ _ _ _ _).trans ?_
    rw [ENNReal.ofReal_le_one]; norm_num
  calc _ ≤ 4 * ∑ _i : Fin 4, (4 : ℝ≥0∞) := by
        refine mul_le_mul_left' (Finset.sum_le_sum fun i _ => ?_) _
        rw [bdry, absGauss_jn_left, absGauss_jn_left, absGauss_jn_left, absGauss_rev_left,
          absGauss_rev_left]
        refine (add_le_add (add_le_add (h2 i 0) (h2 i 1)) (add_le_add (h2 i 2) (h2 i 3))).trans ?_
        norm_num
    _ = _ := by simp; norm_num

end quads

variable [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

/-- The bound for a unit loop and a quadrilateral. -/
def legF (k : OpenPartialHomeomorph M R3) (R : ℝ) (b₁ b₂ : ℝ≥0∞) (g : ℝ → M → M) (ρ : M → ℝ → M)
    (e : ℝ → Fin 4 → M → ℝ → M) (p : ℝ) (T : ℝ) (w : M × M) : ℝ≥0∞ :=
  4 * ∑ i : Fin 4, (b₁ * dbl k R (orb g p w.1) (e T i w.2) +
    ((b₂ * dbl k R (ρ (g p w.1)) (e T i w.2) + 1) + (b₂ * dbl k R (ρ w.1) (e T i w.2) + 1)))

include hμ hk hρ in
omit [CompactSpace M] [BorelSpace M] in
/-- The bound at one pair of points. -/
lemma leg_quad_le {g : ℝ → M → M} (A B z z' : R3) {R : ℝ}
    (hR : bd A B z' + 4 * (2 * bd A B z') + 1 = R) {A₁ A₂ : ℝ} {p : ℝ} {x : M} (T : ℝ) (y : M)
    (hl : IsLoop I (legLoop g (cone k ρ z) p x)) (ho : PiecewiseC1 I (orb g p x) 1)
    (a1 : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
      chartGauge (I := I) k R (orb g p x t) (vel (orb g p x) t) ≤ A₁)
    (a2 : ∀ x, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
      chartGauge (I := I) k R (ρ x t) (vel (ρ x) t) ≤ A₂) {n : ℤ}
    (hn : Link μ (legLoop g (cone k ρ z) p x) (bdry (quad k ρ A B z' (g T y) y 0)
        (quad k ρ A B z' (g T y) y 1) (quad k ρ A B z' (g T y) y 2) (quad k ρ A B z' (g T y) y 3))
            n) :
    ENNReal.ofReal |(n : ℝ)| ≤ legF k R (ENNReal.ofReal (6 * (A₁ * (2 * bd A B z'))))
      (ENNReal.ofReal (6 * (A₂ * (2 * bd A B z')))) g ρ (fun T i y => quad k ρ A B z' (g T y) y i)
        p T (x, y) := by
  have hr := bd_nonneg A B z'
  have hin := fun i => (quad_in hk hρ A B z' (g T y) y i).1
  have hE := fun i => (quad_in hk hρ A B z' (g T y) y i).2
  have hinR : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, quad k ρ A B z' (g T y) y i t ∈ k.source ∧
      nrm (k (quad k ρ A B z' (g T y) y i t)) ≤ R :=
    fun i t ht => ⟨(hin i t ht).1, (hin i t ht).2.trans (by linarith)⟩
  have g2 := fun i x => absGauss_le_kap (continuousOn_of_piecewise (hρ.piecewise x))
      (chart_speed hk (hρ.piecewise x) (a2 x)) (hinR i) (hE i)
  have g3 : ∀ i x, absGauss k R (cone k ρ z x) (quad k ρ A B z' (g T y) y i) ≤
      ENNReal.ofReal (6 * (A₂ * (2 * bd A B z'))) * dbl k R (ρ x) (quad k ρ A B z' (g T y) y i) +
          1 :=
    fun i x => by
      rw [cone, absGauss_jn_left]
      refine add_le_add (g2 i x) ?_
      obtain ⟨p, q, -, -, h1⟩ := quad_seg hρ A B z' (g T y) y i
      rw [h1]
      refine (absGauss_cseg_le hk.target R _ _ _ _).trans ?_
      rw [ENNReal.ofReal_le_one]; norm_num
  refine (link_cell_gauss hμ hk (by positivity) (hR ▸ lt_add_one _ :
    bd A B z' + 4 * (2 * bd A B z') < R) hl (quad_ends A B z' (g T y) y)
      (quad_smooth hk A B z' (g T y) y) hin hE hn).trans
        (mul_le_mul_left' (Finset.sum_le_sum fun i _ => ?_) _)
  rw [legLoop, absGauss_jn_left, absGauss_jn_left, absGauss_rev_left]
  exact add_le_add (absGauss_le_kap (continuousOn_of_piecewise ho) (chart_speed hk ho a1) (hinR i)
    (hE i)) (add_le_add (g3 i (g p x)) (g3 i x))

include hI hμ hν hk in
/-- The double integral of the kernel, for curves that are spread out over the manifold. -/
lemma dom_spread [IsFiniteMeasure ν] (R : ℝ) {P Q : Type*} {s : P → M → ℝ → M} {e : Q → M → ℝ → M}
    (h1 : ∀ p x, ContinuousOn (s p x) (Icc 0 1))
    (h2 : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => s p x t) {c : ℝ≥0∞} (hc : c ≠ ⊤)
    (h3 : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → ν {x | s p x t ∈ A} ≤ c * ν A)
    (h4 : ∀ q, Measurable fun z : M × ℝ => e q z.1 (cut z.2)) :
    Dom ν fun p q w => dbl k R (s p w.1) (e q w.2) := by
  obtain ⟨D, hD, hdbl⟩ := mean_dbl_spread hI hμ hν hk R hc
  refine ⟨D, hD, fun p q => ?_⟩
  have m1 := measurable_cut (h2 p) (h1 p)
  exact ⟨measurable_dbl m1 (h4 q), hdbl _ _ (h2 p) m1 (h4 q) (h3 p)⟩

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
