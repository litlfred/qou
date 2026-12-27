import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound

/-!
# The absolute Gauss integral of two curves in a ball of a chart

`absGauss k R a e` is the integral of `|gauss|` over the curves `a` and `e`, in the coordinates of
the chart `k`, over the part of `a` in the ball of radius `R`. It bounds the winding number of a
loop (`windingNo_le_absGauss`), it adds up over joined curves, it does not change when a curve is
reversed, and it is at most the product of the speeds times the integral of `1/r²`
(`absGauss_le_kap`).

Archimedean step: T2 a change of variables on an interval
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]

/-! ### Integrals along a curve -/

omit [TopologicalSpace M] in
lemma restrict_Icc_eq_Ioo (a b : ℝ) :
    (volume : Measure ℝ).restrict (Icc a b) = volume.restrict (Ioo a b) :=
  (Measure.restrict_congr_set Ioo_ae_eq_Icc).symm

omit [TopologicalSpace M] in
lemma restrict_Ioc_eq_Ioo (a b : ℝ) :
    (volume : Measure ℝ).restrict (Ioc a b) = volume.restrict (Ioo a b) :=
  (Measure.restrict_congr_set Ioo_ae_eq_Ioc).symm

/-- The integral of `F(c, c')` along the curve `c` on `[0, 1]`, with the velocity in the chart `k`.
-/
def lineL (k : OpenPartialHomeomorph M R3) (F : M → R3 → ℝ≥0∞) (c : ℝ → M) : ℝ≥0∞ :=
  ∫⁻ t in Icc (0 : ℝ) 1, F (c t) (deriv (fun t => k (c t)) t)

/-- `F` is homogeneous of degree one in the velocity. -/
def Homog (F : M → R3 → ℝ≥0∞) : Prop :=
  ∀ (x : M) (r : ℝ) (v : R3), F x (r • v) = ENNReal.ofReal |r| * F x v

variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

/-- The integral along a curve that is run through at another speed. -/
lemma lintegral_affine (hF : Homog F) (c : ℝ → M) {α β : ℝ} (hα : α ≠ 0) (A : Set ℝ) :
    ∫⁻ t in (fun t => α * t + β) ⁻¹' A, F (c (α * t + β)) (deriv (fun t => k (c (α * t + β))) t) =
      ∫⁻ t in A, F (c t) (deriv (fun t => k (c t)) t) := by
  let φ : ℝ ≃ᵐ ℝ := (MeasurableEquiv.mulLeft₀ α hα).trans (MeasurableEquiv.addRight β)
  have hφ : ∀ t, φ t = α * t + β := fun t => rfl
  have h1 : ∀ t, deriv (fun t => k (c (α * t + β))) t = α • deriv (fun t => k (c t)) (φ t) :=
    fun t => by
      have h3 := deriv_comp_mul_left α (fun x => k (c (x + β))) t
      rw [deriv_comp_add_const (fun x => k (c x))] at h3
      exact h3
  have h2 : (volume : Measure ℝ).map φ = ENNReal.ofReal |α⁻¹| • volume := by
    have h3 : (φ : ℝ → ℝ) = (fun t => t + β) ∘ fun t => α * t := rfl
    rw [h3, ← Measure.map_map (by fun_prop) (by fun_prop), Real.map_volume_mul_left hα,
      Measure.map_smul, (measurePreserving_add_right volume β).map_eq]
  have h4 : (volume : Measure ℝ) = ENNReal.ofReal |α| • (volume : Measure ℝ).map φ := by
    rw [h2, smul_smul, ← ENNReal.ofReal_mul (abs_nonneg _), ← abs_mul, mul_inv_cancel₀ hα, abs_one,
      ENNReal.ofReal_one, one_smul]
  conv_rhs => rw [h4]
  rw [Measure.restrict_smul, lintegral_smul_measure, φ.measurableEmbedding.restrict_map,
    lintegral_map_equiv, smul_eq_mul]
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_congr fun t => ?_
  rw [h1, hF]
  rfl

lemma lineL_congr {c c' : ℝ → M} (h : ∀ t ∈ Icc (0 : ℝ) 1, c t = c' t) :
    lineL k F c = lineL k F c' := by
  unfold lineL
  rw [restrict_Icc_eq_Ioo]
  refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
  have h1 : (fun t => k (c t)) =ᶠ[𝓝 t] fun t => k (c' t) := by
    filter_upwards [Ioo_mem_nhds ht.1 ht.2] with r hr
    rw [h r (Ioo_subset_Icc_self hr)]
  rw [h1.deriv_eq, h t (Ioo_subset_Icc_self ht)]

lemma lineL_mono {F' : M → R3 → ℝ≥0∞} (h : ∀ x v, F x v ≤ F' x v) (c : ℝ → M) :
    lineL k F c ≤ lineL k F' c := lintegral_mono fun _ => h _ _

/-- The integral along the reversed curve. -/
lemma lineL_rev (hF : Homog F) (c : ℝ → M) : lineL k F (rev 1 c) = lineL k F c := by
  have h1 := lintegral_affine (k := k) hF c (α := -1) (β := 1) (by norm_num) (Icc 0 1)
  have h2 : (fun t : ℝ => -1 * t + 1) ⁻¹' Icc 0 1 = Icc 0 1 := by
    ext t; simp only [mem_preimage, mem_Icc]; constructor <;> rintro ⟨h, h'⟩ <;>
      constructor <;> linarith
  rw [h2] at h1
  refine Eq.trans ?_ h1
  have h3 : rev 1 c = fun t => c (-1 * t + 1) := funext fun t => by
    rw [rev]; congr 1; ring
  rw [h3]; rfl

/-- The integral along two joined curves. -/
lemma lineL_jn (hF : Homog F) (c c' : ℝ → M) :
    lineL k F (jn c c') = lineL k F c + lineL k F c' := by
  have h1 := lintegral_affine (k := k) hF c (α := 2) (β := 0) (by norm_num) (Ioo 0 1)
  have h2 := lintegral_affine (k := k) hF c' (α := 2) (β := -1) (by norm_num) (Ioo 0 1)
  have e1 : (fun t : ℝ => 2 * t + 0) ⁻¹' Ioo 0 1 = Ioo 0 (1 / 2) := by
    ext t; simp only [mem_preimage, mem_Ioo]; constructor <;> rintro ⟨h, h'⟩ <;>
      constructor <;> linarith
  have e2 : (fun t : ℝ => 2 * t + -1) ⁻¹' Ioo 0 1 = Ioo (1 / 2) 1 := by
    ext t; simp only [mem_preimage, mem_Ioo]; constructor <;> rintro ⟨h, h'⟩ <;>
      constructor <;> linarith
  rw [e1] at h1
  rw [e2] at h2
  have h3 : Ioc (0 : ℝ) 1 = Ioc 0 (1 / 2) ∪ Ioc (1 / 2) 1 :=
    (Ioc_union_Ioc_eq_Ioc (by norm_num) (by norm_num)).symm
  have h0 : ∀ c : ℝ → M, lineL k F c = ∫⁻ t in Ioo (0 : ℝ) 1,
      F (c t) (deriv (fun t => k (c t)) t) :=
    fun c => by rw [lineL, restrict_Icc_eq_Ioo]
  rw [h0 c, h0 c', ← h1, ← h2, h0, ← restrict_Ioc_eq_Ioo, h3, lintegral_union measurableSet_Ioc
    (Ioc_disjoint_Ioc_of_le le_rfl), restrict_Ioc_eq_Ioo, restrict_Ioc_eq_Ioo]
  congr 1
  · refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
    have h4 : (fun t => k (jn c c' t)) =ᶠ[𝓝 t] fun t => k (c (2 * t + 0)) := by
      filter_upwards [Iio_mem_nhds ht.2] with r hr
      rw [jn_left _ _ (le_of_lt hr), add_zero]
    rw [h4.deriv_eq, jn_left _ _ ht.2.le, add_zero]
  · refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
    have h4 : ∀ r, 1 / 2 < r → jn c c' r = c' (2 * r + -1) := fun r hr => by
      rw [jn, if_neg (not_le.2 hr)]; congr 1
    have h5 : (fun t => k (jn c c' t)) =ᶠ[𝓝 t] fun t => k (c' (2 * t + -1)) := by
      filter_upwards [Ioi_mem_nhds ht.1] with r hr
      rw [h4 r hr]
    rw [h5.deriv_eq, h4 t ht.1]

/-- The integral along the boundary of a cell. -/
lemma lineL_bdry (hF : Homog F) (e₁ e₂ e₃ e₄ : ℝ → M) : lineL k F (bdry e₁ e₂ e₃ e₄) =
    lineL k F e₁ + lineL k F e₂ + lineL k F e₃ + lineL k F e₄ := by
  rw [bdry, lineL_jn hF, lineL_jn hF, lineL_jn hF, lineL_rev hF, lineL_rev hF, add_assoc, add_assoc,
    add_assoc]

/-! ### The absolute Gauss integral -/

/-- The ball of radius `R` of the chart. -/
def chartBall (k : OpenPartialHomeomorph M R3) (R : ℝ) : Set M := k.source ∩ k ⁻¹' {z | nrm z < R}

/-- The integral of `|gauss|` over the curve `e`. -/
def gaussL (k : OpenPartialHomeomorph M R3) (e : ℝ → M) (x : M) (v : R3) : ℝ≥0∞ :=
  lineL k (fun y w => ‖gauss (k x) (k y) v w‖ₑ) e

/-- The absolute Gauss integral. -/
def absGauss (k : OpenPartialHomeomorph M R3) (R : ℝ) (a e : ℝ → M) : ℝ≥0∞ :=
  lineL k (fun x v => (chartBall k R).indicator (fun x => gaussL k e x v) x) a

omit [TopologicalSpace M] in
lemma gauss_smul_right (x y u v : R3) (r : ℝ) : gauss x y u (r • v) = r * gauss x y u v := by
  simp only [gauss, map_smul, dotProduct_smul, smul_eq_mul]

lemma gauss_smul_left (x y u v : R3) (r : ℝ) : gauss x y (r • u) v = r * gauss x y u v := by
  simp only [gauss, map_smul, LinearMap.smul_apply, dotProduct_smul, smul_eq_mul]

lemma homog_gauss_right (k : OpenPartialHomeomorph M R3) (x : M) (v : R3) :
    Homog fun (y : M) w => ‖gauss (k x) (k y) v w‖ₑ := fun y r w => by
  beta_reduce
  rw [gauss_smul_right, enorm_mul, Real.enorm_eq_ofReal_abs r]

lemma homog_gaussL (k : OpenPartialHomeomorph M R3) (e : ℝ → M) (R : ℝ) :
    Homog fun x v => (chartBall k R).indicator (fun x => gaussL k e x v) x := fun x r v => by
  beta_reduce
  by_cases hx : x ∈ chartBall k R
  · rw [indicator_of_mem hx, indicator_of_mem hx, gaussL, gaussL, lineL, lineL,
      ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    refine lintegral_congr fun t => ?_
    rw [gauss_smul_left, enorm_mul, Real.enorm_eq_ofReal_abs r]
  · rw [indicator_of_notMem hx, indicator_of_notMem hx, mul_zero]

lemma absGauss_jn_left (R : ℝ) (a a' e : ℝ → M) :
    absGauss k R (jn a a') e = absGauss k R a e + absGauss k R a' e :=
  lineL_jn (homog_gaussL k e R) a a'

lemma absGauss_rev_left (R : ℝ) (a e : ℝ → M) : absGauss k R (rev 1 a) e = absGauss k R a e :=
  lineL_rev (homog_gaussL k e R) a

/-! ### The winding number -/

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  [ChartedSpace H M]

omit [ChartedSpace H M] in
lemma inBall_eq (R : ℝ) (a : ℝ → M) : inBall k R a = Icc 0 1 ∩ a ⁻¹' chartBall k R := rfl

omit [ChartedSpace H M] in
lemma absGauss_eq (R : ℝ) {a : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (e : ℝ → M) :
    absGauss k R a e = ∫⁻ s in inBall k R a, gaussL k e (a s) (deriv (fun t => k (a t)) s) := by
  have hm := measurableSet_inBall k R ha
  have h1 : inBall k R a = Icc 0 1 ∩ inBall k R a := (inter_eq_right.2 fun s hs => hs.1).symm
  rw [h1, inter_comm, ← Measure.restrict_restrict hm, ← lintegral_indicator hm]
  refine setLIntegral_congr_fun measurableSet_Icc fun s hs => ?_
  by_cases h : a s ∈ chartBall k R
  · have h2 : s ∈ inBall k R a := ⟨hs, h⟩
    beta_reduce
    rw [indicator_of_mem h, indicator_of_mem h2]
  · have h2 : s ∉ inBall k R a := fun h3 => h h3.2
    beta_reduce
    rw [indicator_of_notMem h, indicator_of_notMem h2]

omit [ChartedSpace H M] in
lemma aemeasurable_gaussL (R : ℝ) {a e : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
    (he : ContinuousOn e (Icc 0 1)) (hek : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) :
    AEMeasurable (fun s => gaussL k e (a s) (deriv (fun t => k (a t)) s))
      (volume.restrict (inBall k R a)) := by
  have h1 : AEMeasurable (fun s => k (a s)) (volume.restrict (inBall k R a)) :=
    (k.continuousOn.comp (ha.mono fun s hs => hs.1) fun s hs => hs.2.1).aemeasurable
      (measurableSet_inBall k R ha)
  have h2 : AEMeasurable (fun t => k (e t)) (volume.restrict (Icc (0 : ℝ) 1)) :=
    (k.continuousOn.comp he hek).aemeasurable measurableSet_Icc
  have h3 : AEMeasurable (fun p : ℝ × ℝ => ‖gauss (k (a p.1)) (k (e p.2))
      (deriv (fun t => k (a t)) p.1) (deriv (fun t => k (e t)) p.2)‖ₑ)
      ((volume.restrict (inBall k R a)).prod (volume.restrict (Icc (0 : ℝ) 1))) :=
    (measurable_gauss.comp_aemeasurable ((h1.comp_fst.prodMk h2.comp_snd).prodMk
      (((measurable_deriv _).comp measurable_fst).aemeasurable.prodMk
        ((measurable_deriv _).comp measurable_snd).aemeasurable))).enorm
  exact h3.lintegral_prod_right'

omit [ChartedSpace H M] in
/-- The absolute Gauss integral over the boundary of a cell. -/
lemma absGauss_bdry (R : ℝ) {a e₁ e₂ e₃ e₄ : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
    (h : ∀ e ∈ ({e₁, e₂, e₃, e₄} : Set (ℝ → M)), ContinuousOn e (Icc 0 1) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) : absGauss k R a (bdry e₁ e₂ e₃ e₄) =
      absGauss k R a e₁ + absGauss k R a e₂ + absGauss k R a e₃ + absGauss k R a e₄ := by
  have h1 : ∀ x v, gaussL k (bdry e₁ e₂ e₃ e₄) x v =
      gaussL k e₁ x v + gaussL k e₂ x v + gaussL k e₃ x v + gaussL k e₄ x v := fun x v =>
    lineL_bdry (homog_gauss_right k x v) _ _ _ _
  have m := fun e he => aemeasurable_gaussL (k := k) R ha (h e he).1 (h e he).2
  simp_rw [absGauss_eq R ha, h1]
  rw [lintegral_add_right' _ (m e₄ (by simp)), lintegral_add_right' _ (m e₃ (by simp)),
    lintegral_add_right' _ (m e₂ (by simp))]

variable [T2Space M]

/-- **The winding number of a loop is at most four times the absolute Gauss integral.** -/
theorem windingNo_le_absGauss (hk : SmoothChart I k) {e : ℝ → M}
    (he : ClosedCurve 1 fun t => k (e t)) (hek : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) {a : ℝ → M}
    (ha : IsLoop I a) (hd : Apart a e) {ρ B R : ℝ}
    (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (k (e t)) ≤ ρ) (hB0 : 0 ≤ B)
    (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv (fun t => k (e t)) t) ≤ B)
    (hR : ρ + B < R) :
    ENNReal.ofReal |windingNo k 1 (fun t => k (e t)) a 1| ≤ 4 * absGauss k R a e := by
  have hd' : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (k (e t)) :=
    fun s hs t ht => by rw [k.left_inv (hek t ht)]; exact hd s hs t ht
  have h1 := windingNo_bound hk he ha.piecewise hd' hρ hB0 hB hR ha.closed
  have h2 := integrableOn_inBall hk he ha.piecewise hd' R
  refine (ENNReal.ofReal_le_ofReal h1).trans ?_
  rw [ENNReal.ofReal_mul (by norm_num), absGauss_eq R (continuousOn_of_piecewise ha.piecewise),
    ofReal_integral_eq_lintegral_ofReal h2.abs (Eventually.of_forall fun s => abs_nonneg _)]
  have h4 : ENNReal.ofReal 4 = 4 := by norm_num
  rw [h4]
  refine mul_le_mul_left' (lintegral_mono fun s => ?_) 4
  rw [← Real.enorm_eq_ofReal_abs]
  refine (enorm_integral_le_lintegral_enorm _).trans ?_
  exact lintegral_mono' (Measure.restrict_mono Ioc_subset_Icc_self le_rfl) le_rfl

end

/-! ### The bound by `1/r²` -/

/-- The kernel `1/(4πr²)` in the chart, on the closed ball of radius `R`. -/
def kap (k : OpenPartialHomeomorph M R3) (R : ℝ) (x y : M) : ℝ≥0∞ :=
  (k.source ∩ k ⁻¹' {z | nrm z ≤ R}).indicator (fun _ => (1 : ℝ≥0∞)) x *
    (k.source ∩ k ⁻¹' {z | nrm z ≤ R}).indicator (fun _ => (1 : ℝ≥0∞)) y *
      ENNReal.ofReal (ker (k x - k y))

lemma kap_of_mem {R : ℝ} {x y : M} (hx : x ∈ k.source ∧ nrm (k x) ≤ R)
    (hy : y ∈ k.source ∧ nrm (k y) ≤ R) : kap k R x y = ENNReal.ofReal (ker (k x - k y)) := by
  have hx' : x ∈ k.source ∩ k ⁻¹' {z | nrm z ≤ R} := hx
  have hy' : y ∈ k.source ∩ k ⁻¹' {z | nrm z ≤ R} := hy
  rw [kap, indicator_of_mem hx', indicator_of_mem hy', one_mul, one_mul]

lemma kap_symm (R : ℝ) (x y : M) : kap k R x y = kap k R y x := by
  rw [kap, kap, ker_sub_comm, mul_comm (indicator _ _ x)]

lemma gaussL_le_kap {R E : ℝ} {e : ℝ → M}
    (he : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source ∧ nrm (k (e t)) ≤ R)
    (hE : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e t)) t) ≤ E) {x : M}
    (hx : x ∈ k.source ∧ nrm (k x) ≤ R) {A : ℝ} {v : R3} (hv : nrm v ≤ A) :
    gaussL k e x v ≤ ENNReal.ofReal (6 * (A * E)) * ∫⁻ t in Icc (0 : ℝ) 1, kap k R x (e t) := by
  rw [gaussL, lineL, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hE] with t h1 ht
  have hA0 : 0 ≤ A := (nrm_nonneg _).trans hv
  have h2 := (abs_gauss_le (k x) (k (e t)) v (deriv (fun t => k (e t)) t))
  rw [kap_of_mem hx (he t ht), Real.enorm_eq_ofReal_abs,
    ← ENNReal.ofReal_mul (by have := (nrm_nonneg _).trans (h1 ht); positivity)]
  refine ENNReal.ofReal_le_ofReal (h2.trans ?_)
  have h3 := mul_le_mul ((norm_le_nrm v).trans hv) ((norm_le_nrm _).trans (h1 ht))
    (norm_nonneg _) hA0
  have h4 := mul_le_mul_of_nonneg_left h3 (mul_nonneg (by norm_num : (0 : ℝ) ≤ 6)
    (ker_nonneg (k x - k (e t))))
  linarith

/-- **The absolute Gauss integral is at most the speeds times the integral of `1/r²`.** -/
theorem absGauss_le_kap {R A E : ℝ} {a e : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
    (hA : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ k.source → nrm (k (a s)) ≤ R →
      nrm (deriv (fun t => k (a t)) s) ≤ A)
    (he : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source ∧ nrm (k (e t)) ≤ R)
    (hE : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e t)) t) ≤ E) :
    absGauss k R a e ≤ ENNReal.ofReal (6 * (A * E)) *
      ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, kap k R (a s) (e t) := by
  rw [absGauss_eq R ha, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine le_trans ?_ (lintegral_mono' (Measure.restrict_mono (fun s hs => hs.1 :
    inBall k R a ⊆ Icc 0 1) le_rfl) le_rfl)
  refine lintegral_mono_ae ((ae_restrict_iff' (measurableSet_inBall k R ha)).2 ?_)
  filter_upwards [hA] with s h1 hs
  exact gaussL_le_kap he hE ⟨hs.2.1, hs.2.2.le⟩ (h1 hs.1 hs.2.1 hs.2.2.le)

end

end MathlibExt.KhesinClosed
