import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# Helicity of a field that decays like `(1 + |x|²)⁻²`

Let `A` be a field of class `C²` on `ℝ³` with `|A| ≤ C (1 + |x|²)⁻¹` and
`|curl A| ≤ C (1 + |x|²)⁻²`. Then `∫ curl A · A` is the double integral of Gauss's density
(`helicity_decay`). The compactly supported case is `helicity_eq_gauss`. It is applied to
`χ(x/n) A(x)`, and `n → ∞` by dominated convergence.

Archimedean step: T2 dominated convergence for cut-off potentials
-/

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

local infixl:74 " ⨯₃ " => crossProduct

lemma fderiv_comp_apply {A : E3 → E3} {y : E3} (hA : DifferentiableAt ℝ A y) (v : E3) (k : Fin 3) :
    fderiv ℝ (fun x => A x k) y v = fderiv ℝ A y v k := by
  rw [(hasFDerivAt_pi'.1 hA.hasFDerivAt k).fderiv]; rfl

/-- `div curl B = 0` for `B` of class `C²`. -/
lemma div_curl {B : E3 → E3} (hB : ContDiff ℝ 2 B) (y : E3) : div (curl B) y = 0 := by
  have hBd : Differentiable ℝ B := hB.differentiable (by norm_num)
  have hD : ContDiff ℝ 1 (fderiv ℝ B) := hB.fderiv_right (by norm_num)
  have hDd : Differentiable ℝ (fderiv ℝ B) := hD.differentiable one_ne_zero
  have hc : curl B = fun z => ![fderiv ℝ B z (e 1) 2 - fderiv ℝ B z (e 2) 1,
      fderiv ℝ B z (e 2) 0 - fderiv ℝ B z (e 0) 2,
      fderiv ℝ B z (e 0) 1 - fderiv ℝ B z (e 1) 0] := funext fun z => curl_eq_classical (hBd z)
  have hda : ∀ i : Fin 3, Differentiable ℝ fun z => fderiv ℝ B z (e i) := fun i =>
    hDd.clm_apply (differentiable_const _)
  have hdk : ∀ i k : Fin 3, Differentiable ℝ fun z => fderiv ℝ B z (e i) k := fun i k =>
    differentiable_pi.1 (hda i) k
  have hv : ∀ (i k : Fin 3) (v : E3), fderiv ℝ (fun z => fderiv ℝ B z (e i) k) y v =
      fderiv ℝ (fderiv ℝ B) y v (e i) k := by
    intro i k v
    rw [fderiv_comp_apply (hda i y), fderiv_clm_apply (hDd y) (differentiableAt_const _)]
    simp
  have hcd : DifferentiableAt ℝ (curl B) y := by
    rw [hc]
    refine differentiableAt_pi.2 fun k => ?_
    fin_cases k
    · exact ((hdk 1 2).sub (hdk 2 1)) y
    · exact ((hdk 2 0).sub (hdk 0 2)) y
    · exact ((hdk 0 1).sub (hdk 1 0)) y
  have hs : ∀ u v : E3, fderiv ℝ (fderiv ℝ B) y u v = fderiv ℝ (fderiv ℝ B) y v u :=
    (hB.contDiffAt.isSymmSndFDerivAt (by simp)).eq
  have h : ∀ k v, fderiv ℝ (curl B) y v k = fderiv ℝ (fun z => curl B z k) y v := fun k v =>
    (fderiv_comp_apply hcd v k).symm
  have k0 : (fun z => curl B z 0) = fun z => fderiv ℝ B z (e 1) 2 - fderiv ℝ B z (e 2) 1 := by
    rw [hc]; rfl
  have k1 : (fun z => curl B z 1) = fun z => fderiv ℝ B z (e 2) 0 - fderiv ℝ B z (e 0) 2 := by
    rw [hc]; rfl
  have k2 : (fun z => curl B z 2) = fun z => fderiv ℝ B z (e 0) 1 - fderiv ℝ B z (e 1) 0 := by
    rw [hc]; rfl
  rw [div, Fin.sum_univ_three, h, h, h, k0, k1, k2, fderiv_fun_sub (hdk 1 2 y) (hdk 2 1 y),
    fderiv_fun_sub (hdk 2 0 y) (hdk 0 2 y), fderiv_fun_sub (hdk 0 1 y) (hdk 1 0 y)]
  simp only [ContinuousLinearMap.sub_apply, hv]
  rw [hs (e 0) (e 1), hs (e 0) (e 2), hs (e 1) (e 2)]
  ring

/-- `curl` of a `C²` field is of class `C¹`. -/
lemma contDiff_curl {B : E3 → E3} (hB : ContDiff ℝ 2 B) : ContDiff ℝ 1 (curl B) := by
  have hBd : Differentiable ℝ B := hB.differentiable (by norm_num)
  have hD : ContDiff ℝ 1 (fderiv ℝ B) := hB.fderiv_right (by norm_num)
  have hk : ∀ i k : Fin 3, ContDiff ℝ 1 fun z => fderiv ℝ B z (e i) k := fun i k =>
    contDiff_pi.1 (hD.clm_apply contDiff_const) k
  rw [show curl B = _ from funext fun z => curl_eq_classical (hBd z)]
  refine contDiff_pi.2 fun k => ?_
  fin_cases k
  · exact (hk 1 2).sub (hk 2 1)
  · exact (hk 2 0).sub (hk 0 2)
  · exact (hk 0 1).sub (hk 1 0)

/-- The product rule `curl (f A) = f curl A + ∇f × A`. -/
lemma curl_smul {f : E3 → ℝ} {A : E3 → E3} {y : E3} (hf : DifferentiableAt ℝ f y)
    (hA : DifferentiableAt ℝ A y) :
    curl (fun z => f z • A z) y = f y • curl A y + (grad f y) ⨯₃ (A y) := by
  have h : ∀ v k, fderiv ℝ (fun z => f z • A z) y v k =
      f y * fderiv ℝ A y v k + fderiv ℝ f y v * A y k := by
    intro v k
    rw [fderiv_fun_smul hf hA]
    simp
  have hfA : DifferentiableAt ℝ (fun z => f z • A z) y := hf.smul hA
  rw [curl_eq_classical hfA, curl_eq_classical hA, cross_apply]
  simp only [h, grad]
  ext k
  fin_cases k <;> simp <;> ring

lemma norm_cross_le (u v : E3) : ‖u ⨯₃ v‖ ≤ 2 * (‖u‖ * ‖v‖) := by
  rw [pi_norm_le_iff_of_nonneg (by positivity)]
  have h : ∀ i j k l : Fin 3, ‖u i * v j - u k * v l‖ ≤ 2 * (‖u‖ * ‖v‖) := by
    intro i j k l
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul, norm_mul, two_mul]
    gcongr <;> exact norm_le_pi_norm _ _
  intro i
  rw [cross_apply]
  fin_cases i
  · exact h 1 2 2 1
  · exact h 2 0 0 2
  · exact h 0 1 1 0

lemma nrm_sq_le (x : E3) : nrm x ^ 2 ≤ 3 * ‖x‖ ^ 2 := by
  rw [nrm_sq, dotProduct, Fin.sum_univ_three]
  have h : ∀ i, x i * x i ≤ ‖x‖ ^ 2 := fun i => by
    have h1 := norm_le_pi_norm x i
    rw [Real.norm_eq_abs] at h1
    have := pow_le_pow_left₀ (abs_nonneg _) h1 2
    rwa [sq_abs, pow_two] at this
  linarith [h 0, h 1, h 2]

lemma abs_dot_le (u v : E3) : |u ⬝ᵥ v| ≤ 3 * (‖u‖ * ‖v‖) := by
  rw [dotProduct]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  have : ∀ i ∈ Finset.univ, |u i * v i| ≤ ‖u‖ * ‖v‖ := fun i _ => by
    rw [abs_mul]
    exact mul_le_mul (norm_le_pi_norm u i) (norm_le_pi_norm v i) (abs_nonneg _) (norm_nonneg _)
  refine (Finset.sum_le_card_nsmul _ _ _ this).trans (by simp)

/-- The majorant of the cut-off densities. -/
noncomputable def majorant (p : E3 × E3) : ℝ :=
  AsymptoticLinking.ker (p.1 - p.2) * (h1 p.1 * h1 p.2 ^ 2 + h1 p.1 ^ 2 * h1 p.2)

lemma integrable_majorant : Integrable majorant := by
  obtain ⟨K, hK, h0⟩ := exists_ker_h1_le
  have hmk : Measurable fun p : E3 × E3 => AsymptoticLinking.ker (p.1 - p.2) :=
    measurable_ker.comp (measurable_fst.sub measurable_snd)
  have hh : Measurable h1 := continuous_h1.measurable
  have hm : Measurable fun p : E3 × E3 =>
      AsymptoticLinking.ker (p.1 - p.2) * (h1 p.1 * h1 p.2 ^ 2) :=
    hmk.mul ((hh.comp measurable_fst).mul ((hh.comp measurable_snd).pow_const 2))
  have h1' : Integrable fun p : E3 × E3 =>
      AsymptoticLinking.ker (p.1 - p.2) * (h1 p.1 * h1 p.2 ^ 2) := by
    refine ⟨hm.aestronglyMeasurable, ?_⟩
    unfold HasFiniteIntegral
    rw [Measure.volume_eq_prod, lintegral_prod_symm' _ hm.enorm]
    have h2 : ∀ y, ∫⁻ x, ‖AsymptoticLinking.ker (x - y) * (h1 x * h1 y ^ 2)‖ₑ ≤
        K * ENNReal.ofReal (h1 y ^ 2) := by
      intro y
      have e : ∀ x, ‖AsymptoticLinking.ker (x - y) * (h1 x * h1 y ^ 2)‖ₑ =
          ENNReal.ofReal (AsymptoticLinking.ker (x - y)) * ENNReal.ofReal (h1 x) *
            ENNReal.ofReal (h1 y ^ 2) := by
        intro x
        have a1 := ker_nonneg (x - y)
        have a2 := h1_pos x
        rw [Real.enorm_eq_ofReal (by positivity), ← mul_assoc, ENNReal.ofReal_mul (by positivity),
          ENNReal.ofReal_mul a1]
      simp only [e]
      rw [lintegral_mul_const' _ _ ENNReal.ofReal_ne_top]
      gcongr
      exact h0 y
    refine (lintegral_mono h2).trans_lt ?_
    rw [lintegral_const_mul' _ _ hK.ne]
    exact ENNReal.mul_lt_top hK lintegral_weight_lt
  have h2 := h1'.swap
  refine (h1'.add h2).congr (Eventually.of_forall fun p => ?_)
  have hs : AsymptoticLinking.ker (p.2 - p.1) = AsymptoticLinking.ker (p.1 - p.2) := by
    unfold AsymptoticLinking.ker; rw [nrm_sub_comm]
  simp only [Pi.add_apply, Function.comp_apply, Prod.fst_swap, Prod.snd_swap, hs, majorant]
  ring

lemma integrable_weight : Integrable fun x => h1 x ^ 2 := by
  refine ⟨(continuous_h1.pow 2).aestronglyMeasurable, ?_⟩
  unfold HasFiniteIntegral
  refine lt_of_eq_of_lt (lintegral_congr fun x => ?_) lintegral_weight_lt
  exact Real.enorm_eq_ofReal (by positivity)

lemma measurable_pairOf {J : E3 → E3} (hJ : Continuous J) :
    Measurable fun p : E3 × E3 => gauss p.1 p.2 (J p.1) (J p.2) := by
  have h : Measurable fun p : E3 × E3 => (p, (J p.1, J p.2)) :=
    measurable_id.prodMk ((hJ.measurable.comp measurable_fst).prodMk
      (hJ.measurable.comp measurable_snd))
  have h2 := measurable_gauss.comp h
  exact h2

lemma aesm_pairOf {J : E3 → E3} (hJ : Continuous J) :
    AEStronglyMeasurable (fun p : E3 × E3 => gauss p.1 p.2 (J p.1) (J p.2)) volume :=
  (measurable_pairOf hJ).aestronglyMeasurable

section Cut

/-- A smooth function equal to `1` on the unit ball and to `0` outside the ball of radius `2`. -/
noncomputable def bump : ContDiffBump (0 : E3) := ⟨1, 2, one_pos, by norm_num⟩

variable {A : E3 → E3} {C c : ℝ}

/-- `χ(r x) A(x)`. -/
noncomputable def cut (A : E3 → E3) (r : ℝ) (x : E3) : E3 := bump (r • x) • A x

lemma contDiff_cut (hA : ContDiff ℝ 2 A) (r : ℝ) : ContDiff ℝ 2 (cut A r) :=
  (bump.contDiff.comp (contDiff_const.smul contDiff_id)).smul hA

lemma compact_cut {r : ℝ} (hr : 0 < r) : HasCompactSupport (cut A r) := by
  have h : HasCompactSupport fun x : E3 => bump (r • x) :=
    bump.hasCompactSupport.comp_homeomorph (Homeomorph.smulOfNeZero r hr.ne')
  exact h.smul_right

lemma grad_bump (r : ℝ) (x : E3) :
    grad (fun x : E3 => bump (r • x)) x = r • grad (bump : E3 → ℝ) (r • x) := by
  funext i
  have hb : DifferentiableAt ℝ (bump : E3 → ℝ) (r • x) :=
    (bump.contDiff (n := 1)).differentiable one_ne_zero _
  have h1 : HasFDerivAt (fun x : E3 => r • x) (r • ContinuousLinearMap.id ℝ E3) x :=
    (hasFDerivAt_id x).const_smul r
  have h2 := (hb.hasFDerivAt.comp x h1).fderiv
  unfold grad
  rw [show (fun x : E3 => bump (r • x)) = (bump : E3 → ℝ) ∘ fun x => r • x from rfl, h2]
  simp

lemma curl_cut (hA : ContDiff ℝ 2 A) (r : ℝ) (x : E3) :
    curl (cut A r) x = bump (r • x) • curl A x + (r • grad (bump : E3 → ℝ) (r • x)) ⨯₃ (A x) := by
  have hb : DifferentiableAt ℝ (fun x : E3 => bump (r • x)) x :=
    ((bump.contDiff (n := 1)).comp (contDiff_const.smul contDiff_id)).differentiable one_ne_zero _
  rw [← grad_bump]
  exact curl_smul hb (hA.differentiable (by norm_num) x)

lemma exists_grad_bump_le : ∃ c, 0 ≤ c ∧ ∀ x, ‖grad (bump : E3 → ℝ) x‖ ≤ c := by
  have h1 : Continuous (grad (bump : E3 → ℝ)) := continuous_pi fun i =>
    ((bump.contDiff (n := 1)).continuous_fderiv one_ne_zero).clm_apply continuous_const
  have h2 : HasCompactSupport (grad (bump : E3 → ℝ)) :=
    (bump.hasCompactSupport.fderiv (𝕜 := ℝ)).comp_left
      (g := fun L : E3 →L[ℝ] ℝ => fun i => L (e i)) (by ext; simp)
  obtain ⟨c, hc⟩ := h2.exists_bound_of_continuous h1
  exact ⟨c, (norm_nonneg _).trans (hc 0), hc⟩

lemma curl_cut_eq_zero (hA : ContDiff ℝ 2 A) {r : ℝ} {x : E3} (hx : 2 < ‖r • x‖) :
    curl (cut A r) x = 0 := by
  have h : r • x ∉ tsupport (bump : E3 → ℝ) := by
    rw [bump.tsupport_eq, mem_closedBall_zero_iff]; exact not_le.2 hx
  have h0 : grad (bump : E3 → ℝ) (r • x) = 0 := by
    funext i
    rw [grad, fderiv_of_notMem_tsupport (𝕜 := ℝ) h]; rfl
  rw [curl_cut hA, image_eq_zero_of_notMem_tsupport h, h0]
  simp

lemma curl_cut_eq (hA : ContDiff ℝ 2 A) {r : ℝ} {x : E3} (hx : ‖r • x‖ < 1) :
    curl (cut A r) x = curl A x := by
  have hm : r • x ∈ Metric.ball (0 : E3) bump.rIn := by rwa [mem_ball_zero_iff]
  have h := bump.eventuallyEq_one_of_mem_ball hm
  have h0 : grad (bump : E3 → ℝ) (r • x) = 0 := by
    funext i
    rw [grad, h.fderiv_eq]
    simp
  rw [curl_cut hA, h0, h.self_of_nhds]
  simp

lemma norm_cut_le (r : ℝ) (x : E3) : ‖cut A r x‖ ≤ ‖A x‖ := by
  rw [cut, norm_smul, Real.norm_eq_abs, abs_of_nonneg bump.nonneg]
  exact mul_le_of_le_one_left (norm_nonneg _) bump.le_one

variable (hA : ContDiff ℝ 2 A) (hC : 0 ≤ C) (bA : ∀ x, ‖A x‖ ≤ C * h1 x)
  (bJ : ∀ x, ‖curl A x‖ ≤ C * h1 x ^ 2)
include hA hC bA bJ

lemma exists_norm_curl_cut_le : ∃ K, 0 ≤ K ∧ ∀ r, 0 < r → ∀ x,
    ‖curl (cut A r) x‖ ≤ K * (h1 x ^ 2 + r * h1 x) := by
  obtain ⟨c, hc, hg⟩ := exists_grad_bump_le
  refine ⟨C + 2 * (c * C), by positivity, fun r hr x => ?_⟩
  have h0 := h1_pos x
  rw [curl_cut hA]
  refine (norm_add_le _ _).trans ?_
  have a1 : ‖bump (r • x) • curl A x‖ ≤ C * h1 x ^ 2 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg bump.nonneg]
    exact (mul_le_of_le_one_left (norm_nonneg _) bump.le_one).trans (bJ x)
  have a2 : ‖(r • grad (bump : E3 → ℝ) (r • x)) ⨯₃ (A x)‖ ≤ 2 * (r * c * (C * h1 x)) := by
    refine (norm_cross_le _ _).trans ?_
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr]
    gcongr
    · exact hg _
    · exact bA x
  have a3 : 0 ≤ 2 * (c * C) * h1 x ^ 2 := by positivity
  have a4 : 0 ≤ C * (r * h1 x) := by positivity
  linarith

lemma exists_pair_le : ∃ K, 0 ≤ K ∧ ∀ r, 0 < r → r ≤ 1 → ∀ p : E3 × E3,
    ‖gauss p.1 p.2 (curl (cut A r) p.1) (curl (cut A r) p.2)‖ ≤ K * majorant p := by
  obtain ⟨K, hK, h⟩ := exists_norm_curl_cut_le hA hC bA bJ
  refine ⟨6 * (15 * K ^ 2), by positivity, fun r hr hr1 p => ?_⟩
  have p1 := h1_pos p.1
  have p2 := h1_pos p.2
  have hk := ker_nonneg (p.1 - p.2)
  have key : ‖curl (cut A r) p.1‖ * ‖curl (cut A r) p.2‖ ≤
      15 * K ^ 2 * (h1 p.1 * h1 p.2 ^ 2 + h1 p.1 ^ 2 * h1 p.2) := by
    by_cases hx : 2 < ‖r • p.2‖
    · rw [curl_cut_eq_zero hA hx, norm_zero, mul_zero]; positivity
    · rw [not_lt, norm_smul, Real.norm_eq_abs, abs_of_pos hr] at hx
      have a1 : r ^ 2 * h1 p.2 ≤ 13 * h1 p.2 ^ 2 := by
        have b1 : h1 p.2 * (1 + nrm p.2 ^ 2) = 1 := inv_mul_cancel₀ (by positivity)
        have b2 := nrm_sq_le p.2
        have b3 : r ^ 2 * (1 + nrm p.2 ^ 2) ≤ 13 := by
          have b4 : (r * ‖p.2‖) ^ 2 ≤ 2 ^ 2 := pow_le_pow_left₀ (by positivity) hx 2
          have b5 : r ^ 2 ≤ 1 := pow_le_one₀ hr.le hr1
          have b6 := mul_le_mul_of_nonneg_left b2 (sq_nonneg r)
          nlinarith
        calc r ^ 2 * h1 p.2 = r ^ 2 * h1 p.2 * (h1 p.2 * (1 + nrm p.2 ^ 2)) := by rw [b1, mul_one]
          _ = r ^ 2 * (1 + nrm p.2 ^ 2) * h1 p.2 ^ 2 := by ring
          _ ≤ _ := mul_le_mul_of_nonneg_right b3 (by positivity)
      have c1 := h1_le_one p.1
      have c2 := h1_le_one p.2
      have hsq1 : h1 p.1 ^ 2 ≤ h1 p.1 := by nlinarith
      calc ‖curl (cut A r) p.1‖ * ‖curl (cut A r) p.2‖
          ≤ (K * (h1 p.1 ^ 2 + r * h1 p.1)) * (K * (h1 p.2 ^ 2 + r * h1 p.2)) :=
            mul_le_mul (h r hr _) (h r hr _) (norm_nonneg _) (by positivity)
        _ = K ^ 2 * (h1 p.1 ^ 2 * h1 p.2 ^ 2 + r * (h1 p.1 ^ 2 * h1 p.2) +
              r * (h1 p.1 * h1 p.2 ^ 2) + h1 p.1 * (r ^ 2 * h1 p.2)) := by ring
        _ ≤ K ^ 2 * (h1 p.1 * h1 p.2 ^ 2 + 1 * (h1 p.1 ^ 2 * h1 p.2) +
              1 * (h1 p.1 * h1 p.2 ^ 2) + h1 p.1 * (13 * h1 p.2 ^ 2)) := by gcongr
        _ ≤ _ := by
          have : 0 ≤ K ^ 2 * (h1 p.1 ^ 2 * h1 p.2) := by positivity
          nlinarith
  rw [Real.norm_eq_abs]
  refine (abs_gauss_le _ _ _ _).trans ?_
  rw [majorant]
  have := mul_le_mul_of_nonneg_left key hk
  linarith

lemma integrable_pair_curl :
    Integrable fun p : E3 × E3 => gauss p.1 p.2 (curl A p.1) (curl A p.2) := by
  obtain ⟨K, hK, h⟩ := exists_pair_le hA hC bA bJ
  have hc : Continuous (curl A) := (contDiff_curl hA).continuous
  refine (integrable_majorant.const_mul K).mono' (aesm_pairOf hc)
    (Eventually.of_forall fun p => ?_)
  set r : ℝ := (1 + ‖p.1‖ + ‖p.2‖)⁻¹ with hrd
  have n1 := norm_nonneg p.1
  have n2 := norm_nonneg p.2
  have hr : 0 < r := by positivity
  have e : ∀ x : E3, ‖x‖ ≤ ‖p.1‖ + ‖p.2‖ → ‖r • x‖ < 1 := fun x hx => by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hrd, inv_mul_lt_one₀ (by positivity)]
    linarith
  have h2 := h r hr (inv_le_one_of_one_le₀ (by linarith)) p
  rwa [curl_cut_eq hA (e p.1 (by linarith)), curl_cut_eq hA (e p.2 (by linarith))] at h2

/-- **Helicity is the double integral of Gauss's density**, for a potential of class `C²` with
`|A| ≤ C (1 + |x|²)⁻¹` and `|curl A| ≤ C (1 + |x|²)⁻²`. -/
theorem helicity_decay : helicity (curl A) A =
    ∫ p : E3 × E3, gauss p.1 p.2 (curl A p.1) (curl A p.2) := by
  obtain ⟨K, hK, h⟩ := exists_pair_le hA hC bA bJ
  obtain ⟨L, hL, hl⟩ := exists_norm_curl_cut_le hA hC bA bJ
  let r : ℕ → ℝ := fun n => ((n : ℝ) + 1)⁻¹
  have hr : ∀ n, 0 < r n := fun n => by positivity
  have hr1 : ∀ n, r n ≤ 1 := fun n => inv_le_one_of_one_le₀ (by simp)
  have hr0 : Tendsto r atTop (𝓝 0) := by
    simpa [r, one_div] using tendsto_one_div_add_atTop_nhds_zero_nat 
  have hev : ∀ x : E3, ∀ᶠ n in atTop, ‖r n • x‖ < 1 := by
    intro x
    have h1 : Tendsto (fun n => ‖r n • x‖) atTop (𝓝 0) := by
      simpa using (hr0.smul_const x).norm
    exact h1.eventually_lt_const one_pos
  have hcn : ∀ n, Continuous (curl (cut A (r n))) := fun n =>
    (contDiff_curl (contDiff_cut hA _)).continuous
  have hcs : ∀ n, HasCompactSupport (curl (cut A (r n))) := by
    intro n
    refine HasCompactSupport.intro (isCompact_closedBall (0 : E3) (2 / r n)) fun x hx => ?_
    refine curl_cut_eq_zero hA ?_
    rw [mem_closedBall_zero_iff, not_le, div_lt_iff₀ (hr n)] at hx
    rwa [norm_smul, Real.norm_eq_abs, abs_of_pos (hr n), mul_comm]
  have hi : ∀ n, Integrable fun p : E3 × E3 =>
      gauss p.1 p.2 (curl (cut A (r n)) p.1) (curl (cut A (r n)) p.2) := fun n =>
    (integrable_majorant.const_mul K).mono' (aesm_pairOf (hcn n))
      (Eventually.of_forall (h (r n) (hr n) (hr1 n)))
  have hE : ∀ n, helicity (curl (cut A (r n))) (cut A (r n)) =
      ∫ p : E3 × E3, gauss p.1 p.2 (curl (cut A (r n)) p.1) (curl (cut A (r n)) p.2) := by
    intro n
    rw [helicity_eq_gauss (contDiff_curl (contDiff_cut hA _)) (hcs n)
      (div_curl (contDiff_cut hA _)) ((contDiff_cut hA _).of_le (by norm_num)) fun _ => rfl]
    exact (integral_prod _ (hi n)).symm
  have t1 : Tendsto (fun n => ∫ p : E3 × E3,
      gauss p.1 p.2 (curl (cut A (r n)) p.1) (curl (cut A (r n)) p.2)) atTop
      (𝓝 (∫ p : E3 × E3, gauss p.1 p.2 (curl A p.1) (curl A p.2))) := by
    refine tendsto_integral_of_dominated_convergence _ (fun n => aesm_pairOf (hcn n))
      (integrable_majorant.const_mul K)
      (fun n => Eventually.of_forall (h (r n) (hr n) (hr1 n))) (Eventually.of_forall fun p => ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hev p.1, hev p.2] with n a1 a2
    rw [curl_cut_eq hA a1, curl_cut_eq hA a2]
  have t2 : Tendsto (fun n => helicity (curl (cut A (r n))) (cut A (r n))) atTop
      (𝓝 (helicity (curl A) A)) := by
    unfold helicity
    refine tendsto_integral_of_dominated_convergence (fun x => 6 * (L * C) * h1 x ^ 2)
      (fun n => ?_) (integrable_weight.const_mul _) (fun n => Eventually.of_forall fun x => ?_)
      (Eventually.of_forall fun x => ?_)
    · have a := (contDiff_cut hA (r n)).continuous
      have b := hcn n
      exact (by unfold dotProduct; fun_prop : Continuous fun y =>
        curl (cut A (r n)) y ⬝ᵥ cut A (r n) y).aestronglyMeasurable
    · have p1 := h1_pos x
      have p2 := h1_le_one x
      rw [Real.norm_eq_abs]
      refine (abs_dot_le _ _).trans ?_
      calc 3 * (‖curl (cut A (r n)) x‖ * ‖cut A (r n) x‖)
          ≤ 3 * (L * (h1 x ^ 2 + r n * h1 x) * (C * h1 x)) := by
            gcongr
            · exact hl _ (hr n) x
            · exact (norm_cut_le _ _).trans (bA x)
        _ ≤ 3 * (L * (1 * h1 x + 1 * h1 x) * (C * h1 x)) := by
            gcongr
            · nlinarith
            · exact hr1 n
        _ = _ := by ring
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [hev x] with n a1
      have hmem : r n • x ∈ Metric.closedBall (0 : E3) bump.rIn := by
        rw [mem_closedBall_zero_iff]; exact a1.le
      rw [curl_cut_eq hA a1, cut, bump.one_of_mem_closedBall hmem, one_smul]
  refine tendsto_nhds_unique t2 ?_
  simpa only [hE] using t1

end Cut

end MathlibExt.ArnoldSphere
