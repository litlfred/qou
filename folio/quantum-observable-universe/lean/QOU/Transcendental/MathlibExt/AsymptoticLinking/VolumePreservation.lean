import QOU.Transcendental.MathlibExt.AsymptoticLinking.FlowOfField
import QOU.Transcendental.MathlibExt.AsymptoticLinking.BiotSavartPotential
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Topology.MetricSpace.ThickenedIndicator

/-!
# The flow of a divergence-free field preserves volume

`ξ` is a divergence-free field of class `C¹` with compact support on `ℝ³`, and `g` its flow. Then
every `g_t` preserves Lebesgue measure (`volume_preserving_flow`). Only the field has to be
differentiable; nothing is assumed about the derivative of the flow.

The proof. Compare `g_h` with one Euler step `ψ_h(x) = x + h ξ(x)`. They differ by `O(h²)`, and
`det Dψ_h = 1 + h div ξ + O(h²) = 1 + O(h²)`. So `∫ φ ∘ g_h = ∫ φ + O(h²)` for every Lipschitz `φ`
with compact support, with a constant that depends only on the Lipschitz constant and the maximum of
`φ`. By the group law, applied to `φ ∘ g_t`, the function `t ↦ ∫ φ ∘ g_t` has derivative zero, so it
is constant.

Archimedean step: T2 Liouville's theorem by one Euler step
-/

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.AsymptoticLinking

variable {ξ : E3 → E3} {K : ℝ≥0} {Ξ : ℝ} {g : ℝ → E3 → E3}

/-! ### One Euler step -/

/-- The Euler step `x + h ξ(x)`. -/
def step (ξ : E3 → E3) (h : ℝ) (x : E3) : E3 := x + h • ξ x

/-- The flow and the Euler step differ by `O(h²)`. -/
lemma norm_flow_sub_step_le (hK : LipschitzWith K ξ) (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ) (h0 : ∀ x, g 0 x = x)
    (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t) (h : ℝ) (x : E3) :
    ‖g h x - step ξ h x‖ ≤ K * Ξ * h ^ 2 := by
  have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
  have h1 : ∀ s, ‖g s x - x‖ ≤ Ξ * |s| := fun s => by
    have := (lipschitz_time hd hΞ x).dist_le_mul s 0
    beta_reduce at this
    rwa [h0, dist_eq_norm, Real.coe_toNNReal _ hΞ0, Real.dist_eq, sub_zero] at this
  have hF : ∀ s ∈ Icc (-|h|) |h|, HasDerivWithinAt (fun s => g s x - s • ξ x)
      (ξ (g s x) - (1 : ℝ) • ξ x) (Icc (-|h|) |h|) s := fun s _ =>
    ((hd x s).sub ((hasDerivAt_id s).smul_const (ξ x))).hasDerivWithinAt
  have hb : ∀ s ∈ Icc (-|h|) |h|, ‖ξ (g s x) - (1 : ℝ) • ξ x‖ ≤ K * (Ξ * |h|) := fun s hs => by
    rw [one_smul]
    refine (hK.norm_sub_le _ _).trans ?_
    gcongr
    exact (h1 s).trans (mul_le_mul_of_nonneg_left (abs_le.2 hs) hΞ0)
  have := (convex_Icc (-|h|) |h|).norm_image_sub_le_of_norm_hasDerivWithin_le hF hb
    (x := 0) (y := h) ⟨by simp, abs_nonneg h⟩ ⟨neg_abs_le h, le_abs_self h⟩
  rw [h0, zero_smul, sub_zero, sub_zero, Real.norm_eq_abs] at this
  calc ‖g h x - step ξ h x‖ = ‖g h x - h • ξ x - x‖ := by rw [step]; congr 1; abel
    _ ≤ K * (Ξ * |h|) * |h| := this
    _ = K * Ξ * h ^ 2 := by rw [← sq_abs h]; ring

lemma step_injective (hK : LipschitzWith K ξ) {h : ℝ} (hh : |h| * K < 1) :
    Function.Injective (step ξ h) := by
  intro x y hxy
  have h1 : x - y = h • (ξ y - ξ x) := by
    have : x + h • ξ x = y + h • ξ y := hxy
    rw [smul_sub, sub_eq_sub_iff_add_eq_add, this]; abel
  have h2 : ‖x - y‖ ≤ |h| * K * ‖x - y‖ := by
    conv_lhs => rw [h1, norm_smul, Real.norm_eq_abs]
    rw [mul_assoc, norm_sub_rev x y]
    exact mul_le_mul_of_nonneg_left (hK.norm_sub_le _ _) (abs_nonneg h)
  have h3 : ‖x - y‖ = 0 := by
    have := norm_nonneg (x - y)
    nlinarith
  exact sub_eq_zero.1 (norm_eq_zero.1 h3)

lemma step_surjective (hK : LipschitzWith K ξ) {h : ℝ} (hh : |h| * K < 1) :
    Function.Surjective (step ξ h) := by
  intro y
  have hc : ContractingWith (‖h‖₊ * K) fun z => y - h • ξ z := by
    refine ⟨by rw [← NNReal.coe_lt_coe]; simpa using hh, ?_⟩
    have := (LipschitzWith.const y).sub ((lipschitzWith_smul h).comp hK)
    simpa [Function.comp_def] using this
  refine ⟨hc.fixedPoint, ?_⟩
  have : y - h • ξ hc.fixedPoint = hc.fixedPoint := hc.fixedPoint_isFixedPt
  rw [step]
  exact (sub_eq_iff_eq_add.1 this).symm

/-- The determinant of the Euler step is `1 + O(h²)` when `ξ` is divergence-free. -/
lemma exists_det_bound (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ h : ℝ, |h| ≤ 1 → ∀ x, |(ContinuousLinearMap.id ℝ E3 +
      h • fderiv ℝ ξ x).det - 1| ≤ C * h ^ 2 := by
  obtain ⟨M, hM⟩ := (hs.fderiv (𝕜 := ℝ)).exists_bound_of_continuous (hξ.continuous_fderiv one_ne_zero)
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0)
  have ha : ∀ x i j, |fderiv ℝ ξ x (e j) i| ≤ M := fun x i j => by
    refine (norm_le_pi_norm (fderiv ℝ ξ x (e j)) i).trans ?_
    refine ((fderiv ℝ ξ x).le_opNorm _).trans ?_
    have : ‖(e j : E3)‖ = 1 := by simp [e, Pi.norm_single]
    rw [this, mul_one]; exact hM x
  refine ⟨6 * M ^ 2 + 6 * M ^ 3, by positivity, fun h hh x => ?_⟩
  set a : Fin 3 → Fin 3 → ℝ := fun i j => fderiv ℝ ξ x (e j) i with hadef
  have hdet : ∀ L : E3 →ₗ[ℝ] E3, LinearMap.det L =
      L (e 0) 0 * L (e 1) 1 * L (e 2) 2 - L (e 0) 0 * L (e 2) 1 * L (e 1) 2 -
      L (e 1) 0 * L (e 0) 1 * L (e 2) 2 + L (e 1) 0 * L (e 2) 1 * L (e 0) 2 +
      L (e 2) 0 * L (e 0) 1 * L (e 1) 2 - L (e 2) 0 * L (e 1) 1 * L (e 0) 2 := by
    intro L
    have he : ∀ j, (fun j' => if j' = j then (1 : ℝ) else 0) = e j := fun j => by
      ext k; simp [e, Pi.single_apply]
    rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix' L).det_fin_three]
    simp only [LinearMap.toMatrix'_apply, he]
  have htr : a 0 0 + a 1 1 + a 2 2 = 0 := by
    have := hdiv x
    rwa [div, Fin.sum_univ_three] at this
  have hA : ∀ i j, |a i j| ≤ M := fun i j => ha x i j
  have p2 : ∀ i j k l, |a i j * a k l| ≤ M ^ 2 := fun i j k l => by
    rw [abs_mul, pow_two]; exact mul_le_mul (hA _ _) (hA _ _) (abs_nonneg _) hM0
  have p3 : ∀ i j k l m n, |a i j * a k l * a m n| ≤ M ^ 3 := fun i j k l m n => by
    rw [abs_mul, pow_succ]
    exact mul_le_mul (p2 _ _ _ _) (hA _ _) (abs_nonneg _) (by positivity)
  set m2 := a 0 0 * a 1 1 - a 0 1 * a 1 0 + (a 0 0 * a 2 2 - a 0 2 * a 2 0) +
    (a 1 1 * a 2 2 - a 1 2 * a 2 1) with hm2
  set m3 := a 0 0 * a 1 1 * a 2 2 - a 0 0 * a 1 2 * a 2 1 - a 0 1 * a 1 0 * a 2 2 +
    a 0 1 * a 1 2 * a 2 0 + a 0 2 * a 1 0 * a 2 1 - a 0 2 * a 1 1 * a 2 0 with hm3
  have b2 : |m2| ≤ 6 * M ^ 2 := by
    have := abs_le.1 (p2 0 0 1 1); have := abs_le.1 (p2 0 1 1 0); have := abs_le.1 (p2 0 0 2 2)
    have := abs_le.1 (p2 0 2 2 0); have := abs_le.1 (p2 1 1 2 2); have := abs_le.1 (p2 1 2 2 1)
    rw [abs_le]; constructor <;> linarith
  have b3 : |m3| ≤ 6 * M ^ 3 := by
    have := abs_le.1 (p3 0 0 1 1 2 2); have := abs_le.1 (p3 0 0 1 2 2 1)
    have := abs_le.1 (p3 0 1 1 0 2 2); have := abs_le.1 (p3 0 1 1 2 2 0)
    have := abs_le.1 (p3 0 2 1 0 2 1); have := abs_le.1 (p3 0 2 1 1 2 0)
    rw [abs_le]; constructor <;> linarith
  have e1 : (ContinuousLinearMap.id ℝ E3 + h • fderiv ℝ ξ x).det - 1 = h ^ 2 * (m2 + h * m3) := by
    have hL : ∀ i j, (ContinuousLinearMap.id ℝ E3 + h • fderiv ℝ ξ x).toLinearMap (e j) i =
        (e j : E3) i + h * a i j := fun i j => rfl
    rw [ContinuousLinearMap.det, hdet]
    simp only [hL]
    simp [hm2, hm3, e]
    linear_combination h * htr
  rw [e1, abs_mul, abs_of_nonneg (sq_nonneg h), mul_comm]
  refine mul_le_mul_of_nonneg_right ((abs_add_le _ _).trans (add_le_add b2 ?_)) (sq_nonneg h)
  rw [abs_mul]
  calc |h| * |m3| ≤ 1 * (6 * M ^ 3) := mul_le_mul hh b3 (abs_nonneg _) zero_le_one
    _ = _ := one_mul _

/-! ### Integrals of Lipschitz functions -/

/-- **One step.** `∫ φ ∘ g_h = ∫ φ + O(h²)`. -/
lemma exists_step_bound (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) (hK : LipschitzWith K ξ) (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ)
    (h0 : ∀ x, g 0 x = x) (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t)
    {φ : E3 → ℝ} {L : ℝ≥0} (hφ : LipschitzWith L φ) (hφs : HasCompactSupport φ) :
    ∃ C : ℝ, ∀ h : ℝ, |h| ≤ 1 → |h| * K < 1 →
      |(∫ x, φ (g h x)) - ∫ x, φ x| ≤ C * h ^ 2 := by
  obtain ⟨B, hB⟩ := hφs.exists_bound_of_continuous hφ.continuous
  have hB0 : 0 ≤ B := (norm_nonneg _).trans (hB 0)
  obtain ⟨C, hC0, hC⟩ := exists_det_bound hξ hs hdiv
  have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
  set N := tsupport ξ
  have hN : IsCompact N := hs
  refine ⟨(L * (K * Ξ) + C * B) * volume.real N, fun h h1 hhK => ?_⟩
  have hz : ∀ x ∉ N, ξ x = 0 := fun x hx => image_eq_zero_of_notMem_tsupport hx
  have hz' : ∀ x ∉ N, fderiv ℝ ξ x = 0 := fun x hx =>
    image_eq_zero_of_notMem_tsupport fun h => hx (tsupport_fderiv_subset ℝ h)
  have hgx : ∀ x ∉ N, g h x = x := fun x hx => flow_eq_self h0 hd hK (hz x hx) h
  have hψx : ∀ x ∉ N, step ξ h x = x := fun x hx => by rw [step, hz x hx, smul_zero, add_zero]
  have hψ : ∀ x, HasFDerivAt (step ξ h) (ContinuousLinearMap.id ℝ E3 + h • fderiv ℝ ξ x) x :=
    fun x => (hasFDerivAt_id x).add ((hξ.differentiable one_ne_zero x).hasFDerivAt.const_smul h)
  have hψc : Continuous (step ξ h) := continuous_id.add (hξ.continuous.const_smul h)
  have hgc : Continuous (g h) := (lipschitz_space h0 hd hK h).continuous
  set J : E3 → ℝ := fun x => |(ContinuousLinearMap.id ℝ E3 + h • fderiv ℝ ξ x).det|
  have hJc : Continuous J := by
    have h1 : Continuous fun x => ContinuousLinearMap.id ℝ E3 + h • fderiv ℝ ξ x :=
      continuous_const.add ((hξ.continuous_fderiv one_ne_zero).const_smul h)
    exact (ContinuousLinearMap.continuous_det.comp h1).abs
  have det_id : (ContinuousLinearMap.id ℝ E3).det = 1 := LinearMap.det_id (A := ℝ) (M := E3)
  -- a function that agrees with `φ` off `N` has compact support
  have supp : ∀ {F : E3 → ℝ}, (∀ x ∉ N, F x = φ x) → HasCompactSupport F := fun {F} hF =>
    HasCompactSupport.intro (hN.union hφs) fun x hx => by
      rw [hF x fun h => hx (Or.inl h)]
      exact image_eq_zero_of_notMem_tsupport fun h => hx (Or.inr h)
  have i1 : Integrable fun x => φ (g h x) := (hφ.continuous.comp hgc).integrable_of_hasCompactSupport
    (supp fun x hx => by rw [Function.comp_apply, hgx x hx])
  have i2 : Integrable fun x => J x * φ (step ξ h x) :=
    (hJc.mul (hφ.continuous.comp hψc)).integrable_of_hasCompactSupport
      (supp fun x hx => by
        have : J x = 1 := by simp only [J]; rw [hz' x hx, smul_zero, add_zero, det_id, abs_one]
        change J x * φ (step ξ h x) = φ x
        rw [this, one_mul, hψx x hx])
  have hcv : ∫ x, φ x = ∫ x, J x * φ (step ξ h x) := by
    have := integral_image_eq_integral_abs_det_fderiv_smul volume MeasurableSet.univ
      (fun x _ => (hψ x).hasFDerivWithinAt) ((step_injective hK hhK).injOn) φ
    rw [image_univ, (step_surjective hK hhK).range_eq, setIntegral_univ, setIntegral_univ] at this
    exact this
  have hpt : ∀ x, |φ (g h x) - J x * φ (step ξ h x)| ≤ (L * (K * Ξ) + C * B) * h ^ 2 := by
    intro x
    have a1 : |φ (g h x) - φ (step ξ h x)| ≤ L * (K * Ξ * h ^ 2) := by
      refine (hφ.norm_sub_le _ _).trans ?_
      gcongr
      exact norm_flow_sub_step_le hK hΞ h0 hd h x
    have a2 : |J x - 1| ≤ C * h ^ 2 := by
      refine le_trans ?_ (hC h h1 x)
      have := abs_abs_sub_abs_le_abs_sub (ContinuousLinearMap.id ℝ E3 + h • fderiv ℝ ξ x).det 1
      rwa [abs_one] at this
    have a3 : |φ (step ξ h x)| ≤ B := hB _
    calc |φ (g h x) - J x * φ (step ξ h x)|
        = |(φ (g h x) - φ (step ξ h x)) - (J x - 1) * φ (step ξ h x)| := by congr 1; ring
      _ ≤ |φ (g h x) - φ (step ξ h x)| + |(J x - 1) * φ (step ξ h x)| := abs_sub _ _
      _ ≤ L * (K * Ξ * h ^ 2) + C * h ^ 2 * B := by
          rw [abs_mul]
          exact add_le_add a1 (mul_le_mul a2 a3 (abs_nonneg _) (by positivity))
      _ = _ := by ring
  have hoff : ∀ x ∉ N, φ (g h x) - J x * φ (step ξ h x) = 0 := fun x hx => by
    have : J x = 1 := by simp only [J]; rw [hz' x hx, smul_zero, add_zero, det_id, abs_one]
    rw [hgx x hx, hψx x hx, this, one_mul, sub_self]
  rw [hcv, ← integral_sub i1 i2, ← setIntegral_eq_integral_of_forall_compl_eq_zero hoff]
  have := norm_setIntegral_le_of_norm_le_const (μ := volume)
    (f := fun x => φ (g h x) - J x * φ (step ξ h x)) hN.measure_lt_top fun x _ => hpt x
  calc _ ≤ _ := this
    _ = _ := by ring

/-- `∫ φ ∘ g_t = ∫ φ` for every Lipschitz `φ` with compact support. -/
lemma integral_comp_flow (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) (hK : LipschitzWith K ξ) (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ)
    (h0 : ∀ x, g 0 x = x) (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t)
    {φ : E3 → ℝ} {L : ℝ≥0} (hφ : LipschitzWith L φ) (hφs : HasCompactSupport φ) (t : ℝ) :
    ∫ x, φ (g t x) = ∫ x, φ x := by
  let I : ℝ → ℝ := fun t => ∫ x, φ (g t x)
  have hI : ∀ t, HasDerivAt I 0 t := by
    intro t
    have hsupp : HasCompactSupport fun x => φ (g t x) := by
      refine HasCompactSupport.intro (hs.isCompact.union hφs) fun x hx => ?_
      rw [flow_eq_self h0 hd hK (image_eq_zero_of_notMem_tsupport fun h => hx (Or.inl h))]
      exact image_eq_zero_of_notMem_tsupport fun h => hx (Or.inr h)
    obtain ⟨C, hC⟩ := exists_step_bound hξ hs hdiv hK hΞ h0 hd
      (hφ.comp (lipschitz_space h0 hd hK t)) hsupp
    rw [hasDerivAt_iff_isLittleO_nhds_zero]
    refine (Asymptotics.IsBigO.of_bound C ?_).trans_isLittleO
      (Asymptotics.isLittleO_pow_id (n := 2) one_lt_two)
    have hc : Tendsto (fun h : ℝ => |h| * K) (𝓝 0) (𝓝 0) := by
      have : Continuous fun h : ℝ => |h| * K := by fun_prop
      simpa using this.tendsto 0
    filter_upwards [Metric.closedBall_mem_nhds (0 : ℝ) one_pos, hc.eventually (gt_mem_nhds one_pos)]
      with h h1 h2
    have := hC h (by simpa using h1) h2
    rw [smul_zero, sub_zero, Real.norm_eq_abs, Real.norm_of_nonneg (sq_nonneg h)]
    simp only [I, Function.comp_def, flow_add h0 hd hK] at this ⊢
    exact this
  have hconst := is_const_of_deriv_eq_zero (fun t => (hI t).differentiableAt) (fun t => (hI t).deriv)
  have := hconst t 0
  simpa [I, h0] using this

/-- The flow does not increase the volume of a compact set. -/
lemma measure_preimage_le (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) (hK : LipschitzWith K ξ) (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ)
    (h0 : ∀ x, g 0 x = x) (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t)
    {A : Set E3} (hA : IsCompact A) (t : ℝ) : volume (g t ⁻¹' A) ≤ volume A := by
  have hgc : Continuous (g t) := (lipschitz_space h0 hd hK t).continuous
  have hlim : Tendsto (fun r => volume (Metric.thickening r A)) (𝓝[>] 0) (𝓝 (volume A)) := by
    have := tendsto_measure_thickening (μ := (volume : Measure E3)) (s := A)
      ⟨1, one_pos, (hA.isBounded.thickening (δ := 1)).measure_lt_top.ne⟩
    rwa [hA.isClosed.closure_eq] at this
  refine ge_of_tendsto hlim ?_
  filter_upwards [self_mem_nhdsWithin] with r hr
  have hr0 : 0 < r := hr
  let φ : E3 → ℝ := fun x => (thickenedIndicator hr0 A x : ℝ)
  have hφL : LipschitzWith r.toNNReal⁻¹ φ := by
    have hc : LipschitzWith 1 ((↑) : ℝ≥0 → ℝ) :=
      LipschitzWith.of_dist_le_mul fun a b => by rw [NNReal.coe_one, one_mul]; exact le_rfl
    have := hc.comp (lipschitzWith_thickenedIndicator hr0 A)
    rw [one_mul] at this
    exact this
  have hz : ∀ x ∉ Metric.thickening r A, φ x = 0 := fun x hx => by
    simp only [φ]; rw [thickenedIndicator_zero hr0 A hx]; rfl
  have hφs : HasCompactSupport φ :=
    HasCompactSupport.intro (hA.isBounded.thickening (δ := r)).isCompact_closure
      fun x hx => hz x fun h => hx (subset_closure h)
  have hφ0 : ∀ x, 0 ≤ φ x := fun x => NNReal.coe_nonneg _
  have hφ1 : ∀ x, φ x ≤ 1 := fun x => by exact_mod_cast thickenedIndicator_le_one hr0 A x
  have hint := integral_comp_flow hξ hs hdiv hK hΞ h0 hd hφL hφs t
  have i1 : Integrable φ := hφL.continuous.integrable_of_hasCompactSupport hφs
  have i2 : Integrable fun x => φ (g t x) := by
    refine (hφL.continuous.comp hgc).integrable_of_hasCompactSupport ?_
    refine HasCompactSupport.intro (hs.isCompact.union hφs) fun x hx => ?_
    rw [Function.comp_apply,
      flow_eq_self h0 hd hK (image_eq_zero_of_notMem_tsupport fun h => hx (Or.inl h))]
    exact image_eq_zero_of_notMem_tsupport fun h => hx (Or.inr h)
  have hl : ∫⁻ x, ENNReal.ofReal (φ (g t x)) = ∫⁻ x, ENNReal.ofReal (φ x) := by
    rw [← ofReal_integral_eq_lintegral_ofReal i2 (Eventually.of_forall fun x => hφ0 _),
      ← ofReal_integral_eq_lintegral_ofReal i1 (Eventually.of_forall hφ0), hint]
  have hAm : MeasurableSet (g t ⁻¹' A) := hA.measurableSet.preimage hgc.measurable
  calc volume (g t ⁻¹' A) = ∫⁻ x, (g t ⁻¹' A).indicator 1 x := (lintegral_indicator_one hAm).symm
    _ ≤ ∫⁻ x, ENNReal.ofReal (φ (g t x)) := by
        refine lintegral_mono fun x => ?_
        by_cases hx : x ∈ g t ⁻¹' A
        · rw [indicator_of_mem hx]
          simp only [φ]
          rw [thickenedIndicator_one hr0 A hx]; simp
        · rw [indicator_of_notMem hx]; exact zero_le
    _ = ∫⁻ x, ENNReal.ofReal (φ x) := hl
    _ ≤ ∫⁻ x, (Metric.thickening r A).indicator 1 x := by
        refine lintegral_mono fun x => ?_
        by_cases hx : x ∈ Metric.thickening r A
        · rw [indicator_of_mem hx]; exact ENNReal.ofReal_le_one.2 (hφ1 x)
        · rw [hz x hx]; simp
    _ = _ := lintegral_indicator_one Metric.isOpen_thickening.measurableSet

/-- **Liouville's theorem** for a divergence-free field of class `C¹` with compact support: its
flow preserves volume. -/
theorem volume_preserving_flow (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) (hK : LipschitzWith K ξ) (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ)
    (h0 : ∀ x, g 0 x = x) (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t) (t : ℝ) :
    MeasurePreserving (g t) volume volume := by
  have hgc : ∀ t, Continuous (g t) := fun t => (lipschitz_space h0 hd hK t).continuous
  have hinv : ∀ s x, g (-s) (g s x) = x := fun s x => by
    rw [← flow_add h0 hd hK, neg_add_cancel, h0]
  have hpre : ∀ (s : ℝ) (A : Set E3), g s ⁻¹' (g (-s) ⁻¹' A) = A := fun s A => by
    ext x; simp [hinv]
  have hcomp : ∀ A : Set E3, IsCompact A → volume (g t ⁻¹' A) = volume A := by
    intro A hA
    refine le_antisymm (measure_preimage_le hξ hs hdiv hK hΞ h0 hd hA t) ?_
    have hA' : IsCompact (g t ⁻¹' A) := by
      have : g t ⁻¹' A = g (-t) '' A := by
        ext x
        refine ⟨fun hx => ⟨g t x, hx, hinv t x⟩, ?_⟩
        rintro ⟨y, hy, rfl⟩
        have := hinv (-t) y
        rw [neg_neg] at this
        rwa [mem_preimage, this]
      rw [this]
      exact hA.image (hgc _)
    have := measure_preimage_le hξ hs hdiv hK hΞ h0 hd hA' (-t)
    have e : g (-t) ⁻¹' (g t ⁻¹' A) = A := by
      have := hpre (-t) A
      rwa [neg_neg] at this
    rwa [e] at this
  refine ⟨(hgc t).measurable, ?_⟩
  set ν := Measure.map (g t) (volume : Measure E3)
  have hν : ∀ A : Set E3, IsCompact A → ν A = volume A := fun A hA => by
    rw [Measure.map_apply (hgc t).measurable hA.measurableSet, hcomp A hA]
  haveI : IsFiniteMeasureOnCompacts ν := ⟨fun A hA => by rw [hν A hA]; exact hA.measure_lt_top⟩
  haveI : IsLocallyFiniteMeasure ν := inferInstance
  ext A hA
  rw [hA.measure_eq_iSup_isCompact, hA.measure_eq_iSup_isCompact]
  exact iSup_congr fun k => iSup_congr fun _ => iSup_congr fun hk => hν k hk

end MathlibExt.AsymptoticLinking
