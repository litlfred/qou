import QOU.Transcendental.MathlibExt.UpperPrimitive.AbsArcPrimeLe
import QOU.Transcendental.MathlibExt.UpperPrimitive.ArcGe
import QOU.Transcendental.MathlibExt.UpperPrimitive.ContinuousOnArcPrime
import QOU.Transcendental.MathlibExt.UpperPrimitive.ContinuousPt
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingBound
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingDerivBound
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingPrimBound
import QOU.Transcendental.MathlibExt.UpperPrimitive.HasDerivAtArc
import QOU.Transcendental.MathlibExt.UpperPrimitive.HasDerivAtCurve
import QOU.Transcendental.MathlibExt.UpperPrimitive.IntegrableOnStrip
import QOU.Transcendental.MathlibExt.UpperPrimitive.IsOpenUpper
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtRe
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Green's formula above the unit circle

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 green
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

variable {u h : ℂ → ℂ}

/-- **Green's formula above the unit circle**, for `conj u · v` with `u` holomorphic and
`v = ∫_z^{i∞} h`. -/
theorem green (hu : Decaying u) (hh : Decaying h) :
    (∀ x ∈ Icc (-(1 / 2) : ℝ) (1 / 2),
      IntegrableOn (fun t => conj (u (pt x t)) * prim h (pt x t)) (Ioi 0)) ∧
    IntervalIntegrable (fun x : ℝ => (arc' x + I) * (conj (u (pt x 0)) * prim h (pt x 0))) volume
      (-(1 / 2)) (1 / 2) ∧
    IntegrableOn (fun p : ℝ × ℝ => conj (u (pt p.1 p.2)) * h (pt p.1 p.2))
      (Icc (-(1 / 2)) (1 / 2) ×ˢ Ioi 0) ∧
    -2 * ∫ p in Icc (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ), conj (u (pt p.1 p.2)) * h (pt p.1 p.2)
      = (∫ t in Ioi (0 : ℝ), (conj (u (pt (1 / 2) t)) * prim h (pt (1 / 2) t)
          - conj (u (pt (-(1 / 2)) t)) * prim h (pt (-(1 / 2)) t)))
        + ∫ x in (-(1 / 2) : ℝ)..(1 / 2), (arc' x + I) * (conj (u (pt x 0)) * prim h (pt x 0)) := by
  set J := Icc (-(1 / 2) : ℝ) (1 / 2)
  have half : (0 : ℝ) < 1 / 2 := by norm_num
  have hJ : ∀ {x}, x ∈ J → |x| ≤ 1 / 2 := fun hx => abs_le.mpr hx
  have him : ∀ {x t : ℝ}, x ∈ J → 0 ≤ t → 1 / 2 ≤ (pt x t).im := fun hx ht => by
    rw [pt_im]; linarith [arc_ge hx]
  have hpos : ∀ {x t : ℝ}, x ∈ J → 0 ≤ t → 0 < (pt x t).im := fun hx ht =>
    lt_of_lt_of_le half (him hx ht)
  have hexp : ∀ {x t : ℝ}, x ∈ J → 0 ≤ t → Real.exp (-(pt x t).im) ≤ Real.exp (-t) :=
    fun hx ht => Real.exp_le_exp.mpr (by rw [pt_im]; linarith [arc_ge hx])
  have hexp1 : ∀ {x t : ℝ}, x ∈ J → 0 ≤ t → Real.exp (-(pt x t).im) ≤ 1 := fun hx ht =>
    Real.exp_le_one_iff.mpr (by linarith [hpos hx ht])
  obtain ⟨U, hU0, hU⟩ := hu.bound (1 / 2) half
  obtain ⟨U', hU'0, hU'⟩ := hu.deriv_bound (1 / 2) half
  obtain ⟨A, hA0, hA⟩ := hh.bound (1 / 2) half
  obtain ⟨P, hP0, hP⟩ := hh.prim_bound (1 / 2) half
  have bd : ∀ {F : ℂ → ℂ} {C : ℝ}, 0 ≤ C →
      (∀ z : ℂ, |z.re| ≤ 1 / 2 → 1 / 2 ≤ z.im → ‖F z‖ ≤ C * Real.exp (-z.im)) →
      ∀ {x t : ℝ}, x ∈ J → 0 ≤ t → ‖F (pt x t)‖ ≤ C * Real.exp (-t) ∧ ‖F (pt x t)‖ ≤ C :=
    fun hC H x t hx ht => by
      have := H (pt x t) (by rw [pt_re]; exact hJ hx) (him hx ht)
      exact ⟨this.trans (mul_le_mul_of_nonneg_left (hexp hx ht) hC),
        this.trans (mul_le_of_le_one_right hC (hexp1 hx ht))⟩
  -- derivatives
  have du : ∀ z : ℂ, 0 < z.im → HasDerivAt u (deriv u z) z := fun z hz =>
    (hu.diff.differentiableAt (isOpen_upper.mem_nhds hz)).hasDerivAt
  have hptx : ∀ {x : ℝ} (t : ℝ), x ∈ J → HasDerivAt (fun x => pt x t) (1 + arc' x * I) x :=
    fun {x} t hx => by
      have h1 := ((hasDerivAt_arc hx).add_const t).ofReal_comp
      exact (ofRealCLM.hasDerivAt (x := x)).add (h1.mul_const I)
  have hptt : ∀ x t : ℝ, HasDerivAt (fun t => pt x t) I t := fun x t => by
    have h1 := ((hasDerivAt_id t).const_add (arc x)).ofReal_comp
    simpa [pt] using (h1.mul_const I).const_add (x : ℂ)
  -- the two partial derivatives
  set ψ : ℝ → ℝ → ℂ := fun x t => conj (u (pt x t)) * prim h (pt x t)
  set ψx : ℝ → ℝ → ℂ := fun x t => conj (deriv u (pt x t) * (1 + arc' x * I)) * prim h (pt x t)
    + conj (u (pt x t)) * (-h (pt x t) * (1 + arc' x * I))
  set ψt : ℝ → ℝ → ℂ := fun x t => conj (deriv u (pt x t) * I) * prim h (pt x t)
    + conj (u (pt x t)) * (-h (pt x t) * I)
  have hψx : ∀ {x t : ℝ}, x ∈ J → 0 ≤ t → HasDerivAt (fun x => ψ x t) (ψx x t) x := fun hx ht =>
    hasDerivAt_curve (hptx _ hx) (du _ (hpos hx ht)) (hh.hasDerivAt_prim (hpos hx ht))
  have hψt : ∀ {x t : ℝ}, x ∈ J → 0 ≤ t → HasDerivAt (fun t => ψ x t) (ψt x t) t := fun hx ht =>
    hasDerivAt_curve (hptt _ _) (du _ (hpos hx ht)) (hh.hasDerivAt_prim (hpos hx ht))
  have hpde : ∀ x t : ℝ, -2 * (conj (u (pt x t)) * h (pt x t))
      = ψx x t - (arc' x + I) * ψt x t := fun x t => by
    simp only [ψx, ψt, map_mul, map_add, map_one, conj_I, conj_ofReal]
    linear_combination (conj (u (pt x t)) * h (pt x t) + conj (deriv u (pt x t)) * prim h (pt x t)
      ) * (-1 - 0) * I_mul_I
  have hn1 : ∀ {x}, x ∈ J → ‖(1 + arc' x * I : ℂ)‖ ≤ 2 := fun {x} hx => by
    refine (norm_add_le _ _).trans ?_
    rw [norm_one, norm_mul, norm_I, mul_one, norm_real, Real.norm_eq_abs]
    linarith [abs_arc'_le hx]
  set K := U' * 2 * P + U * (A * 2)
  have hest : ∀ {x t : ℝ} {c : ℂ}, x ∈ J → 0 ≤ t → ‖c‖ ≤ 2 →
      ‖conj (deriv u (pt x t) * c) * prim h (pt x t) + conj (u (pt x t)) * (-h (pt x t) * c)‖
        ≤ K * Real.exp (-t) := fun {x t c} hx ht hc => by
    refine (norm_add_le _ _).trans ?_
    simp only [norm_mul, norm_conj, norm_neg]
    have a1 := (bd hU'0 hU' hx ht).2
    have a2 := (bd hP0 hP hx ht).1
    have a3 := (bd hU0 hU hx ht).2
    have a4 := (bd hA0 hA hx ht).1
    calc _ ≤ U' * 2 * (P * Real.exp (-t)) + U * (A * Real.exp (-t) * 2) := by gcongr
      _ = _ := by ring
  -- continuity
  have hmaps : MapsTo (fun p : ℝ × ℝ => pt p.1 p.2) (J ×ˢ Ici 0) {z | 0 < z.im} :=
    fun p hp => hpos hp.1 hp.2
  have cu : ContinuousOn (fun p : ℝ × ℝ => u (pt p.1 p.2)) (J ×ˢ Ici 0) :=
    hu.diff.continuousOn.comp continuous_pt.continuousOn hmaps
  have cu' : ContinuousOn (fun p : ℝ × ℝ => deriv u (pt p.1 p.2)) (J ×ˢ Ici 0) :=
    (hu.diff.deriv isOpen_upper).continuousOn.comp continuous_pt.continuousOn hmaps
  have ch : ContinuousOn (fun p : ℝ × ℝ => h (pt p.1 p.2)) (J ×ˢ Ici 0) :=
    hh.diff.continuousOn.comp continuous_pt.continuousOn hmaps
  have cv : ContinuousOn (fun p : ℝ × ℝ => prim h (pt p.1 p.2)) (J ×ˢ Ici 0) :=
    ContinuousOn.comp (g := prim h) (f := fun p : ℝ × ℝ => pt p.1 p.2) (t := {z : ℂ | 0 < z.im})
      (fun z hz => (hh.hasDerivAt_prim hz).continuousAt.continuousWithinAt)
      continuous_pt.continuousOn hmaps
  have ca : ContinuousOn (fun p : ℝ × ℝ => ((arc' p.1 : ℝ) : ℂ)) (J ×ˢ Ici 0) :=
    continuous_ofReal.comp_continuousOn (continuousOn_arc'.comp continuousOn_fst fun p hp => hp.1)
  have cc : ∀ {F : ℝ × ℝ → ℂ} {s : Set (ℝ × ℝ)}, ContinuousOn F s →
      ContinuousOn (fun p => conj (F p)) s := fun hF => continuous_conj.comp_continuousOn hF
  have cψx : ContinuousOn (fun p : ℝ × ℝ => ψx p.1 p.2) (J ×ˢ Ici 0) :=
    ((cc (cu'.mul (continuousOn_const.add (ca.mul continuousOn_const)))).mul cv).add
      ((cc cu).mul (ch.neg.mul (continuousOn_const.add (ca.mul continuousOn_const))))
  have cψt : ContinuousOn (fun p : ℝ × ℝ => ψt p.1 p.2) (J ×ˢ Ici 0) :=
    ((cc (cu'.mul continuousOn_const)).mul cv).add ((cc cu).mul (ch.neg.mul continuousOn_const))
  have hsub : J ×ˢ Ioi (0 : ℝ) ⊆ J ×ˢ Ici 0 := prod_mono le_rfl Ioi_subset_Ici_self
  have iψx : IntegrableOn (fun p : ℝ × ℝ => ψx p.1 p.2) (J ×ˢ Ioi 0) :=
    integrableOn_strip (cψx.mono hsub) fun p hp => hest hp.1 (le_of_lt hp.2) (hn1 hp.1)
  have hIc : ‖I‖ ≤ 2 := by rw [norm_I]; norm_num
  have hn2 : ∀ {x}, x ∈ J → ‖(arc' x + I : ℂ)‖ ≤ 2 := fun {x} hx => by
    refine (norm_add_le _ _).trans ?_
    rw [norm_I, norm_real, Real.norm_eq_abs]
    linarith [abs_arc'_le hx]
  have iψt : IntegrableOn (fun p : ℝ × ℝ => (arc' p.1 + I) * ψt p.1 p.2) (J ×ˢ Ioi 0) :=
    integrableOn_strip (K := 2 * K) (((ca.add continuousOn_const).mul cψt).mono hsub) fun p hp => by
      rw [norm_mul, mul_assoc]
      exact mul_le_mul (hn2 hp.1) (hest hp.1 (le_of_lt hp.2) hIc) (norm_nonneg _) (by norm_num)
  have iG : IntegrableOn (fun p : ℝ × ℝ => conj (u (pt p.1 p.2)) * h (pt p.1 p.2)) (J ×ˢ Ioi 0) :=
    integrableOn_strip (K := U * A) (((cc cu).mul ch).mono hsub) fun p hp => by
      rw [norm_mul, norm_conj, mul_assoc]
      exact mul_le_mul (bd hU0 hU hp.1 (le_of_lt hp.2)).2 (bd hA0 hA hp.1 (le_of_lt hp.2)).1
        (norm_nonneg _) hU0
  have iray : ∀ x ∈ J, IntegrableOn (ψ x) (Ioi 0) := fun x hx => by
    refine Integrable.mono' (g := fun t => U * P * Real.exp (-t)) (by
      simpa using (exp_neg_integrableOn_Ioi 0 one_pos).const_mul (U * P)) ?_ ?_
    · exact (((cc cu).mul cv).comp (f := fun t : ℝ => (x, t)) (s := Ioi 0) (by fun_prop)
        fun t (ht : 0 < t) => ⟨hx, ht.le⟩).aestronglyMeasurable measurableSet_Ioi
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
      rw [norm_mul, norm_conj, mul_assoc]
      exact mul_le_mul (bd hU0 hU hx (le_of_lt ht)).2 (bd hP0 hP hx (le_of_lt ht)).1
        (norm_nonneg _) hU0
  have iarc : IntervalIntegrable (fun x : ℝ => (arc' x + I) * ψ x 0) volume (-(1 / 2)) (1 / 2) := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le (by norm_num)]
    exact ((ca.add continuousOn_const).mul ((cc cu).mul cv)).comp (f := fun x : ℝ => (x, (0 : ℝ)))
      (by fun_prop) fun x hx => ⟨hx, le_refl (0:ℝ)⟩
  refine ⟨iray, iarc, iG, ?_⟩
  have e1 : ∫ p in J ×ˢ Ioi (0 : ℝ), ψx p.1 p.2
      = ∫ t in Ioi (0 : ℝ), (ψ (1 / 2) t - ψ (-(1 / 2)) t) := by
    rw [Measure.volume_eq_prod, ← Measure.prod_restrict, integral_prod_symm _ (by
      rw [Measure.prod_restrict, ← Measure.volume_eq_prod]; exact iψx)]
    refine setIntegral_congr_fun measurableSet_Ioi fun t (ht : 0 < t) => ?_
    beta_reduce
    rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (by norm_num)]
    have hu' : uIcc (-(1 / 2) : ℝ) (1 / 2) = J := uIcc_of_le (by norm_num)
    refine intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx => hψx (hu' ▸ hx) ht.le)
      (ContinuousOn.intervalIntegrable ?_)
    rw [hu']
    exact cψx.comp (f := fun x : ℝ => (x, t)) (by fun_prop) fun x hx => ⟨hx, ht.le⟩
  have e2 : ∫ p in J ×ˢ Ioi (0 : ℝ), (arc' p.1 + I) * ψt p.1 p.2
      = -∫ x in (-(1 / 2) : ℝ)..(1 / 2), (arc' x + I) * ψ x 0 := by
    rw [Measure.volume_eq_prod, ← Measure.prod_restrict, integral_prod _ (by
      rw [Measure.prod_restrict, ← Measure.volume_eq_prod]; exact iψt),
      intervalIntegral.integral_of_le (by norm_num), ← integral_Icc_eq_integral_Ioc, ← integral_neg]
    refine setIntegral_congr_fun measurableSet_Icc fun x hx => ?_
    change ∫ t in Ioi (0 : ℝ), (arc' x + I : ℂ) * ψt x t = -((arc' x + I : ℂ) * ψ x 0)
    rw [integral_const_mul]
    have hi : IntegrableOn (ψt x) (Ioi 0) := by
      refine Integrable.mono' (g := fun t => K * Real.exp (-t)) (by
        simpa using (exp_neg_integrableOn_Ioi 0 one_pos).const_mul K) ?_ ?_
      · exact ((cψt.comp (f := fun t : ℝ => (x, t)) (s := Ioi 0) (by fun_prop)
          fun t (ht : 0 < t) => ⟨hx, ht.le⟩)).aestronglyMeasurable measurableSet_Ioi
      · filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
        exact hest hx (le_of_lt ht) hIc
    have hl : Tendsto (ψ x) atTop (𝓝 0) := by
      refine squeeze_zero_norm' (a := fun t : ℝ => U * P * Real.exp (-t)) ?_ ?_
      · filter_upwards [eventually_ge_atTop 0] with t ht
        rw [norm_mul, norm_conj, mul_assoc]
        exact mul_le_mul (bd hU0 hU hx ht).2 (bd hP0 hP hx ht).1 (norm_nonneg _) hU0
      · simpa using Real.tendsto_exp_neg_atTop_nhds_zero.const_mul (U * P)
    rw [integral_Ioi_of_hasDerivAt_of_tendsto' (fun t ht => hψt hx ht) hi hl]
    ring
  rw [← integral_const_mul]
  simp_rw [hpde]
  rw [integral_sub iψx iψt, e1, e2, sub_neg_eq_add]

end UpperPrimitive
