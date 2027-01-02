import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking
import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.AsymptoticLinking
import Mathlib.Analysis.SpecialFunctions.JapaneseBracket

/-!
# Bounds for velocities that decay like `(1 + |x|²)⁻²`

If the flow `v μ` is dominated by `w(x) dx` with `w(x) = (1 + |x|²)⁻²` in the chart `ℝ³`
(`Dominated`), the two conditions of `Track.asymptotic_linking` hold: the pair density is integrable
(`Dominated.integrable_pair`), and Gauss's integral of an orbit against a segment is bounded on
average, uniformly in the segment (`Dominated.lintegral_seg_le`). This is the decay of a smooth
field on the `3`-sphere in stereographic coordinates.

Archimedean step: T2 kernel integrals against a decaying weight
-/

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

/-- The weight `(1 + |x|²)⁻¹`. -/
noncomputable def h1 (x : E3) : ℝ := (1 + nrm x ^ 2)⁻¹

lemma h1_pos (x : E3) : 0 < h1 x := by unfold h1; positivity

lemma h1_le_one (x : E3) : h1 x ≤ 1 := inv_le_one_of_one_le₀ (by nlinarith [sq_nonneg (nrm x)])

lemma continuous_h1 : Continuous h1 :=
  (continuous_const.add (continuous_nrm.fun_pow 2)).inv₀ fun x => by
    simp only [Pi.add_apply, Pi.pow_apply]; positivity

/-- `∫ (1 + |x|²)⁻² dx < ∞`. -/
lemma lintegral_weight_lt : ∫⁻ x, ENNReal.ofReal (h1 x ^ 2) < ⊤ := by
  have h0 := integrable_rpow_neg_one_add_norm_sq (E := EuclideanSpace ℝ (Fin 3))
    (μ := volume) (r := 4) (by simp; norm_num)
  have hmp := PiLp.volume_preserving_ofLp (Fin 3)
  rw [← hmp.lintegral_comp (continuous_h1.fun_pow 2).measurable.ennreal_ofReal]
  refine lt_of_eq_of_lt (lintegral_congr fun x => ?_) h0.2
  have h2 : (1 + ‖x‖ ^ 2) ^ (-(4 : ℝ) / 2) = h1 (WithLp.ofLp x) ^ 2 := by
    rw [show (-(4 : ℝ) / 2) = ((-2 : ℤ) : ℝ) by norm_num, Real.rpow_intCast, zpow_neg]
    change _ = ((1 + ‖x‖ ^ 2)⁻¹) ^ 2
    rw [inv_pow]; norm_cast
  change _ = ‖(1 + ‖x‖ ^ 2) ^ (-(4 : ℝ) / 2)‖ₑ
  rw [h2, Real.enorm_eq_ofReal (by positivity)]

lemma nrm_sub_comm (x y : E3) : nrm (x - y) = nrm (y - x) := by rw [← neg_sub, nrm_neg]

lemma nrm_add_le (x y : E3) : nrm (x + y) ≤ nrm x + nrm y := by
  unfold nrm; rw [WithLp.toLp_add]; exact norm_add_le _ _

/-- `1 + |c|² ≤ 2 (1 + |x|²) + 2 |x - c|²`. -/
lemma one_add_sq_le (x c : E3) : 1 + nrm c ^ 2 ≤ 2 * (1 + nrm x ^ 2) + 2 * nrm (x - c) ^ 2 := by
  have h : nrm c ≤ nrm x + nrm (x - c) := by
    have := nrm_add_le x (c - x)
    rwa [add_sub_cancel, nrm_sub_comm c x] at this
  have h2 := nrm_nonneg c
  have h3 : nrm c ^ 2 ≤ (nrm x + nrm (x - c)) ^ 2 := pow_le_pow_left₀ h2 h 2
  nlinarith [sq_nonneg (nrm x - nrm (x - c))]

lemma ker_mul_sq_le (z : E3) : ker z * nrm z ^ 2 ≤ 1 / 2 := by
  unfold AsymptoticLinking.ker
  have h4 : (4 * π)⁻¹ ≤ 1 / 2 := by
    rw [inv_le_comm₀ (by positivity) (by norm_num)]
    linarith [Real.two_le_pi]
  rcases (nrm_nonneg z).eq_or_lt with h | h
  · rw [← h]; norm_num
  · rw [mul_assoc, ← mul_pow, inv_mul_cancel₀ h.ne', one_pow, mul_one]; exact h4

/-- `∫ K₀(x - c) (1 + |x|²)⁻¹ dx` is bounded in `c`, for `K₀(z) = (4π |z|²)⁻¹`. -/
lemma exists_ker_h1_le : ∃ K : ℝ≥0∞, K < ⊤ ∧
    ∀ c, ∫⁻ x, ENNReal.ofReal (ker (x - c)) * ENNReal.ofReal (h1 x) ≤ K := by
  set W := ∫⁻ x, ENNReal.ofReal (h1 x ^ 2) with hW
  let B : Set E3 := {z | nrm z < 1}
  have hBm : MeasurableSet B := measurableSet_lt continuous_nrm.measurable measurable_const
  have hBv : volume B < ⊤ := by
    refine (measure_mono fun z (hz : nrm z < 1) => ?_).trans_lt
      (measure_closedBall_lt_top (x := (0 : E3)) (r := 1))
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    exact (PiLp.norm_apply_le (WithLp.toLp 2 z) i).trans hz.le
  refine ⟨1 + volume B + (W + W), by
    simp only [ENNReal.add_lt_top]
    exact ⟨⟨ENNReal.one_lt_top, hBv⟩, lintegral_weight_lt, lintegral_weight_lt⟩, fun c => ?_⟩
  let D : Set E3 := (fun x => x - c) ⁻¹' B
  have hDm : MeasurableSet D := (measurable_id.sub_const c) hBm
  have hDv : volume D = volume B := by
    simpa only [D, sub_eq_add_neg] using measure_preimage_add_right volume (-c) B
  have hm : ∀ d : E3, Measurable fun x => ENNReal.ofReal (h1 (x - d) ^ 2) := fun d =>
    ((continuous_h1.comp (by fun_prop : Continuous fun x : E3 => x - d)).pow 2).measurable.ennreal_ofReal
  have hle : ∀ x, ENNReal.ofReal (ker (x - c)) * ENNReal.ofReal (h1 x) ≤
      D.indicator (fun x => ENNReal.ofReal (ker (x - c))) x +
        (ENNReal.ofReal (h1 (x - c) ^ 2) + ENNReal.ofReal (h1 x ^ 2)) := by
    intro x
    by_cases hx : x ∈ D
    · rw [indicator_of_mem hx]
      refine le_trans ?_ le_self_add
      refine (mul_le_mul' le_rfl (ENNReal.ofReal_le_one.2 (h1_le_one x))).trans ?_
      rw [mul_one]
    · rw [indicator_of_notMem hx, zero_add, ← ENNReal.ofReal_mul (ker_nonneg _),
        ← ENNReal.ofReal_add (by positivity) (by positivity)]
      refine ENNReal.ofReal_le_ofReal ?_
      have h2 : 1 ≤ nrm (x - c) := not_lt.1 hx
      have h3 : ker (x - c) ≤ h1 (x - c) := by
        have h4 := ker_mul_sq_le (x - c)
        have h5 := ker_nonneg (x - c)
        unfold h1
        rw [← one_div, le_div_iff₀ (by positivity)]
        have h6 : 0 ≤ AsymptoticLinking.ker (x - c) * (nrm (x - c) ^ 2 - 1) :=
          mul_nonneg h5 (by nlinarith)
        nlinarith
      have h4 := h1_pos x
      have h5 := h1_pos (x - c)
      nlinarith [sq_nonneg (h1 (x - c) - h1 x)]
  refine (lintegral_mono hle).trans ?_
  rw [lintegral_add_right _ ((hm c).fun_add (by simpa using hm 0)), lintegral_indicator hDm,
    lintegral_add_left (hm c), lintegral_sub_right_eq_self (fun x => ENNReal.ofReal (h1 x ^ 2)) c]
  gcongr
  rw [← hDv]
  exact lintegral_ker_le D c

/-- `∫ K₀(x - c) (1 + |x|²)⁻² dx ≤ K (1 + |c|²)⁻¹`. -/
lemma exists_ker_weight_le : ∃ K : ℝ≥0∞, K < ⊤ ∧
    ∀ c, ∫⁻ x, ENNReal.ofReal (ker (x - c)) * ENNReal.ofReal (h1 x ^ 2) ≤
      K * ENNReal.ofReal (h1 c) := by
  obtain ⟨K, hK, h0⟩ := exists_ker_h1_le
  set W := ∫⁻ x, ENNReal.ofReal (h1 x ^ 2) with hW
  refine ⟨2 * K + W, ENNReal.add_lt_top.2 ⟨ENNReal.mul_lt_top (by simp) hK, lintegral_weight_lt⟩,
    fun c => ?_⟩
  have hle : ∀ x, ENNReal.ofReal (ker (x - c)) * ENNReal.ofReal (h1 x ^ 2) ≤
      (2 * (ENNReal.ofReal (ker (x - c)) * ENNReal.ofReal (h1 x)) + ENNReal.ofReal (h1 x ^ 2)) *
        ENNReal.ofReal (h1 c) := by
    intro x
    have a1 := ker_nonneg (x - c)
    have a2 := h1_pos x
    have a3 := h1_pos c
    rw [← ENNReal.ofReal_mul a1, ← ENNReal.ofReal_mul a1, ← ENNReal.ofReal_ofNat,
      ← ENNReal.ofReal_mul (by norm_num), ← ENNReal.ofReal_add (by positivity) (by positivity),
      ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    have a4 := one_add_sq_le x c
    have a5 := ker_mul_sq_le (x - c)
    have a6 : h1 c * (1 + nrm c ^ 2) = 1 := inv_mul_cancel₀ (by positivity)
    have a7 : h1 x * (1 + nrm x ^ 2) = 1 := inv_mul_cancel₀ (by positivity)
    have a8 : ker (x - c) * h1 x ^ 2 * (1 + nrm c ^ 2) ≤ 2 * (ker (x - c) * h1 x) + h1 x ^ 2 := by
      have b1 : 0 ≤ ker (x - c) * h1 x ^ 2 := by positivity
      have b2 := mul_le_mul_of_nonneg_left a4 b1
      have b3 : ker (x - c) * h1 x ^ 2 * (2 * (1 + nrm x ^ 2) + 2 * nrm (x - c) ^ 2) =
          2 * (ker (x - c) * h1 x) * (h1 x * (1 + nrm x ^ 2)) +
            2 * (ker (x - c) * nrm (x - c) ^ 2) * h1 x ^ 2 := by ring
      rw [b3, a7] at b2
      have b4 : 2 * (ker (x - c) * nrm (x - c) ^ 2) * h1 x ^ 2 ≤ 1 * h1 x ^ 2 :=
        mul_le_mul_of_nonneg_right (by linarith) (by positivity)
      linarith
    calc ker (x - c) * h1 x ^ 2 = ker (x - c) * h1 x ^ 2 * (h1 c * (1 + nrm c ^ 2)) := by
          rw [a6, mul_one]
      _ = ker (x - c) * h1 x ^ 2 * (1 + nrm c ^ 2) * h1 c := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right a8 a3.le
  refine (lintegral_mono hle).trans ?_
  rw [lintegral_mul_const' _ _ ENNReal.ofReal_ne_top,
    lintegral_add_right _ ((continuous_h1.fun_pow 2).measurable.ennreal_ofReal),
    lintegral_const_mul' _ _ (by simp)]
  gcongr
  exact h0 c

/-- The weight `(1 + |x|²)⁻¹` along a line has integral at most `π`. -/
lemma lintegral_line_h1_le (a u : E3) :
    ∫⁻ t : ℝ, ENNReal.ofReal (nrm u * h1 (a + t • u)) ≤ ENNReal.ofReal π := by
  rcases eq_or_ne u 0 with rfl | hu
  · have : nrm (0 : E3) = 0 := by simp [nrm]
    simp [this]
  have hb : 0 < u ⬝ᵥ u := by
    rw [← nrm_sq]
    refine pow_pos ((nrm_nonneg u).lt_of_ne' fun h => hu ?_) 2
    have := norm_eq_zero.1 (show ‖WithLp.toLp 2 u‖ = 0 from h)
    exact (WithLp.toLp_injective 2) (this.trans rfl)
  set b := u ⬝ᵥ u with hbd
  set c := 1 + (a ⬝ᵥ a - (a ⬝ᵥ u) ^ 2 / b) with hc
  have hcs : (a ⬝ᵥ u) ^ 2 ≤ a ⬝ᵥ a * b := by
    have := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ a u
    simpa only [dotProduct, hbd, pow_two] using this
  have hc1 : 1 ≤ c := by
    rw [hc, le_add_iff_nonneg_right, sub_nonneg, div_le_iff₀ hb]; exact hcs
  have e : ∀ t : ℝ, nrm u * h1 (a + t • u) = nrm u * (b * (t - -(a ⬝ᵥ u / b)) ^ 2 + c)⁻¹ := by
    intro t
    rw [h1, nrm_sq]
    congr 2
    simp only [add_dotProduct, dotProduct_add, smul_dotProduct, dotProduct_smul, smul_eq_mul]
    rw [← hbd, dotProduct_comm u a, hc]
    field_simp
    ring
  simp only [e, ENNReal.ofReal_mul (nrm_nonneg u)]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_inv_quad hb (by linarith),
    ← ENNReal.ofReal_mul (nrm_nonneg u), nrm_eq_sqrt, ← hbd]
  refine ENNReal.ofReal_le_ofReal ?_
  have h2 : 0 < √b := Real.sqrt_pos.2 hb
  have h3 : 1 ≤ √c := Real.one_le_sqrt.2 hc1
  rw [mul_div_assoc', mul_comm (√b) π, mul_comm (√b) (√c), mul_div_mul_right _ _ h2.ne']
  exact div_le_self Real.pi_pos.le h3

lemma norm_le_nrm (u : E3) : ‖u‖ ≤ nrm u := by
  rw [pi_norm_le_iff_of_nonneg (nrm_nonneg u)]
  exact fun i => PiLp.norm_apply_le (WithLp.toLp 2 u) i

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ] {G : MFlow μ}

/-- The momentum `v μ` is dominated by the weight `(1 + |x|²)⁻²` in the chart. -/
def Dominated (Q : Track G) (C : ℝ≥0∞) : Prop :=
  ∀ f : E3 → ℝ≥0∞, Measurable f →
    ∫⁻ ω, f (Q.X ω) * ‖Q.v ω‖ₑ ∂μ ≤ C * ∫⁻ x, f x * ENNReal.ofReal (h1 x ^ 2)

lemma enorm_gauss_le (x y u v : E3) :
    ‖gauss x y u v‖ₑ ≤ 6 * (ENNReal.ofReal (ker (x - y)) * (‖u‖ₑ * ‖v‖ₑ)) := by
  have h := ENNReal.ofReal_le_ofReal (abs_gauss_le x y u v)
  rw [← Real.enorm_eq_ofReal_abs] at h
  refine h.trans (le_of_eq ?_)
  rw [mul_assoc, ENNReal.ofReal_mul (by norm_num), ENNReal.ofReal_mul (ker_nonneg _),
    ENNReal.ofReal_mul (norm_nonneg _), ofReal_norm, ofReal_norm, ENNReal.ofReal_ofNat]

namespace Dominated

variable {Q : Track G} {C : ℝ≥0∞} (hQ : Dominated Q C) (hC : C < ⊤)
include hQ hC

theorem integrable_pair : Integrable Q.pair (μ.prod μ) := by
  obtain ⟨K, hK, h0⟩ := exists_ker_weight_le
  have hmk : ∀ c, Measurable fun x : E3 => ENNReal.ofReal (ker (x - c)) := fun c =>
    (measurable_ker.comp (measurable_id.sub_const c)).ennreal_ofReal
  refine ⟨Q.measurable_pair.aestronglyMeasurable, ?_⟩
  unfold HasFiniteIntegral
  rw [lintegral_prod_symm' _ Q.measurable_pair.enorm]
  have h2 : ∀ y, ∫⁻ x, ‖Q.pair (x, y)‖ₑ ∂μ ≤ 6 * (C * K) * ‖Q.v y‖ₑ := by
    intro y
    calc ∫⁻ x, ‖Q.pair (x, y)‖ₑ ∂μ
        ≤ ∫⁻ x, 6 * ‖Q.v y‖ₑ * (ENNReal.ofReal (ker (Q.X x - Q.X y)) * ‖Q.v x‖ₑ) ∂μ :=
          lintegral_mono fun x => (enorm_gauss_le _ _ _ _).trans (le_of_eq (by ring))
      _ = 6 * ‖Q.v y‖ₑ * ∫⁻ x, ENNReal.ofReal (ker (Q.X x - Q.X y)) * ‖Q.v x‖ₑ ∂μ :=
          lintegral_const_mul' _ _ (ENNReal.mul_ne_top (by simp) enorm_ne_top)
      _ ≤ 6 * ‖Q.v y‖ₑ * (C * (K * 1)) := by
          gcongr
          refine (hQ _ (hmk (Q.X y))).trans ?_
          gcongr
          refine (h0 (Q.X y)).trans ?_
          gcongr
          exact ENNReal.ofReal_le_one.2 (h1_le_one _)
      _ = _ := by ring
  refine (lintegral_mono h2).trans_lt ?_
  have h3 := hQ (fun _ => 1) measurable_const
  simp only [one_mul] at h3
  rw [lintegral_const_mul' _ _ (ENNReal.mul_lt_top (by simp) (ENNReal.mul_lt_top hC hK)).ne]
  exact ENNReal.mul_lt_top (ENNReal.mul_lt_top (by simp) (ENNReal.mul_lt_top hC hK))
    (h3.trans_lt (ENNReal.mul_lt_top hC lintegral_weight_lt))

/-- Gauss's integral of the flow against a short path, for paths whose length, measured with the
weight `(1 + |x|²)⁻¹`, is at most `L`. -/
theorem lintegral_seg_le : ∃ M : ℝ≥0∞, M < ⊤ ∧ ∀ (P : ShortPaths) (L : ℝ≥0∞) (a b : E3),
    ∫⁻ t in Ioc (0 : ℝ) 1, ENNReal.ofReal (nrm (P.w a b t) * h1 (P.c a b t)) ≤ L →
      ∫⁻ ω, Q.seg P a b ω ∂μ ≤ M * L := by
  obtain ⟨K, hK, h0⟩ := exists_ker_weight_le
  refine ⟨6 * (C * K), ENNReal.mul_lt_top (by simp) (ENNReal.mul_lt_top hC hK),
    fun P L a b hL => ?_⟩
  have hmk : ∀ c, Measurable fun x : E3 => ENNReal.ofReal (ker (x - c)) := fun c =>
    (measurable_ker.comp (measurable_id.sub_const c)).ennreal_ofReal
  unfold Track.seg
  rw [lintegral_lintegral_swap
    (f := fun ω t => ‖gauss (Q.X ω) (P.c a b t) (Q.v ω) (P.w a b t)‖ₑ)
    (Q.measurable_seg_aux P a b).aemeasurable]
  have h2 : ∀ t : ℝ, ∫⁻ ω, ‖gauss (Q.X ω) (P.c a b t) (Q.v ω) (P.w a b t)‖ₑ ∂μ ≤
      6 * (C * K) * ENNReal.ofReal (nrm (P.w a b t) * h1 (P.c a b t)) := by
    intro t
    generalize P.c a b t = c
    generalize P.w a b t = u
    calc ∫⁻ ω, ‖gauss (Q.X ω) c (Q.v ω) u‖ₑ ∂μ
        ≤ ∫⁻ ω, 6 * ‖u‖ₑ * (ENNReal.ofReal (ker (Q.X ω - c)) * ‖Q.v ω‖ₑ) ∂μ :=
          lintegral_mono fun x => (enorm_gauss_le _ _ _ _).trans (le_of_eq (by ring))
      _ = 6 * ‖u‖ₑ * ∫⁻ ω, ENNReal.ofReal (ker (Q.X ω - c)) * ‖Q.v ω‖ₑ ∂μ :=
          lintegral_const_mul' _ _ (ENNReal.mul_ne_top (by simp) enorm_ne_top)
      _ ≤ 6 * ENNReal.ofReal (nrm u) * (C * (K * ENNReal.ofReal (h1 c))) := by
          gcongr
          · rw [← ofReal_norm]; exact ENNReal.ofReal_le_ofReal (norm_le_nrm u)
          · refine (hQ _ (hmk _)).trans ?_
            gcongr
            exact h0 _
      _ = _ := by rw [ENNReal.ofReal_mul (nrm_nonneg u)]; ring
  refine (lintegral_mono h2).trans ?_
  rw [lintegral_const_mul' _ _ (ENNReal.mul_lt_top (by simp) (ENNReal.mul_lt_top hC hK)).ne]
  gcongr

end Dominated

/-- The weighted length of a chord is at most `π`. -/
lemma chords_length_le (a b : E3) :
    ∫⁻ t in Ioc (0 : ℝ) 1, ENNReal.ofReal (nrm (chords.w a b t) * h1 (chords.c a b t)) ≤
      ENNReal.ofReal π :=
  (setLIntegral_le_lintegral _ _).trans (lintegral_line_h1_le a (b - a))

end MathlibExt.ArnoldSphere
