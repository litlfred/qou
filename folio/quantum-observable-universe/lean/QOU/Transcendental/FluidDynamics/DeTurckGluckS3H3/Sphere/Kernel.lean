import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance

For `c = cos α` let `J c = ∫₀¹ dρ / (ρ² + (1-ρ)² - 2ρ(1-ρ)c)` and `p`, `p'` its first two derivatives. They are defined and smooth for all
`c < 1`, also at `c = -1`, the point opposite to the pole. For `0 < α < π`, `J (cos α) = (π - α)/sin α`. The functions satisfy
`p (1 - c²) = c J + 1` and `p' (1 - c²) = 3 c p + J` on `[-1, 1)`.

Archimedean step: T2 the kernels as integrals with a parameter

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter

namespace QOU.FluidDynamics.S3

/-- `|ρ A - (1-ρ) B|²` for unit vectors with inner product `c`. -/
def den (c ρ : ℝ) : ℝ := ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c

/-- `∫₀¹ (ρ(1-ρ))ᵏ / denᵏ⁺¹ dρ`. -/
noncomputable def kInt (k : ℕ) (c : ℝ) : ℝ := ∫ ρ in (0 : ℝ)..1, (ρ * (1 - ρ)) ^ k / den c ρ ^ (k + 1)

/-- `J`. -/
noncomputable def kJ (c : ℝ) : ℝ := kInt 0 c

/-- The derivative `p` of `J`. -/
noncomputable def kP (c : ℝ) : ℝ := 2 * kInt 1 c

/-- The derivative of `p`. -/
noncomputable def kP' (c : ℝ) : ℝ := 8 * kInt 2 c

lemma den_lower {c m ρ : ℝ} (hm : c ≤ m) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) : (1 - max m 0) / 2 ≤ den c ρ := by
  have h2 : 0 ≤ ρ * (1 - ρ) := mul_nonneg h0 (sub_nonneg.2 h1)
  have h3 : ρ * (1 - ρ) ≤ 1 / 4 := by nlinarith [sq_nonneg (ρ - 1 / 2)]
  have h4 : ρ * (1 - ρ) * c ≤ 1 / 4 * max m 0 :=
    (mul_le_mul_of_nonneg_left (hm.trans (le_max_left _ _)) h2).trans (mul_le_mul_of_nonneg_right h3 (le_max_right _ _))
  unfold den
  nlinarith

lemma den_pos {c ρ : ℝ} (hc : c < 1) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) : 0 < den c ρ :=
  lt_of_lt_of_le (by have := max_lt hc one_pos; linarith) (den_lower le_rfl h0 h1)

lemma hasDerivAt_kInt (k : ℕ) {c : ℝ} (hc : c < 1) : HasDerivAt (kInt k) (2 * (k + 1) * kInt (k + 1) c) c := by
  set m := (c + 1) / 2 with hm
  have hm1 : m < 1 := by linarith
  have hcm : c < m := by linarith
  set δ := (1 - max m 0) / 2 with hδ
  have hδ0 : 0 < δ := by have := max_lt hm1 one_pos; simp only [hδ]; linarith
  have hin : ∀ ρ ∈ uIoc (0 : ℝ) 1, 0 ≤ ρ ∧ ρ ≤ 1 := fun ρ hρ => by
    rw [uIoc_of_le zero_le_one] at hρ; exact ⟨hρ.1.le, hρ.2⟩
  have hcont : ∀ (j l : ℕ) (x : ℝ), x < 1 → ContinuousOn (fun ρ => (ρ * (1 - ρ)) ^ j / den x ρ ^ l) (uIcc 0 1) := fun j l x hx => by
    refine ContinuousOn.div (by fun_prop) (by unfold den; fun_prop) fun ρ hρ => ?_
    rw [uIcc_of_le zero_le_one] at hρ
    exact pow_ne_zero _ (den_pos hx hρ.1 hρ.2).ne'
  have key := intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume) (a := 0) (b := 1)
    (F := fun x ρ => (ρ * (1 - ρ)) ^ k / den x ρ ^ (k + 1))
    (F' := fun x ρ => 2 * (k + 1) * ((ρ * (1 - ρ)) ^ (k + 1) / den x ρ ^ (k + 1 + 1))) (x₀ := c)
    (bound := fun _ => 2 * (k + 1) * (1 / δ ^ (k + 1 + 1))) (sub_pos.2 hcm)
    (eventually_of_mem (Iio_mem_nhds hc) fun x hx =>
      ((hcont k (k + 1) x hx).mono uIoc_subset_uIcc).aestronglyMeasurable measurableSet_uIoc)
    ((hcont k (k + 1) c hc).intervalIntegrable)
    (((continuousOn_const.mul (hcont (k + 1) (k + 1 + 1) c hc)).mono uIoc_subset_uIcc).aestronglyMeasurable measurableSet_uIoc)
    (Eventually.of_forall fun ρ hρ x hx => ?_) intervalIntegrable_const
    (Eventually.of_forall fun ρ hρ x hx => ?_)
  · refine key.2.congr_deriv ?_
    rw [kInt, ← intervalIntegral.integral_const_mul]
  · obtain ⟨h0, h1⟩ := hin ρ hρ
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hx
    have hd := den_lower (c := x) (m := m) (by linarith) h0 h1
    have h2 : 0 ≤ ρ * (1 - ρ) := mul_nonneg h0 (sub_nonneg.2 h1)
    have h3 : ρ * (1 - ρ) ≤ 1 := by nlinarith
    have hdp : 0 < den x ρ := hδ0.trans_le hd
    rw [Real.norm_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left (div_le_div₀ zero_le_one (pow_le_one₀ h2 h3) (by positivity)
      (pow_le_pow_left₀ hδ0.le hd _)) (by positivity)
  · obtain ⟨h0, h1⟩ := hin ρ hρ
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hx
    have hdp := (den_pos (c := x) (by linarith) h0 h1).ne'
    have e : HasDerivAt (fun x => den x ρ) (-(2 * ρ * (1 - ρ))) x := by
      have := ((hasDerivAt_id x).const_mul (2 * ρ * (1 - ρ))).const_sub (ρ ^ 2 + (1 - ρ) ^ 2)
      simpa [den] using this
    refine ((hasDerivAt_const x ((ρ * (1 - ρ)) ^ k)).div (e.pow (k + 1)) (pow_ne_zero _ hdp)).congr_deriv ?_
    simp only [Pi.pow_apply, Nat.add_sub_cancel]
    push_cast
    field_simp
    ring

lemma hasDerivAt_kJ {c : ℝ} (hc : c < 1) : HasDerivAt kJ (kP c) c := by
  refine (hasDerivAt_kInt 0 hc).congr_deriv ?_
  simp [kP]

lemma hasDerivAt_kP {c : ℝ} (hc : c < 1) : HasDerivAt kP (kP' c) c := by
  refine ((hasDerivAt_kInt 1 hc).const_mul 2).congr_deriv ?_
  simp only [kP']; push_cast; ring

lemma continuousOn_kInt (k : ℕ) : ContinuousOn (kInt k) (Iio 1) := fun _ hc => (hasDerivAt_kInt k hc).continuousAt.continuousWithinAt

lemma kJ_cos {α : ℝ} (h0 : 0 < α) (h1 : α < π) : kJ (cos α) = (π - α) * (sin α)⁻¹ := by
  rw [← integral_quad h0 h1]; simp [kJ, kInt, den]

lemma kP_cos {α : ℝ} (h0 : 0 < α) (h1 : α < π) : kP (cos α) = (sin α + (π - α) * cos α) / sin α ^ 3 := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have := integral_quad_sq h0 h1
  rw [kP, show kInt 1 (cos α) = _ from (by simpa [kInt, den] using this)]
  field_simp

/-- The first relation on `(-1, 1)`. -/
lemma kP_rel_open {c : ℝ} (h0 : -1 < c) (h1 : c < 1) : kP c * (1 - c ^ 2) = c * kJ c + 1 := by
  have a0 : 0 < arccos c := arccos_pos.2 h1
  have a1 : arccos c < π := lt_of_le_of_ne (arccos_le_pi c) fun h => by rw [arccos_eq_pi] at h; linarith
  have e := cos_arccos h0.le h1.le
  have hs := (sin_pos_of_pos_of_lt_pi a0 a1).ne'
  have h2 := cos_sq_add_sin_sq (arccos c)
  rw [← e, kP_cos a0 a1, kJ_cos a0 a1, show 1 - cos (arccos c) ^ 2 = sin (arccos c) ^ 2 by linarith]
  field_simp
  ring

/-- **The first relation.** -/
lemma kP_rel {c : ℝ} (h0 : -1 ≤ c) (h1 : c < 1) : kP c * (1 - c ^ 2) = c * kJ c + 1 := by
  have hcl : closure (Ioo (-1 : ℝ) 1) = Icc (-1) 1 := closure_Ioo (by norm_num)
  have hc : ∀ x < 1, ContinuousAt (fun c => kP c * (1 - c ^ 2) - (c * kJ c + 1)) x := fun x hx =>
    ((hasDerivAt_kP hx).continuousAt.mul (by fun_prop)).sub ((continuousAt_id.mul (hasDerivAt_kJ hx).continuousAt).add continuousAt_const)
  rcases h0.eq_or_lt with rfl | h0
  · have hn : (𝓝[Ioo (-1 : ℝ) 1] (-1)).NeBot := mem_closure_iff_nhdsWithin_neBot.1 (by rw [hcl]; norm_num)
    have t1 := (hc (-1) h1).tendsto.mono_left (nhdsWithin_le_nhds (s := Ioo (-1 : ℝ) 1))
    have t2 : Tendsto (fun c => kP c * (1 - c ^ 2) - (c * kJ c + 1)) (𝓝[Ioo (-1 : ℝ) 1] (-1)) (𝓝 0) :=
      tendsto_const_nhds.congr' (eventually_of_mem self_mem_nhdsWithin fun x hx => (sub_eq_zero.2 (kP_rel_open hx.1 hx.2)).symm)
    exact sub_eq_zero.1 (tendsto_nhds_unique t1 t2)
  · exact kP_rel_open h0 h1

/-- **The second relation.** -/
lemma kP'_rel {c : ℝ} (h0 : -1 ≤ c) (h1 : c < 1) : kP' c * (1 - c ^ 2) = 3 * c * kP c + kJ c := by
  have hd : ∀ x < 1, HasDerivAt (fun c => kP c * (1 - c ^ 2) - (c * kJ c + 1))
      (kP' x * (1 - x ^ 2) + kP x * (-(2 * x)) - (kJ x + x * kP x)) x := fun x hx => by
    refine (((hasDerivAt_kP hx).mul (((hasDerivAt_id x).pow 2).const_sub 1)).sub
      (((hasDerivAt_id x).mul (hasDerivAt_kJ hx)).add_const 1)).congr_deriv ?_
    simp
  have h2 : HasDerivWithinAt (fun c => kP c * (1 - c ^ 2) - (c * kJ c + 1)) 0 (Ico (-1) 1) c :=
    (hasDerivWithinAt_const c _ (0 : ℝ)).congr (fun x hx => sub_eq_zero.2 (kP_rel hx.1 hx.2)) (sub_eq_zero.2 (kP_rel h0 h1))
  have := (uniqueDiffOn_Ico (-1 : ℝ) 1 c ⟨h0, h1⟩).eq_deriv _ (hd c h1).hasDerivWithinAt h2
  linarith

end QOU.FluidDynamics.S3
