import QOU.Transcendental.MathlibExt.KhesinClosed.FirstVariation
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Prod

/-!
# Curves of smallest energy satisfy the geodesic equation

Let `g` be a metric of class `C²` on `ℝ³`, and `w` a curve that is of class `C¹` up to finitely many
points. If the energy of `w` is smallest among the curves `w + φ`, where `φ` is of class `C¹` and
vanishes at the ends, then `w` is of class `C²`, without corners, and satisfies the geodesic
equation (`euler_lagrange`).

Archimedean step: T3 euler_lagrange
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral

local notation "R3" => (Fin 3 → ℝ)

/-- The geodesic equation for the position `x`, the velocity `p` and the acceleration `a`. -/
def GeoEq (g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ) (x p a : R3) : Prop :=
  ∀ z, g x a z = (1 / 2) * fderiv ℝ g x z p p - fderiv ℝ g x p p z

/-- The values of a covector on the standard basis. -/
noncomputable def evals : (R3 →L[ℝ] ℝ) →L[ℝ] R3 :=
  ContinuousLinearMap.pi fun i => ContinuousLinearMap.apply ℝ ℝ (Pi.single i (1 : ℝ) : R3)

lemma evals_apply (f : R3 →L[ℝ] ℝ) (i : Fin 3) : evals f i = f (Pi.single i 1) := rfl

lemma covector_ext {f f' : R3 →L[ℝ] ℝ} (h : ∀ i, f (Pi.single i 1) = f' (Pi.single i 1)) :
    f = f' := by
  refine ContinuousLinearMap.coe_injective ((Pi.basisFun ℝ (Fin 3)).ext fun i => ?_)
  simpa using h i

/-- A positive definite form, as an operator on `ℝ³`, is invertible. -/
lemma exists_equiv {B : R3 →L[ℝ] R3 →L[ℝ] ℝ} (hB : ∀ v, v ≠ 0 → 0 < B v v) :
    ∃ e : R3 ≃L[ℝ] R3, (e : R3 →L[ℝ] R3) = evals ∘L B := by
  have hinj : Function.Injective ((evals ∘L B : R3 →L[ℝ] R3) : R3 →ₗ[ℝ] R3) := by
    refine (injective_iff_map_eq_zero _).2 fun v hv => ?_
    by_contra h0
    have h1 : B v = 0 := covector_ext fun i => by simpa [evals] using congrFun hv i
    have := hB v h0
    rw [h1] at this
    exact lt_irrefl _ this
  exact ⟨(LinearEquiv.ofInjectiveEndo _ hinj).toContinuousLinearEquiv, by ext; rfl⟩

/-- An integral of a function that agrees almost everywhere with a continuous one. -/
lemma hasDerivWithinAt_primitive {a b : ℝ} (hab : a < b) {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] {f F : ℝ → E} (hF : ContinuousOn F (Icc a b))
    (h : ∀ᵐ t : ℝ, t ∈ Ioo a b → f t = F t) :
    ∀ t ∈ Icc a b, HasDerivWithinAt (fun t => ∫ r in a..t, f r) (F t) (Icc a b) t := by
  let F' : ℝ → E := IccExtend hab.le ((Icc a b).restrict F)
  have hc : Continuous F' := (continuousOn_iff_continuous_restrict.1 hF).Icc_extend'
  have he : ∀ t ∈ Icc a b, F' t = F t := fun t ht => IccExtend_of_mem hab.le _ ht
  have h1 : ∀ t ∈ Icc a b, ∫ r in a..t, f r = ∫ r in a..t, F' r := fun t ht => by
    refine intervalIntegral.integral_congr_ae ?_
    have hb : ∀ᵐ r : ℝ, r ≠ b := (countable_singleton b).ae_notMem _
    filter_upwards [h, hb] with r h2 h3 hr
    rw [uIoc_of_le ht.1] at hr
    have h4 : r ∈ Ioo a b := ⟨hr.1, lt_of_le_of_ne (hr.2.trans ht.2) h3⟩
    rw [h2 h4, he r (Ioo_subset_Icc_self h4)]
  intro t ht
  have h2 : HasDerivAt (fun t => ∫ r in a..t, F' r) (F' t) t :=
    intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable _ _)
      (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt
  rw [he t ht] at h2
  exact h2.hasDerivWithinAt.congr h1 (h1 t ht)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

lemma continuous_fderiv_apply (hg : ContDiff ℝ 1 g) :
    Continuous fun q : E × E × E × E => fderiv ℝ g q.1 q.2.1 q.2.2.1 q.2.2.2 := by
  have h := hg.continuous_fderiv le_rfl
  exact (((h.comp continuous_fst).clm_apply (continuous_fst.comp continuous_snd)).clm_apply
    (continuous_fst.comp (continuous_snd.comp continuous_snd))).clm_apply
      (continuous_snd.comp (continuous_snd.comp continuous_snd))

/-- The derivative of the energy density. -/
lemma fderiv_energy (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (x v y z : E) :
    fderiv ℝ (fun p : E × E => g p.1 p.2 p.2) (x, v) (y, z) =
      fderiv ℝ g x y v v + 2 * g x v z := by
  have h1 : HasFDerivAt (fun p : E × E => g p.1) ((fderiv ℝ g x).comp
      (ContinuousLinearMap.fst ℝ E E)) (x, v) :=
    HasFDerivAt.comp (f := Prod.fst) (x, v) (hg.differentiable (by norm_num) x).hasFDerivAt
      hasFDerivAt_fst
  have h2 := (h1.clm_apply hasFDerivAt_snd).clm_apply (hasFDerivAt_snd (𝕜 := ℝ) (E := E))
  rw [h2.fderiv]
  simp [hs x z v]
  ring

lemma contDiff_energy (hg : ContDiff ℝ 2 g) :
    ContDiff ℝ 1 fun p : E × E => g p.1 p.2 p.2 :=
  (((hg.of_le (by norm_num)).comp contDiff_fst).clm_apply contDiff_snd).clm_apply contDiff_snd

/-- A curve of smallest energy, with finitely many corners. -/
structure Minimal (g : E → E →L[ℝ] E →L[ℝ] ℝ) (a b : ℝ) (S : Set ℝ) (w w' : ℝ → E) :
    Prop where
  cont : ContinuousOn w (Icc a b)
  countable : S.Countable
  deriv : ∀ t ∈ Ioo a b \ S, HasDerivAt w (w' t) t
  contDeriv : ∀ t ∈ Ioo a b \ S, ContinuousAt w' t
  meas : AEStronglyMeasurable w' (volume.restrict (Ioc a b))
  bound : ∃ B, ∀ᵐ t : ℝ, t ∈ Ioc a b → ‖w' t‖ ≤ B
  min : ∀ φ φ' : ℝ → E, (∀ t, HasDerivAt φ (φ' t) t) → Continuous φ' → φ a = 0 → φ b = 0 →
    ∫ t in a..b, g (w t) (w' t) (w' t) ≤
      ∫ t in a..b, g (w t + φ t) (w' t + φ' t) (w' t + φ' t)

omit [NormedSpace ℝ E] in
lemma continuousAt_pair {F : E × E → ℝ} (hF : Continuous F) {w w' : ℝ → E} {t : ℝ}
    (h1 : ContinuousAt w t) (h2 : ContinuousAt w' t) : ContinuousAt (fun t => F (w t, w' t)) t :=
  hF.continuousAt.comp (h1.prodMk h2)

omit [NormedSpace ℝ E] in
lemma continuousOn_quad {F : E × E × E × E → ℝ} (hF : Continuous F) {w v : ℝ → E} {A : Set ℝ}
    (e : E) (h1 : ContinuousOn w A) (h2 : ContinuousOn v A) :
    ContinuousOn (fun t => F (w t, e, v t, v t)) A :=
  hF.comp_continuousOn (h1.prodMk (continuousOn_const.prodMk (h2.prodMk h2)))

section momentum

variable {a b : ℝ} {S : Set ℝ} {w w' : ℝ → E}

lemma Minimal.meas_pair (h : Minimal g a b S w w') :
    AEStronglyMeasurable (fun t => (w t, w' t)) (volume.restrict (Ioc a b)) :=
  ((h.cont.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc).prodMk h.meas

lemma Minimal.bound_pair (h : Minimal g a b S w w') :
    ∃ B, ∀ᵐ t ∂volume.restrict (Ioc a b), ‖(w t, w' t)‖ ≤ B := by
  obtain ⟨B, hB⟩ := h.bound
  obtain ⟨D, hD⟩ := isCompact_Icc.exists_bound_of_continuousOn h.cont
  refine ⟨max D B, (ae_restrict_iff' measurableSet_Ioc).2 ?_⟩
  filter_upwards [hB] with t h1 ht
  exact max_le_max (hD t (Ioc_subset_Icc_self ht)) (h1 ht)

lemma Minimal.integrable_comp [FiniteDimensional ℝ E] (h : Minimal g a b S w w') (hab : a < b)
    {F : E × E → ℝ} (hF : Continuous F) :
    IntervalIntegrable (fun t => F (w t, w' t)) volume a b := by
  obtain ⟨B, hB⟩ := h.bound_pair
  haveI : IsFiniteMeasure (volume.restrict (Ioc a b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hab.le]
  obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : E × E) B).exists_bound_of_continuousOn
      hF.continuousOn
  refine Integrable.of_bound (hF.comp_aestronglyMeasurable h.meas_pair) C ?_
  filter_upwards [hB] with t ht using hC _ (mem_closedBall_zero_iff.2 ht)

/-- The first variation in the direction of the vector `e`. -/
lemma Minimal.variation [FiniteDimensional ℝ E] (h : Minimal g a b S w w') (hab : a < b)
    (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (e : E) {k : ℝ → ℝ}
    (hk : Continuous k) (hk0 : ∫ t in a..b, k t = 0) :
    ∫ t in a..b, (fderiv ℝ g (w t) e (w' t) (w' t) * (∫ r in a..t, k r) +
      2 * g (w t) (w' t) e * k t) = 0 := by
  haveI : IsFiniteMeasure (volume.restrict (Ioc a b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  obtain ⟨B, hB⟩ := h.bound_pair
  let Hh : ℝ → ℝ := fun t => ∫ r in a..t, k r
  have hH : ∀ t, HasDerivAt Hh (k t) t := fun t =>
    intervalIntegral.integral_hasDerivAt_right (hk.intervalIntegrable _ _)
      (hk.stronglyMeasurableAtFilter _ _) hk.continuousAt
  have hHc : Continuous Hh := continuous_iff_continuousAt.2 fun t => (hH t).continuousAt
  have hyc : Continuous fun t => (Hh t • e, k t • e) := by fun_prop
  obtain ⟨Y, hY⟩ := (isCompact_Icc (a := a) (b := b)).exists_bound_of_continuousOn
    hyc.continuousOn
  have fv := first_variation (μ := volume.restrict (Ioc a b)) (contDiff_energy hg) h.meas_pair
    hyc.aestronglyMeasurable (B := max B Y) (hB.mono fun t ht => ht.trans (le_max_left _ _))
    ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht =>
      (hY t (Ioc_subset_Icc_self ht)).trans (le_max_right _ _))) fun s => ?_
  · have h2 := fv.2
    rw [← intervalIntegral.integral_of_le hab.le] at h2
    rw [← h2]
    refine intervalIntegral.integral_congr fun t _ => ?_
    beta_reduce
    rw [fderiv_energy hg hs]
    simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul]
    change _ * Hh t + _ = _
    ring
  · have h3 := h.min (fun t => s • Hh t • e) (fun t => s • k t • e)
      (fun t => ((hH t).smul_const e).const_smul s) (by fun_prop)
      (by simp [Hh]) (by simp only [Hh, hk0, zero_smul, smul_zero])
    rw [intervalIntegral.integral_of_le hab.le, intervalIntegral.integral_of_le hab.le] at h3
    exact h3

/-- The momentum is a primitive of the force. -/
lemma Minimal.momentum [FiniteDimensional ℝ E] (h : Minimal g a b S w w') (hab : a < b)
    (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (e : E) :
    IntervalIntegrable (fun t => fderiv ℝ g (w t) e (w' t) (w' t)) volume a b ∧
    ∃ c : ℝ, ∀ᵐ t : ℝ, t ∈ Ioo a b →
      2 * g (w t) (w' t) e = (∫ r in a..t, fderiv ℝ g (w r) e (w' r) (w' r)) + c := by
  have cA : Continuous fun p : E × E => fderiv ℝ g p.1 e p.2 p.2 :=
    (continuous_fderiv_apply (hg.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2))).comp
      (by fun_prop : Continuous fun p : E × E => (p.1, e, p.2, p.2))
  have cp : Continuous fun p : E × E => 2 * g p.1 p.2 e := continuous_const.mul
    (((hg.continuous.comp continuous_fst).clm_apply continuous_snd).clm_apply continuous_const)
  have iA := h.integrable_comp hab cA
  have ip := h.integrable_comp hab cp
  have hv := fun k hk hk0 => h.variation hab hg hs e (k := k) hk hk0
  have hc := fun t ht => continuousAt_pair cA (h.deriv t ht).continuousAt (h.contDeriv t ht)
  exact ⟨iA, du_bois_reymond hab h.countable iA ip hc hv⟩

/-- A curve whose velocity agrees almost everywhere with a continuous function is of class `C¹`. -/
lemma Minimal.hasDeriv [FiniteDimensional ℝ E] (h : Minimal g a b S w w') (hab : a < b)
    {v : ℝ → E} (hvc : ContinuousOn v (Icc a b)) (hae : ∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = v t) :
    ∀ t ∈ Icc a b, HasDerivWithinAt w (v t) (Icc a b) t := by
  haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
  have h1 := hasDerivWithinAt_primitive hab hvc hae
  have hi : IntervalIntegrable w' volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hab.le]
    obtain ⟨B, hB⟩ := h.bound
    haveI : IsFiniteMeasure (volume.restrict (Ioc a b)) :=
      ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
    exact Integrable.of_bound h.meas B ((ae_restrict_iff' measurableSet_Ioc).2 hB)
  have h2 : ∀ t ∈ Icc a b, w t = (∫ r in a..t, w' r) + w a := fun t ht => by
    rw [integral_eq_of_hasDerivAt_off_countable_of_le w w' ht.1 h.countable
      (h.cont.mono (Icc_subset_Icc_right ht.2))
      (fun r hr => h.deriv r ⟨⟨hr.1.1, hr.1.2.trans_le ht.2⟩, hr.2⟩)
      (hi.mono_set (uIcc_subset_uIcc left_mem_uIcc (by rwa [uIcc_of_le hab.le]))), sub_add_cancel]
  exact fun t ht => ((h1 t ht).add_const (w a)).congr h2 (h2 t ht)

/-- The primitive of the force. -/
lemma hasDeriv_force (hab : a < b) (hg : ContDiff ℝ 2 g) (e : E) {v : ℝ → E}
    (hc : ContinuousOn w (Icc a b)) (hvc : ContinuousOn v (Icc a b))
    (hae : ∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = v t) : ∀ t ∈ Icc a b,
    HasDerivWithinAt (fun t => ∫ r in a..t, fderiv ℝ g (w r) e (w' r) (w' r))
      (fderiv ℝ g (w t) e (v t) (v t)) (Icc a b) t := by
  have hdg := continuous_fderiv_apply (hg.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2))
  have hF := continuousOn_quad hdg e hc hvc
  exact hasDerivWithinAt_primitive hab hF (hae.mono fun t h1 ht => by rw [h1 ht])

end momentum

end general

variable {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ}

/-- The inverse of a metric, as an operator, is of class `C¹`. -/
lemma exists_inverse (hg : ContDiff ℝ 1 g) (hp : ∀ x v, v ≠ 0 → 0 < g x v v) :
    ∃ J : R3 → R3 →L[ℝ] R3, (∀ x, ContDiffAt ℝ 1 J x) ∧
      ∀ x v, J x (evals (g x v)) = v ∧ evals (g x (J x v)) = v := by
  let Bx : R3 → R3 →L[ℝ] R3 := fun x => evals ∘L g x
  have hBx : ContDiff ℝ 1 Bx := contDiff_const.clm_comp hg
  refine ⟨fun x => (Bx x).inverse, fun x => ?_, fun x v => ?_⟩
  · obtain ⟨e, he⟩ := exists_equiv (hp x)
    have h1 := contDiffAt_map_inverse (n := 1) (𝕜 := ℝ) e
    rw [he] at h1
    exact h1.comp x hBx.contDiffAt
  · obtain ⟨e, he⟩ := exists_equiv (hp x)
    have h1 : Bx x = (e : R3 →L[ℝ] R3) := he.symm
    have h2 : ∀ v, evals (g x v) = e v := fun v => congrArg (fun T : R3 →L[ℝ] R3 => T v) h1
    beta_reduce
    rw [h1, ContinuousLinearMap.inverse_equiv, h2, h2]
    exact ⟨e.symm_apply_apply v, e.apply_symm_apply v⟩

/-- The velocity of a curve of smallest energy is continuous. -/
lemma Minimal.velocity {a b : ℝ} {S : Set ℝ} {w w' : ℝ → R3} (h : Minimal g a b S w w')
    (hab : a < b) (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v)
    {J : R3 → R3 →L[ℝ] R3} (hJ : ∀ x, ContDiffAt ℝ 1 J x)
    (hJ' : ∀ x v, J x (evals (g x v)) = v ∧ evals (g x (J x v)) = v) :
    ∃ ζ : ℝ → R3, (∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = J (w t) (ζ t)) ∧
      ∀ t ∈ Icc a b, HasDerivWithinAt w (J (w t) (ζ t)) (Icc a b) t ∧
        HasDerivWithinAt ζ (fun i => fderiv ℝ g (w t) (Pi.single i 1) (J (w t) (ζ t))
          (J (w t) (ζ t)) / 2) (Icc a b) t := by
  have hm := fun i : Fin 3 => h.momentum hab hg hs (Pi.single i 1)
  let R : Fin 3 → ℝ → ℝ := fun i t => ∫ r in a..t, fderiv ℝ g (w r) (Pi.single i 1) (w' r) (w' r)
  have hR : ∃ c : Fin 3 → ℝ, ∀ i, ∀ᵐ t : ℝ, t ∈ Ioo a b →
      2 * g (w t) (w' t) (Pi.single i 1) = R i t + c i := by
    choose c hc using fun i => (hm i).2
    exact ⟨c, hc⟩
  obtain ⟨c, hc⟩ := hR
  have hRc : ∀ i, ContinuousOn (R i) (Icc a b) := fun i => by
    have := intervalIntegral.continuousOn_primitive_interval' (hm i).1 left_mem_uIcc
    rwa [uIcc_of_le hab.le] at this
  have hRd := fun (i : Fin 3) (v : ℝ → R3) (hv : ContinuousOn v (Icc a b)) hae =>
    hasDeriv_force (w := w) (w' := w') (v := v) hab hg (Pi.single i 1) h.cont hv hae
  change ∀ i v, _ → _ → ∀ t ∈ Icc a b, HasDerivWithinAt (R i) _ _ _ at hRd
  clear_value R
  let ζ : ℝ → R3 := fun t i => (R i t + c i) / 2
  have hζ : ContinuousOn ζ (Icc a b) := continuousOn_pi.2 fun i =>
    ((hRc i).add continuousOn_const).div_const 2
  have hvc : ContinuousOn (fun t => J (w t) (ζ t)) (Icc a b) := fun t ht =>
    ((hJ (w t)).continuousAt.comp_continuousWithinAt (h.cont t ht)).clm_apply (hζ t ht)
  have hae : ∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = J (w t) (ζ t) := by
    filter_upwards [ae_all_iff.2 hc] with t h0 ht
    have h1 : evals (g (w t) (w' t)) = ζ t := funext fun i => by
      have := h0 i ht
      change g (w t) (w' t) (Pi.single i 1) = (R i t + c i) / 2
      linarith
    rw [← h1, (hJ' _ _).1]
  exact ⟨ζ, hae, fun t ht => ⟨h.hasDeriv hab hvc hae t ht, hasDerivWithinAt_pi.2 fun i =>
    ((hRd i _ hvc hae t ht).add_const (c i)).div_const 2⟩⟩

/-- **A curve of smallest energy is of class `C²` and satisfies the geodesic equation.** -/
theorem euler_lagrange {a b : ℝ} {S : Set ℝ} {w w' : ℝ → R3} (h : Minimal g a b S w w')
    (hab : a < b) (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v)
    (hp : ∀ x v, v ≠ 0 → 0 < g x v v) :
    ∃ v acc : ℝ → R3, (∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = v t) ∧
      ∀ t ∈ Icc a b, HasDerivWithinAt w (v t) (Icc a b) t ∧
        HasDerivWithinAt v (acc t) (Icc a b) t ∧ GeoEq g (w t) (v t) (acc t) := by
  obtain ⟨J, hJ, hJ'⟩ := exists_inverse (hg.of_le (by norm_num)) hp
  obtain ⟨ζ, hae, hd⟩ := h.velocity hab hg hs hJ hJ'
  set v : ℝ → R3 := fun t => J (w t) (ζ t) with hv
  have hvd : ∀ t ∈ Icc a b, DifferentiableWithinAt ℝ v (Icc a b) t := fun t ht =>
    (((hJ (w t)).differentiableAt le_rfl).comp_differentiableWithinAt t
      (hd t ht).1.differentiableWithinAt).clm_apply (hd t ht).2.differentiableWithinAt
  refine ⟨v, fun t => derivWithin v (Icc a b) t, hae, fun t ht =>
    ⟨(hd t ht).1, (hvd t ht).hasDerivWithinAt, fun z => ?_⟩⟩
  have hu := uniqueDiffOn_Icc hab t ht
  have k1 : ∀ i, g (w t) (derivWithin v (Icc a b) t) (Pi.single i 1) =
      (1 / 2) * fderiv ℝ g (w t) (Pi.single i 1) (v t) (v t) -
        fderiv ℝ g (w t) (v t) (v t) (Pi.single i 1) := fun i => by
    have d1 : HasDerivWithinAt (fun t => g (w t)) (fderiv ℝ g (w t) (v t)) (Icc a b) t :=
      ((hg.differentiable (by norm_num) (w t)).hasFDerivAt).comp_hasDerivWithinAt t (hd t ht).1
    have d2 := (d1.clm_apply (hvd t ht).hasDerivWithinAt).clm_apply
      (hasDerivWithinAt_const t (Icc a b) (Pi.single i (1 : ℝ) : R3))
    have d3 := hasDerivWithinAt_pi.1 (hd t ht).2 i
    have e : ∀ s, g (w s) (v s) (Pi.single i 1) = ζ s i := fun s =>
      congrFun (hJ' (w s) (ζ s)).2 i
    simp only [e] at d2
    have d4 := hu.eq_deriv _ d2 d3
    simp only [map_zero, add_zero, ContinuousLinearMap.add_apply] at d4
    linarith
  have k2 : g (w t) (derivWithin v (Icc a b) t) = (1 / 2 : ℝ) •
      ((ContinuousLinearMap.apply ℝ ℝ (v t)) ∘L (ContinuousLinearMap.apply ℝ _ (v t)) ∘L
        fderiv ℝ g (w t)) - fderiv ℝ g (w t) (v t) (v t) := covector_ext fun i => by
    rw [k1]; simp
  rw [k2]; simp

end MathlibExt.KhesinClosed
