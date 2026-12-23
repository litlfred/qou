import QOU.Transcendental.MathlibExt.AsymptoticLinking.LoopIntegral

/-!
# Helicity is the mean asymptotic linking number, on `ℝ³`

Arnold's theorem (Khesin 2003, Theorem 2.5), for a divergence-free field `ξ` of class `C¹` with
compact support on `ℝ³` and a bounded measurable set `D` that contains every point where `ξ ≠ 0`:
the normalised linking integrals of closed-up orbits,
`linking S T (x, y) / (S T)`, converge in `L¹(D × D)` as `S, T → ∞` independently, and the integral
of the limit is the helicity `∫ ξ · A` for every `C¹` potential `A` of `ξ`.

The steps. The part of `linking` with both points on their orbits is `S T` times the double time
average of `gauss x y (ξ x) (ξ y)`, so it converges by the mean ergodic theorem for two flows. The
other parts are `O(S + T)` in `L¹`. The integral of the limit is `∬ gauss x y (ξ x) (ξ y)`, which is
the helicity by the Biot–Savart formula.

Archimedean step: T2 splitting of the loop integral and passage to the limit in `L¹(D × D)`
-/

open MeasureTheory Filter Topology Set Real Matrix
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.AsymptoticLinking

namespace MFlow

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [SFinite μ]

/-- A flow acting on the first of two points. -/
def fst (G : MFlow μ) : MFlow (μ.prod μ) where
  g t p := (G.g t p.1, p.2)
  meas := (G.meas.comp (by fun_prop : Measurable fun q : ℝ × Ω × Ω => (q.1, q.2.1))).prodMk
    (by fun_prop)
  add s t x := by rw [G.add]
  zero x := by rw [G.zero]
  pres t := (G.pres t).prod (MeasurePreserving.id μ)

/-- A flow acting on the second of two points. -/
def snd (G : MFlow μ) : MFlow (μ.prod μ) where
  g t p := (p.1, G.g t p.2)
  meas := (by fun_prop : Measurable fun q : ℝ × Ω × Ω => q.2.1).prodMk
    (G.meas.comp (by fun_prop : Measurable fun q : ℝ × Ω × Ω => (q.1, q.2.2)))
  add s t x := by rw [G.add]
  zero x := by rw [G.zero]
  pres t := (MeasurePreserving.id μ).prod (G.pres t)

end MFlow

variable {ξ : E3 → E3} {D : Set E3}

/-- The pair measure on `D × D`. -/
noncomputable abbrev pairMeasure (D : Set E3) : Measure (E3 × E3) :=
  (volume.restrict D).prod (volume.restrict D)

/-- `K(x - y) · (ξ x × ξ y)`. -/
noncomputable def pairDensity (ξ : E3 → E3) (p : E3 × E3) : ℝ := gauss p.1 p.2 (ξ p.1) (ξ p.2)

lemma measurable_pairDensity (hξ : Continuous ξ) : Measurable (pairDensity ξ) := by
  have h := measurable_gauss.comp ((by fun_prop : Continuous fun p : E3 × E3 =>
    ((p.1, p.2), (ξ p.1, ξ p.2))).measurable)
  exact h

lemma integrable_pairDensity (hDf : volume D ≠ ⊤) (hξ : Continuous ξ)
    {Ξ : ℝ} (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ) : Integrable (pairDensity ξ) (pairMeasure D) := by
  have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
  have hm := measurable_pairDensity hξ
  refine ⟨hm.aestronglyMeasurable, ?_⟩
  unfold HasFiniteIntegral
  rw [lintegral_prod_symm' _ hm.enorm]
  have hle : ∀ y, ∫⁻ x in D, ‖pairDensity ξ (x, y)‖ₑ ≤
      ENNReal.ofReal (6 * (Ξ * Ξ)) * (1 + volume D) := by
    intro y
    calc ∫⁻ x in D, ‖pairDensity ξ (x, y)‖ₑ
        ≤ ∫⁻ x in D, ENNReal.ofReal (6 * (Ξ * Ξ)) * ENNReal.ofReal (ker (x - y)) := by
          refine lintegral_mono fun x => ?_
          rw [Real.enorm_eq_ofReal_abs, ← ENNReal.ofReal_mul (by positivity)]
          refine ENNReal.ofReal_le_ofReal ((abs_gauss_le _ _ _ _).trans ?_)
          have h1 : ‖ξ x‖ * ‖ξ y‖ ≤ Ξ * Ξ := mul_le_mul (hΞ _) (hΞ _) (norm_nonneg _) hΞ0
          have h2 := ker_nonneg (x - y)
          simp only
          nlinarith
      _ ≤ _ := by
          rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
          gcongr
          exact lintegral_ker_le D y
  refine (lintegral_mono hle).trans_lt ?_
  rw [setLIntegral_const]
  exact ENNReal.mul_lt_top (ENNReal.mul_lt_top ENNReal.ofReal_lt_top
    (ENNReal.add_lt_top.2 ⟨ENNReal.one_lt_top, hDf.lt_top⟩)) hDf.lt_top

/-- The integral of the pair density over `D × D` is the helicity. -/
lemma integral_pairDensity (hDf : volume D ≠ ⊤)
    (hsD : ∀ x, ξ x ≠ 0 → x ∈ D) (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) {A : E3 → E3} (hA : ContDiff ℝ 1 A) (hcurl : ∀ y, curl A y = ξ y) :
    ∫ p, pairDensity ξ p ∂pairMeasure D = helicity ξ A := by
  obtain ⟨Ξ, hΞ⟩ := hs.exists_bound_of_continuous hξ.continuous
  have h0 : ∀ x ∉ D, ξ x = 0 := fun x hx => by_contra fun h => hx (hsD x h)
  rw [integral_prod _ (integrable_pairDensity hDf hξ.continuous hΞ),
    helicity_eq_gauss hξ hs hdiv hA hcurl]
  have z1 : ∀ x y u, gauss x y u 0 = 0 := fun x y u => by rw [gauss, map_zero, dotProduct_zero]
  have z2 : ∀ x y v, gauss x y 0 v = 0 := fun x y v => by rw [gauss_symm, z1]
  have h1 : ∀ x, ∫ y in D, pairDensity ξ (x, y) = ∫ y, gauss x y (ξ x) (ξ y) := fun x =>
    setIntegral_eq_integral_of_forall_compl_eq_zero fun y hy => by
      change gauss x y (ξ x) (ξ y) = 0
      rw [h0 y hy, z1]
  simp only [h1]
  refine setIntegral_eq_integral_of_forall_compl_eq_zero fun x hx => ?_
  rw [h0 x hx]
  simp only [z2, integral_zero]

namespace FlowOn

variable (G : FlowOn ξ D) (hD : MeasurableSet D) (hDf : volume D ≠ ⊤) (hξ : Continuous ξ)
  {Ξ Δ : ℝ} (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ) (hΔ : ∀ x ∈ D, ∀ y ∈ D, ‖x - y‖ ≤ Δ) (hΔ0 : 0 ≤ Δ)

/-- The double time average of the pair density. -/
noncomputable def meanDensity (S T : ℝ) : E3 × E3 → ℝ :=
  haveI : SFinite (volume.restrict D) := inferInstance
  avg (G.toMFlow hD).fst S (avg (G.toMFlow hD).snd T (pairDensity ξ))

lemma ofReal_pack (hDf : volume D ≠ ⊤) {a s : ℝ} (ha : 0 ≤ a) :
    ENNReal.ofReal a * (1 + volume D) * volume D * ENNReal.ofReal s =
      ENNReal.ofReal (a * (1 + volume.real D) * volume.real D * s) := by
  have hv : 0 ≤ volume.real D := measureReal_nonneg
  rw [ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_mul (by positivity),
    ENNReal.ofReal_mul ha, ENNReal.ofReal_add zero_le_one hv, ofReal_measureReal hDf,
    ENNReal.ofReal_one]

include hDf hξ hΞ hΔ hΔ0 hD

/-- Orbit against chord. -/
lemma lintegral_oc_le {S : ℝ} (_hS : 0 ≤ S) (T : ℝ) :
    ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖G.dens S T p q‖ₑ) ∂pairMeasure D ≤
      ENNReal.ofReal (6 * (Ξ * Δ) * (1 + volume.real D) * volume.real D * S) := by
  have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
  refine (G.lintegral_orbit_le hD hξ hΞ (V := Δ) measurableSet_Ioc fun y hy t ht => ?_).trans
    (le_of_eq ?_)
  · rw [loopV, if_neg (not_le.2 ht.1)]; exact hΔ _ hy _ (G.mem _ _ hy)
  · rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ioc, Real.volume_Ioc,
      sub_zero, add_sub_cancel_left, ENNReal.ofReal_one, mul_one, ofReal_pack hDf (by positivity)]

/-- Chord against orbit. -/
lemma lintegral_co_le (S : ℝ) {T : ℝ} (_hT : 0 ≤ T) :
    ∫⁻ p, (∫⁻ q in Ioc S (S + 1) ×ˢ Ioc 0 T, ‖G.dens S T p q‖ₑ) ∂pairMeasure D ≤
      ENNReal.ofReal (6 * (Ξ * Δ) * (1 + volume.real D) * volume.real D * T) := by
  have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
  refine (G.lintegral_orbit_le' hD hξ hΞ (V := Δ) measurableSet_Ioc fun y hy t ht => ?_).trans
    (le_of_eq ?_)
  · rw [loopV, if_neg (not_le.2 ht.1)]; exact hΔ _ hy _ (G.mem _ _ hy)
  · rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ioc, Real.volume_Ioc,
      sub_zero, add_sub_cancel_left, ENNReal.ofReal_one, one_mul, mul_comm Δ Ξ,
      ofReal_pack hDf (by positivity)]

omit hΔ hΔ0 in
/-- Orbit against orbit. -/
lemma lintegral_oo_lt (S T : ℝ) :
    ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc 0 T, ‖G.dens S T p q‖ₑ) ∂pairMeasure D < ⊤ := by
  refine (G.lintegral_orbit_le hD hξ hΞ (V := Ξ) measurableSet_Ioc fun y _ t ht => ?_).trans_lt ?_
  · rw [loopV, if_pos ht.2]; exact hΞ _
  · rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ioc, Real.volume_Ioc]
    exact ENNReal.mul_lt_top (ENNReal.mul_lt_top (ENNReal.mul_lt_top ENNReal.ofReal_lt_top
      (ENNReal.add_lt_top.2 ⟨ENNReal.one_lt_top, hDf.lt_top⟩)) hDf.lt_top)
      (ENNReal.mul_lt_top ENNReal.ofReal_lt_top ENNReal.ofReal_lt_top)

omit hDf hξ hΞ hΔ hΔ0 in
/-- The part of the loop integral with both points on their orbits is the double average. -/
lemma oo_eq {S T : ℝ} (hS : 0 < S) (hT : 0 < T) {p : E3 × E3}
    (hi : IntegrableOn (G.dens S T p) (Ioc 0 S ×ˢ Ioc 0 T)) :
    ∫ q in Ioc 0 S ×ˢ Ioc 0 T, G.dens S T p q = S * T * G.meanDensity hD S T p := by
  rw [Measure.volume_eq_prod, setIntegral_prod _ hi]
  have h1 : ∀ s ∈ Ioc 0 S, ∫ t in Ioc 0 T, G.dens S T p (s, t) =
      T * avg (G.toMFlow hD).snd T (pairDensity ξ) ((G.toMFlow hD).fst.g s p) := by
    intro s hs
    rw [avg, ← mul_assoc, mul_inv_cancel₀ hT.ne', one_mul, intervalIntegral.integral_of_le hT.le]
    refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
    simp only [dens, loop, loopV, if_pos hs.2, if_pos ht.2]
    rfl
  rw [setIntegral_congr_fun measurableSet_Ioc h1, integral_const_mul, meanDensity, avg,
    intervalIntegral.integral_of_le hS.le]
  field_simp

/-- **The chords do not matter.** The normalised loop integral differs from the double average, in
`L¹(D × D)`, by at most `(k (S + T) + c) / (S T)`. -/
lemma n1_linking_sub_le {S T : ℝ} (hS : 0 < S) (hT : 0 < T) :
    n1 (pairMeasure D) (fun p => G.linking S T p / (S * T) - G.meanDensity hD S T p) ≤
      ENNReal.ofReal ((S * T)⁻¹ * (6 * (Ξ * Δ) * (1 + volume.real D) * volume.real D * (S + T)
        + 1 / 2 * (volume.real D * volume.real D))) := by
  haveI : IsFiniteMeasure (volume.restrict D) := ⟨by simpa using hDf.lt_top⟩
  have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
  have hST : 0 < S * T := mul_pos hS hT
  have hm := G.measurable_dens hξ S T
  have hms : ∀ R : Set (ℝ × ℝ), Measurable fun p => ∫⁻ q in R, ‖G.dens S T p q‖ₑ := fun R =>
    hm.enorm.lintegral_prod_right'
  set oo := Ioc 0 S ×ˢ Ioc 0 T
  set oc := Ioc 0 S ×ˢ Ioc T (T + 1)
  set co := Ioc S (S + 1) ×ˢ Ioc 0 T
  set cc := Ioc S (S + 1) ×ˢ Ioc T (T + 1)
  have boc := G.lintegral_oc_le hD hDf hξ hΞ hΔ hΔ0 hS.le T
  have bco := G.lintegral_co_le hD hDf hξ hΞ hΔ hΔ0 S hT.le
  have bcc : ∫⁻ p, (∫⁻ q in cc, ‖G.dens S T p q‖ₑ) ∂pairMeasure D ≤
      ENNReal.ofReal (1 / 2 * (volume.real D * volume.real D)) := by
    refine (lintegral_mono fun p => G.lintegral_cc_le S T p).trans (le_of_eq ?_)
    rw [lintegral_const, ENNReal.ofReal_mul (by positivity),
      ENNReal.ofReal_mul measureReal_nonneg, ofReal_measureReal hDf, ← univ_prod_univ,
      Measure.prod_prod, Measure.restrict_apply_univ]
  have fin : ∀ R : Set (ℝ × ℝ), ∫⁻ p, (∫⁻ q in R, ‖G.dens S T p q‖ₑ) ∂pairMeasure D < ⊤ →
      ∀ᵐ p ∂pairMeasure D, IntegrableOn (G.dens S T p) R := fun R hR => by
    filter_upwards [ae_lt_top (hms R) hR.ne] with p hp
    exact ⟨(hm.comp measurable_prodMk_left).aestronglyMeasurable, hp⟩
  have key : ∀ᵐ p ∂pairMeasure D, ‖G.linking S T p / (S * T) - G.meanDensity hD S T p‖ₑ ≤
      ENNReal.ofReal (S * T)⁻¹ * ((∫⁻ q in oc, ‖G.dens S T p q‖ₑ) + (∫⁻ q in co, ‖G.dens S T p q‖ₑ)
        + ∫⁻ q in cc, ‖G.dens S T p q‖ₑ) := by
    filter_upwards [fin oo (G.lintegral_oo_lt hD hDf hξ hΞ S T),
      fin oc (boc.trans_lt ENNReal.ofReal_lt_top), fin co (bco.trans_lt ENNReal.ofReal_lt_top),
      fin cc (bcc.trans_lt ENNReal.ofReal_lt_top)] with p ioo ioc ico icc
    have hS1 : Ioc 0 (S + 1) = Ioc 0 S ∪ Ioc S (S + 1) :=
      (Ioc_union_Ioc_eq_Ioc hS.le (by linarith)).symm
    have hT1 : Ioc 0 (T + 1) = Ioc 0 T ∪ Ioc T (T + 1) :=
      (Ioc_union_Ioc_eq_Ioc hT.le (by linarith)).symm
    have hdS : Disjoint (Ioc 0 S) (Ioc S (S + 1)) := Ioc_disjoint_Ioc_of_le le_rfl
    have hdT : Disjoint (Ioc 0 T) (Ioc T (T + 1)) := Ioc_disjoint_Ioc_of_le le_rfl
    have mc : MeasurableSet cc := measurableSet_Ioc.prod measurableSet_Ioc
    have moc : MeasurableSet oc := measurableSet_Ioc.prod measurableSet_Ioc
    have hsplit : G.linking S T p = (∫ q in oo, G.dens S T p q) + (∫ q in oc, G.dens S T p q)
        + ((∫ q in co, G.dens S T p q) + ∫ q in cc, G.dens S T p q) := by
      rw [G.linking_eq, hS1, hT1, union_prod, prod_union, prod_union]
      rw [setIntegral_union _ ((measurableSet_Ioc.prod measurableSet_Ioc).union mc)
          (ioo.union ioc) (ico.union icc),
        setIntegral_union (disjoint_prod.2 (Or.inr hdT)) moc ioo ioc,
        setIntegral_union (disjoint_prod.2 (Or.inr hdT)) mc ico icc]
      rw [← prod_union, ← prod_union]
      exact disjoint_prod.2 (Or.inl hdS)
    have e : G.linking S T p / (S * T) - G.meanDensity hD S T p = (S * T)⁻¹ *
        ((∫ q in oc, G.dens S T p q) + (∫ q in co, G.dens S T p q)
          + ∫ q in cc, G.dens S T p q) := by
      rw [hsplit, G.oo_eq hD hS hT ioo]
      field_simp
      ring
    rw [e, enorm_mul, Real.enorm_eq_ofReal (inv_nonneg.2 hST.le)]
    gcongr
    refine (enorm_add_le _ _).trans (add_le_add ((enorm_add_le _ _).trans (add_le_add ?_ ?_)) ?_)
    all_goals exact enorm_integral_le_lintegral_enorm _
  refine (lintegral_mono_ae key).trans ?_
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_add_right _ (hms cc),
    lintegral_add_right _ (hms co), ENNReal.ofReal_mul (inv_nonneg.2 hST.le)]
  gcongr
  refine (add_le_add (add_le_add boc bco) bcc).trans (le_of_eq ?_)
  have hv : 0 ≤ volume.real D := measureReal_nonneg
  rw [← ENNReal.ofReal_add (by positivity) (by positivity),
    ← ENNReal.ofReal_add (by positivity) (by positivity)]
  congr 1; ring

end FlowOn

/-- **Helicity is the mean asymptotic linking number** (Arnold; Khesin 2003, Theorem 2.5), on `ℝ³`,
for a volume-preserving flow. `linking S T (x, y)` is Gauss's integral of the orbits of `x` and `y`
for the times `S` and `T`, each closed by the straight chord. -/
theorem asymptotic_linking_of_flowOn (hD : MeasurableSet D) (hDb : Bornology.IsBounded D)
    (hsD : ∀ x, ξ x ≠ 0 → x ∈ D) (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) (G : FlowOn ξ D) :
    ∃ lam : E3 × E3 → ℝ, Integrable lam (pairMeasure D) ∧
      (∀ᶠ T in atTop ×ˢ atTop,
        Integrable (fun p => G.linking T.1 T.2 p / (T.1 * T.2)) (pairMeasure D)) ∧
      Tendsto (fun T : ℝ × ℝ => ∫ p, |G.linking T.1 T.2 p / (T.1 * T.2) - lam p| ∂pairMeasure D)
        (atTop ×ˢ atTop) (𝓝 0) ∧
      ∀ A : E3 → E3, ContDiff ℝ 1 A → (∀ y, curl A y = ξ y) →
        helicity ξ A = ∫ p, lam p ∂pairMeasure D := by
  have hDf : volume D ≠ ⊤ := hDb.measure_lt_top.ne
  haveI : IsFiniteMeasure (volume.restrict D) := ⟨by simpa using hDf.lt_top⟩
  obtain ⟨Ξ, hΞ⟩ := hs.exists_bound_of_continuous hξ.continuous
  obtain ⟨Δ, hΔ⟩ := Metric.isBounded_iff.1 hDb
  have hΔ' : ∀ x ∈ D, ∀ y ∈ D, ‖x - y‖ ≤ max Δ 0 := fun x hx y hy => by
    rw [← dist_eq_norm]; exact (hΔ hx hy).trans (le_max_left _ _)
  have hf := integrable_pairDensity hDf hξ.continuous hΞ
  obtain ⟨lam, hlam, hint, hlim⟩ := exists_tendsto_avg₂ (G.toMFlow hD).fst (G.toMFlow hD).snd hf
  have hpos := (eventually_gt_atTop (0 : ℝ)).prod_mk (eventually_gt_atTop (0 : ℝ))
  set k := 6 * (Ξ * max Δ 0) * (1 + volume.real D) * volume.real D
  set c := 1 / 2 * (volume.real D * volume.real D)
  have hb : Tendsto (fun T : ℝ × ℝ => ENNReal.ofReal ((T.1 * T.2)⁻¹ * (k * (T.1 + T.2) + c)))
      (atTop ×ˢ atTop) (𝓝 0) := by
    have i1 : Tendsto (fun T : ℝ × ℝ => T.1⁻¹) (atTop ×ˢ atTop) (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_fst
    have i2 : Tendsto (fun T : ℝ × ℝ => T.2⁻¹) (atTop ×ˢ atTop) (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_snd
    have h := ((i1.add i2).const_mul k).add ((i1.mul i2).const_mul c)
    simp only [add_zero, mul_zero] at h
    have h' := ENNReal.tendsto_ofReal h
    rw [ENNReal.ofReal_zero] at h'
    refine h'.congr' ?_
    filter_upwards [hpos] with T hT
    have h1 := hT.1.ne'
    have h2 := hT.2.ne'
    congr 1
    field_simp
    ring
  have hAi : ∀ T : ℝ × ℝ, 0 < T.1 ∧ 0 < T.2 → Integrable (G.meanDensity hD T.1 T.2)
      (pairMeasure D) := fun T hT => integrable_avg _ (integrable_avg _ hf hT.2) hT.1
  have hlm : ∀ S T : ℝ, Measurable (G.linking S T) := fun S T => by
    have h : G.linking S T = fun p => ∫ q in Ioc 0 (S + 1) ×ˢ Ioc 0 (T + 1), G.dens S T p q :=
      funext (G.linking_eq S T)
    rw [h]
    exact ((G.measurable_dens hξ.continuous S T).stronglyMeasurable.integral_prod_right').measurable
  have hLi : ∀ T : ℝ × ℝ, 0 < T.1 ∧ 0 < T.2 →
      Integrable (fun p => G.linking T.1 T.2 p / (T.1 * T.2)) (pairMeasure D) := by
    intro T hT
    have h1 : Integrable (fun p => G.linking T.1 T.2 p / (T.1 * T.2) - G.meanDensity hD T.1 T.2 p)
        (pairMeasure D) :=
      ⟨((hlm _ _).div_const _).aestronglyMeasurable.sub (hAi T hT).1,
        (G.n1_linking_sub_le hD hDf hξ.continuous hΞ hΔ' (le_max_right _ _) hT.1 hT.2).trans_lt
          ENNReal.ofReal_lt_top⟩
    refine (h1.add (hAi T hT)).congr (Eventually.of_forall fun p => ?_)
    exact sub_add_cancel _ _
  have hn : Tendsto (fun T : ℝ × ℝ => n1 (pairMeasure D)
      fun p => G.linking T.1 T.2 p / (T.1 * T.2) - lam p) (atTop ×ˢ atTop) (𝓝 0) := by
    have hsum := hb.add hlim
    rw [add_zero] at hsum
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
      (Eventually.of_forall fun _ => zero_le _) ?_
    filter_upwards [hpos] with T hT
    refine (n1_triangle (h := G.meanDensity hD T.1 T.2) (hLi T hT).1 (hAi T hT).1).trans ?_
    exact add_le_add
      (G.n1_linking_sub_le hD hDf hξ.continuous hΞ hΔ' (le_max_right _ _) hT.1 hT.2) le_rfl
  refine ⟨lam, hlam, hpos.mono hLi, ?_, fun A hA hcurl => ?_⟩
  · have h := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp hn
    rw [ENNReal.toReal_zero] at h
    refine h.congr' ?_
    filter_upwards [hpos] with T hT
    exact (integral_norm_eq_lintegral_enorm ((hLi T hT).1.sub hlam.1)).symm
  · rw [hint, integral_pairDensity hDf hsD hξ hs hdiv hA hcurl]

end MathlibExt.AsymptoticLinking
