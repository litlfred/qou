import QOU.Transcendental.FluidDynamics.Sphere3.Metric
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# The volume of a ball in the 3-sphere

The volume of `S³` is Mathlib's surface measure of the unit sphere of `ℝ⁴`: a set has four times the
volume of the cone over it in the unit ball. `vol_ball`: a ball of radius `R ≤ π` has volume
`2π (R - sin R cos R)`.

**Proof.** Turn the centre to the first basis vector and write `ℝ⁴ = ℝ × ℝ³`. The cone is
`{(t, y) : t > cos R |(t, y)|, |(t, y)| < 1}`. Integrate over the spheres `|y| = r`, and use polar
coordinates `t = s cos θ`, `r = s sin θ`: the volume is `4π ∫₀¹ s³ ds ∫₀^R sin² θ dθ`.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

noncomputable instance : MeasurableSpace S3 := borel S3
instance : BorelSpace S3 := ⟨rfl⟩

/-- **The volume of the unit 3-sphere**, its surface measure in `ℝ⁴`. -/
noncomputable def vol : Measure S3 := (volume : Measure E4).toSphere.comap toSphere

/-- The cone of angle `R` about `p` in the unit ball. -/
def cone (p : E4) (R : ℝ) : Set E4 := {x | 0 < ‖x‖ ∧ ‖x‖ < 1 ∧ cos R * ‖x‖ < ⟪p, x⟫}

/-- The region of the half-plane under the cone. -/
noncomputable def region (R t r : ℝ) : ℝ :=
  if 0 < t ^ 2 + r ^ 2 ∧ t ^ 2 + r ^ 2 < 1 ∧ cos R * √(t ^ 2 + r ^ 2) < t then 1 else 0

lemma measurableSet_region (R : ℝ) : MeasurableSet {x : ℝ × ℝ | 0 < x.1 ^ 2 + x.2 ^ 2 ∧
    x.1 ^ 2 + x.2 ^ 2 < 1 ∧ cos R * √(x.1 ^ 2 + x.2 ^ 2) < x.1} := by
  have o1 : IsOpen {x : ℝ × ℝ | 0 < x.1 ^ 2 + x.2 ^ 2} := isOpen_lt (by fun_prop) (by fun_prop)
  have o2 : IsOpen {x : ℝ × ℝ | x.1 ^ 2 + x.2 ^ 2 < 1} := isOpen_lt (by fun_prop) (by fun_prop)
  have o3 : IsOpen {x : ℝ × ℝ | cos R * √(x.1 ^ 2 + x.2 ^ 2) < x.1} :=
    isOpen_lt (by fun_prop) (by fun_prop)
  exact (o1.inter (o2.inter o3)).measurableSet

/-- **The integral in polar coordinates.** -/
lemma integral_region {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    ∫ x : ℝ × ℝ, (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R x.1 r) x.2
      = (R - sin R * cos R) / 8 := by
  rw [← integral_comp_polarCoord_symm]
  have hπ := pi_pos
  have e : ∀ x ∈ polarCoord.target, x.1 • (Ioi (0 : ℝ)).indicator
        (fun r => r ^ 2 * region R (polarCoord.symm x).1 r) (polarCoord.symm x).2
      = (Ioo (0 : ℝ) 1).indicator (fun s => s ^ 3) x.1
        * (Ioo (0 : ℝ) R).indicator (fun θ => sin θ ^ 2) x.2 := by
    rintro ⟨s, θ⟩ ⟨hs, hθ⟩
    have hs : 0 < s := hs
    have hθ : -π < θ ∧ θ < π := hθ
    change s • (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R (s * cos θ) r) (s * sin θ) = _
    have h1 : (s * cos θ) ^ 2 + (s * sin θ) ^ 2 = s ^ 2 := by
      linear_combination s ^ 2 * cos_sq_add_sin_sq θ
    by_cases h0 : 0 < θ
    · have hsin : 0 < sin θ := sin_pos_of_pos_of_lt_pi h0 hθ.2
      have hr : s * sin θ ∈ Ioi (0 : ℝ) := mul_pos hs hsin
      rw [Set.indicator_of_mem hr, region, h1, sqrt_sq hs.le]
      have h2 : cos R * s < s * cos θ ↔ θ < R := by
        rw [mul_comm, mul_lt_mul_iff_right₀ hs]
        exact strictAntiOn_cos.lt_iff_gt ⟨hR.le, hRπ⟩ ⟨h0.le, hθ.2.le⟩
      have h3 : s ^ 2 < 1 ↔ s < 1 := by rw [sq_lt_one_iff₀ hs.le]
      by_cases h4 : s < 1
      · by_cases h5 : θ < R
        · rw [if_pos ⟨by positivity, h3.2 h4, h2.2 h5⟩, 
            Set.indicator_of_mem (show s ∈ Ioo (0 : ℝ) 1 from ⟨hs, h4⟩),
            Set.indicator_of_mem (show θ ∈ Ioo (0 : ℝ) R from ⟨h0, h5⟩), smul_eq_mul]; ring
        · rw [if_neg fun h => h5 (h2.1 h.2.2), Set.indicator_of_notMem (s := Ioo 0 R) fun h => h5 h.2]
          simp
      · rw [if_neg fun h => h4 (h3.1 h.2.1), Set.indicator_of_notMem (s := Ioo 0 1) fun h => h4 h.2]
        simp
    · have hsin : sin θ ≤ 0 := sin_nonpos_of_nonpos_of_neg_pi_le (not_lt.1 h0) hθ.1.le
      rw [Set.indicator_of_notMem (s := Ioi 0) fun h =>
          absurd (h : 0 < s * sin θ) (not_lt.2 (mul_nonpos_of_nonneg_of_nonpos hs.le hsin)),
        Set.indicator_of_notMem (s := Ioo 0 R) fun h => h0 h.1]
      simp
  rw [setIntegral_congr_fun polarCoord.open_target.measurableSet e]
  change ∫ x in Ioi (0 : ℝ) ×ˢ Ioo (-π) π, _ = _
  rw [Measure.volume_eq_prod, setIntegral_prod_mul, setIntegral_indicator measurableSet_Ioo,
    setIntegral_indicator measurableSet_Ioo]
  have i1 : Ioi (0 : ℝ) ∩ Ioo 0 1 = Ioo 0 1 := inter_eq_self_of_subset_right fun _ h => h.1
  have i2 : Ioo (-π) π ∩ Ioo 0 R = Ioo 0 R := inter_eq_self_of_subset_right fun _ h =>
    ⟨by linarith [h.1], h.2.trans_le hRπ⟩
  rw [i1, i2, ← integral_Ioc_eq_integral_Ioo, ← integral_Ioc_eq_integral_Ioo,
    ← intervalIntegral.integral_of_le zero_le_one, ← intervalIntegral.integral_of_le hR.le,
    integral_pow, integral_sin_sq]
  simp
  ring

/-- `ℝ × ℝ³ → ℝ⁴`. -/
noncomputable def split : ℝ × EuclideanSpace ℝ (Fin 3) → E4 :=
  fun x => WithLp.toLp 2 (Fin.cons x.1 (WithLp.ofLp x.2))

lemma measurePreserving_split : MeasurePreserving split := by
  have h1 : MeasurePreserving (fun x : ℝ × EuclideanSpace ℝ (Fin 3) => (x.1, WithLp.ofLp x.2)) :=
    (MeasurePreserving.id volume).prod (PiLp.volume_preserving_ofLp (Fin 3))
  have h2 := (volume_preserving_piFinSuccAbove (fun _ : Fin 4 => ℝ) 0).symm
  have h3 := (PiLp.volume_preserving_toLp (Fin 4)).comp (h2.comp h1)
  convert h3 using 1
  funext x
  simp [split, MeasurableEquiv.piFinSuccAbove, Fin.insertNthEquiv]

lemma norm_split (x : ℝ × EuclideanSpace ℝ (Fin 3)) : ‖split x‖ = √(x.1 ^ 2 + ‖x.2‖ ^ 2) := by
  rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_sq_eq, Fin.sum_univ_succ]
  simp [split]

/-- The first basis vector. -/
noncomputable def e0 : E4 := EuclideanSpace.single 0 1

lemma inner_e0 (x : ℝ × EuclideanSpace ℝ (Fin 3)) : ⟪e0, split x⟫ = x.1 := by
  simp [e0, split, EuclideanSpace.inner_single_left]

lemma measurableSet_cone (p : E4) (R : ℝ) : MeasurableSet (cone p R) := by
  have o1 : IsOpen {x : E4 | 0 < ‖x‖} := isOpen_lt (by fun_prop) (by fun_prop)
  have o2 : IsOpen {x : E4 | ‖x‖ < 1} := isOpen_lt (by fun_prop) (by fun_prop)
  have o3 : IsOpen {x : E4 | cos R * ‖x‖ < ⟪p, x⟫} := isOpen_lt (by fun_prop) (by fun_prop)
  exact (o1.inter (o2.inter o3)).measurableSet

lemma volume_cone_lt_top (p : E4) (R : ℝ) : volume (cone p R) < ⊤ :=
  (measure_mono fun _ hx => mem_ball_zero_iff.2 hx.2.1).trans_lt
    (measure_ball_lt_top (x := (0 : E4)) (r := 1))

lemma integrable_region (R : ℝ) : Integrable fun x : ℝ × ℝ =>
      (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R x.1 r) x.2 := by
  have hbox : Integrable ((Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1).indicator fun _ : ℝ × ℝ => (1 : ℝ)) :=
    (integrable_indicator_iff (measurableSet_Icc.prod measurableSet_Icc)).2 (integrableOn_const
      ((isCompact_Icc.prod isCompact_Icc).measure_lt_top).ne)
  have hreg : Measurable fun x : ℝ × ℝ => region R x.1 x.2 :=
    Measurable.ite (measurableSet_region R) measurable_const measurable_const
  have hmeas : Measurable fun x : ℝ × ℝ =>
      (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R x.1 r) x.2 := by
    have : (fun x : ℝ × ℝ => (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R x.1 r) x.2)
        = {x : ℝ × ℝ | 0 < x.2}.indicator fun x => x.2 ^ 2 * region R x.1 x.2 := by
      funext x; rfl
    rw [this]
    exact ((measurable_snd.pow_const 2).mul hreg).indicator
      (measurableSet_lt measurable_const measurable_snd)
  refine hbox.mono' hmeas.aestronglyMeasurable (Filter.Eventually.of_forall fun x => ?_)
  by_cases h0 : x.2 ∈ Ioi (0 : ℝ)
  · rw [Set.indicator_of_mem h0, region]
    split_ifs with h
    · have b1 : x.1 ^ 2 ≤ 1 := by nlinarith [sq_nonneg x.2, h.2.1]
      have b2 : x.2 ^ 2 ≤ 1 := by nlinarith [sq_nonneg x.1, h.2.1]
      have hx : x ∈ Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1 :=
        ⟨abs_le.1 (abs_le_one_iff_mul_self_le_one.2 (by nlinarith)),
          abs_le.1 (abs_le_one_iff_mul_self_le_one.2 (by nlinarith))⟩
      rw [Set.indicator_of_mem hx, mul_one, Real.norm_of_nonneg (sq_nonneg _)]; exact b2
    · rw [mul_zero, norm_zero]; exact Set.indicator_nonneg (fun _ _ => zero_le_one) _
  · rw [Set.indicator_of_notMem h0, norm_zero]
    exact Set.indicator_nonneg (fun _ _ => zero_le_one) _

lemma volume_cone_e0 {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    volume.real (cone e0 R) = π / 2 * (R - sin R * cos R) := by
  have hm := (measurableSet_cone e0 R)
  have hpre : ∀ x, (split ⁻¹' cone e0 R).indicator (fun _ => (1 : ℝ)) x = region R x.1 ‖x.2‖ := by
    intro x
    have h1 : 0 ≤ x.1 ^ 2 + ‖x.2‖ ^ 2 := by positivity
    have : x ∈ split ⁻¹' cone e0 R ↔ (0 < x.1 ^ 2 + ‖x.2‖ ^ 2 ∧ x.1 ^ 2 + ‖x.2‖ ^ 2 < 1 ∧
        cos R * √(x.1 ^ 2 + ‖x.2‖ ^ 2) < x.1) := by
      change (0 < ‖split x‖ ∧ ‖split x‖ < 1 ∧ cos R * ‖split x‖ < ⟪e0, split x⟫) ↔ _
      rw [norm_split, inner_e0, sqrt_pos, sqrt_lt' one_pos, one_pow]
    by_cases hx : x ∈ split ⁻¹' cone e0 R
    · rw [Set.indicator_of_mem hx, region, if_pos (this.1 hx)]
    · rw [Set.indicator_of_notMem hx, region, if_neg fun h => hx (this.2 h)]
  have hvol : volume (split ⁻¹' cone e0 R) = volume (cone e0 R) :=
    measurePreserving_split.measure_preimage hm.nullMeasurableSet
  have hpm : MeasurableSet (split ⁻¹' cone e0 R) := measurePreserving_split.measurable hm
  have hint : Integrable (fun x : ℝ × EuclideanSpace ℝ (Fin 3) => region R x.1 ‖x.2‖) := by
    have h1 : IntegrableOn (fun _ : ℝ × EuclideanSpace ℝ (Fin 3) => (1 : ℝ)) (split ⁻¹' cone e0 R) :=
      integrableOn_const (by rw [hvol]; exact (volume_cone_lt_top _ _).ne)
    exact ((integrable_indicator_iff hpm).2 h1).congr (Filter.Eventually.of_forall hpre)
  have hG := integrable_region R
  have hball : volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) 1) = π * 4 / 3 := by
    rw [Measure.real, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
      ENNReal.toReal_ofReal zero_le_one, ENNReal.toReal_ofReal (by positivity)]; ring
  calc volume.real (cone e0 R) = ∫ x : ℝ × EuclideanSpace ℝ (Fin 3), region R x.1 ‖x.2‖ := by
        rw [← integral_congr_ae (Filter.Eventually.of_forall hpre), integral_indicator hpm,
          setIntegral_const, smul_eq_mul, mul_one, Measure.real, Measure.real, hvol]
    _ = ∫ t : ℝ, ∫ y : EuclideanSpace ℝ (Fin 3), region R t ‖y‖ := integral_prod _ hint
    _ = ∫ t : ℝ, 4 * π * ∫ r, (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R t r) r := by
        refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
        dsimp only
        rw [integral_fun_norm_addHaar volume (fun r => region R t r), hball,
          integral_indicator measurableSet_Ioi, finrank_euclideanSpace_fin]
        simp only [smul_eq_mul, nsmul_eq_mul]
        push_cast; ring
    _ = 4 * π * ((R - sin R * cos R) / 8) := by
        rw [integral_const_mul, ← integral_region hR hRπ, Measure.volume_eq_prod, integral_prod _ hG]
    _ = _ := by ring

/-- **The volume of the cone** of angle `R` about any unit vector. -/
theorem volume_cone {p : E4} (hp : ‖p‖ = 1) {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    volume (cone p R) = ENNReal.ofReal (π / 2 * (R - sin R * cos R)) := by
  let A : E4 ≃ₗᵢ[ℝ] E4 := Submodule.reflection (ℝ ∙ (p - e0))ᗮ
  have hA : A p = e0 := Submodule.reflection_sub (by rw [hp]; simp [e0])
  have h1 : A ⁻¹' cone e0 R = cone p R := by
    ext x
    change (0 < ‖A x‖ ∧ ‖A x‖ < 1 ∧ cos R * ‖A x‖ < ⟪e0, A x⟫) ↔ _
    rw [A.norm_map, ← hA, A.inner_map_map]; rfl
  rw [← h1, A.measurePreserving.measure_preimage (measurableSet_cone _ _).nullMeasurableSet,
    ← volume_cone_e0 hR hRπ, Measure.real, ENNReal.ofReal_toReal (volume_cone_lt_top _ _).ne]

/-- **The volume of a ball in `S³`.** -/
theorem vol_ball (p : S3) {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    vol (Metric.ball p R) = ENNReal.ofReal (2 * π * (R - sin R * cos R)) := by
  have hemb : MeasurableEmbedding toSphere := isClosedEmbedding_toSphere.measurableEmbedding
  have hcone : Ioo (0 : ℝ) 1 • ((↑) '' (toSphere '' Metric.ball p R) : Set E4) = cone p.v R := by
    ext x
    constructor
    · rintro ⟨s, hs, _, ⟨_, ⟨q, hq, rfl⟩, rfl⟩, rfl⟩
      have h1 := (mem_ball_iff p q hR hRπ).1 hq
      have h2 : ‖s • q.v‖ = s := by rw [norm_smul, q.norm_v, mul_one, Real.norm_of_nonneg hs.1.le]
      change 0 < ‖s • q.v‖ ∧ ‖s • q.v‖ < 1 ∧ cos R * ‖s • q.v‖ < ⟪p.v, s • q.v⟫
      rw [h2, inner_smul_right, mul_comm]
      exact ⟨hs.1, hs.2, mul_lt_mul_of_pos_left h1 hs.1⟩
    · rintro ⟨h1, h2, h3⟩
      have hn : ‖‖x‖⁻¹ • x‖ = 1 := by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ h1.ne']
      refine ⟨‖x‖, ⟨h1, h2⟩, ‖x‖⁻¹ • x, ⟨_, ⟨⟨‖x‖⁻¹ • x, hn⟩, ?_, rfl⟩, rfl⟩, ?_⟩
      · rw [mem_ball_iff _ _ hR hRπ, inner_smul_right, inv_mul_eq_div, lt_div_iff₀ h1]; exact h3
      · change ‖x‖ • ‖x‖⁻¹ • x = x
        rw [smul_smul, mul_inv_cancel₀ h1.ne', one_smul]
  rw [vol, hemb.comap_apply, Measure.toSphere_apply' _
    (hemb.measurableSet_image.2 Metric.isOpen_ball.measurableSet), hcone, volume_cone p.norm_v hR hRπ,
    finrank_euclideanSpace_fin, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
  congr 1
  push_cast; ring

end QOU.FluidDynamics.S3
