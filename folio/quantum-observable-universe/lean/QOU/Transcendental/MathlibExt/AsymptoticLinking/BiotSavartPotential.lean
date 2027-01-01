import QOU.Transcendental.MathlibExt.AsymptoticLinking.PolarRepresentation
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.GaugeInvariance
import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.ContDiff.Convolution

/-!
# The Biot–Savart field is a vector potential

`K(z) = z / (4π|z|³)` on `ℝ³`. For a divergence-free field `ξ` of class `C¹` with compact support,
`BS(ξ)(y) = ∫ ξ(x) × K(y - x) dx` is of class `C¹` and `curl BS(ξ) = ξ` (`curl_bs`).

Write `pot i f = K_i ⋆ f`. Derivatives fall on `f`, so
`(curl BS ξ)_0 = ∑ i, pot i (∂_i ξ_0) - pot 0 (div ξ)`, and `∑ i, pot i (∂_i f) = f` is
`integral_kernel_fderiv`. The other two components are the same.

Archimedean step: T2 differentiation of a convolution with a locally integrable kernel
-/

open MeasureTheory Filter Topology Set Real
open scoped Convolution
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.AsymptoticLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The Euclidean length on `Fin 3 → ℝ`. -/
noncomputable def nrm (z : E3) : ℝ := ‖WithLp.toLp 2 z‖

lemma continuous_nrm : Continuous nrm := (PiLp.continuous_toLp 2 _).norm

lemma nrm_nonneg (z : E3) : 0 ≤ nrm z := norm_nonneg _

lemma nrm_sq (z : E3) : nrm z ^ 2 = z ⬝ᵥ z := by
  rw [nrm, EuclideanSpace.norm_sq_eq]
  simp [dotProduct, pow_two]

lemma nrm_neg (z : E3) : nrm (-z) = nrm z := by
  simp [nrm]

lemma abs_apply_le_nrm (z : E3) (i : Fin 3) : |z i| ≤ nrm z := by
  first | exact PiLp.norm_apply_le (WithLp.toLp 2 z) i | simpa [Function.comp_def] using PiLp.norm_apply_le (WithLp.toLp 2 z) i | (convert PiLp.norm_apply_le (WithLp.toLp 2 z) i using 2 <;> simp [Function.comp_def])

/-- The kernel `K(z) = z / (4π|z|³)`. -/
noncomputable def bsK (z : E3) : E3 := ((4 * π)⁻¹ * (nrm z)⁻¹ ^ 3) • z

lemma measurable_bsK : Measurable bsK := by
  have := continuous_nrm.measurable
  unfold bsK
  fun_prop

lemma bsK_neg (z : E3) : bsK (-z) = - bsK z := by
  simp [bsK, nrm_neg]

lemma abs_bsK_le (z : E3) (i : Fin 3) : |bsK z i| ≤ (4 * π)⁻¹ * (nrm z)⁻¹ ^ 2 := by
  have h0 := nrm_nonneg z
  rw [bsK, Pi.smul_apply, smul_eq_mul, abs_mul, abs_of_nonneg (by positivity)]
  refine (mul_le_mul_of_nonneg_left (abs_apply_le_nrm z i) (by positivity)).trans (le_of_eq ?_)
  rcases h0.eq_or_lt with h | h
  · simp [← h]
  · field_simp

/-- `(4π)⁻¹ |z|⁻²` is locally integrable. -/
lemma locallyIntegrable_inv_sq : LocallyIntegrable fun z : E3 => (4 * π)⁻¹ * (nrm z)⁻¹ ^ 2 := by
  refine (locallyIntegrable_iff).2 fun k hk => ?_
  have hmp := PiLp.volume_preserving_ofLp (Fin 3)
  have hme : MeasurableEmbedding (@WithLp.ofLp 2 (Fin 3 → ℝ)) :=
    (MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm.measurableEmbedding
  rw [← hmp.integrableOn_comp_preimage hme]
  have hb : Bornology.IsBounded ((@WithLp.ofLp 2 (Fin 3 → ℝ)) ⁻¹' k) := by
    have : (@WithLp.ofLp 2 (Fin 3 → ℝ)) ⁻¹' k = (WithLp.toLp 2) '' k := by
      ext x; exact ⟨fun h => ⟨_, h, rfl⟩, by rintro ⟨y, hy, rfl⟩; exact hy⟩
    rw [this]
    exact (hk.image (PiLp.continuous_toLp 2 _)).isBounded
  obtain ⟨R, hR⟩ := hb.subset_ball 0
  exact (integrableOn_kernel R).mono_set hR

lemma locallyIntegrable_bsK (i : Fin 3) : LocallyIntegrable fun z => bsK z i := by
  refine locallyIntegrable_inv_sq.mono
    ((measurable_pi_apply i).comp measurable_bsK).aestronglyMeasurable
    (Eventually.of_forall fun z => ?_)
  have h0 := nrm_nonneg z
  rw [Real.norm_eq_abs, Real.norm_of_nonneg (by positivity)]
  exact abs_bsK_le z i

/-- `pot i f = K_i ⋆ f`. -/
noncomputable def pot (i : Fin 3) (f : E3 → ℝ) : E3 → ℝ :=
  (fun z => bsK z i) ⋆[ContinuousLinearMap.mul ℝ ℝ] f

lemma pot_apply (i : Fin 3) (f : E3 → ℝ) (y : E3) :
    pot i f y = ∫ z, bsK z i * f (y - z) := rfl

lemma pot_swap (i : Fin 3) (f : E3 → ℝ) (y : E3) :
    pot i f y = ∫ x, bsK (y - x) i * f x := convolution_mul_swap

variable {f h : E3 → ℝ}

lemma integrable_pot (hf : Continuous f) (hs : HasCompactSupport f) (i : Fin 3) (y : E3) :
    Integrable fun z => bsK z i * f (y - z) :=
  hs.convolutionExists_right (ContinuousLinearMap.mul ℝ ℝ) (locallyIntegrable_bsK i) hf y

lemma integrable_pot' (hf : Continuous f) (hs : HasCompactSupport f) (i : Fin 3) (y : E3) :
    Integrable fun x => bsK (y - x) i * f x := by
  have := (integrable_pot hf hs i y).comp_sub_left y
  simpa using this

lemma contDiff_pot (hf : ContDiff ℝ 1 f) (hs : HasCompactSupport f) (i : Fin 3) :
    ContDiff ℝ 1 (pot i f) :=
  hs.contDiff_convolution_right (n := 1) _ (locallyIntegrable_bsK i) hf

/-- The derivative falls on `f`. -/
lemma fderiv_pot (hf : ContDiff ℝ 1 f) (hs : HasCompactSupport f) (i : Fin 3) (y v : E3) :
    fderiv ℝ (pot i f) y v = pot i (fun x => fderiv ℝ f x v) y := by
  rw [pot, (hs.hasFDerivAt_convolution_right _ (locallyIntegrable_bsK i) hf y).fderiv,
    convolution_precompR_apply _ (locallyIntegrable_bsK i) (hs.fderiv (𝕜 := ℝ))
      (hf.continuous_fderiv one_ne_zero)]
  rfl

/-- `∑ i, K_i ⋆ ∂_i f = f`. -/
lemma sum_pot_fderiv (hf : ContDiff ℝ 1 f) (hs : HasCompactSupport f) (y : E3) :
    ∑ i, pot i (fun x => fderiv ℝ f x (e i)) y = f y := by
  have hc : ∀ i, Continuous fun x => fderiv ℝ f x (e i) := fun i =>
    (hf.continuous_fderiv one_ne_zero).clm_apply continuous_const
  have hcs : ∀ i, HasCompactSupport fun x => fderiv ℝ f x (e i) := fun i =>
    hs.fderiv_apply (𝕜 := ℝ) (e i)
  simp only [pot_apply]
  rw [← integral_finset_sum _ fun i _ => integrable_pot (hc i) (hcs i) i y]
  let ι : Eu3 ≃L[ℝ] E3 := EuclideanSpace.equiv (Fin 3) ℝ
  let F : Eu3 → ℝ := fun w => f (ι w)
  have hF : ContDiff ℝ 1 F := hf.comp ι.contDiff
  have hFs : HasCompactSupport F := hs.comp_homeomorph ι.toHomeomorph
  have hd : ∀ w v, fderiv ℝ F w v = fderiv ℝ f (ι w) (ι v) := fun w v => by
    have h1 := ((hf.differentiable one_ne_zero (ι w)).hasFDerivAt.comp w ι.hasFDerivAt).fderiv
    change fderiv ℝ (f ∘ ι) w v = _
    rw [h1]; rfl
  have key := integral_kernel_fderiv hF hFs (ι.symm y)
  have hmp := PiLp.volume_preserving_ofLp (Fin 3)
  have hme : MeasurableEmbedding (@WithLp.ofLp 2 (Fin 3 → ℝ)) :=
    (MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).symm.measurableEmbedding
  rw [← hmp.integral_comp hme]
  have e0 : F (ι.symm y) = f y := congrArg f (ι.apply_symm_apply y)
  rw [← e0, ← key]
  refine integral_congr_ae (Eventually.of_forall fun w => ?_)
  beta_reduce
  rw [hd, map_sub, ι.apply_symm_apply]
  change ∑ i, bsK (ι w) i * fderiv ℝ f (y - ι w) (e i) = _ * fderiv ℝ f (y - ι w) (ι w)
  have hw : fderiv ℝ f (y - ι w) (ι w) = ∑ i, ι w i * fderiv ℝ f (y - ι w) (e i) := by
    have := congrArg (fderiv ℝ f (y - ι w)) (eq_sum_e (ι w))
    rw [this, map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul]
  rw [hw, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [bsK, Pi.smul_apply, smul_eq_mul, mul_assoc]
  rfl

/-- The Biot–Savart field `BS(ξ)(y) = ∫ ξ(x) × K(y - x) dx`, by components (`bs_apply`). -/
noncomputable def bs (ξ : E3 → E3) (y : E3) : E3 :=
  ![pot 2 (fun x => ξ x 1) y - pot 1 (fun x => ξ x 2) y,
    pot 0 (fun x => ξ x 2) y - pot 2 (fun x => ξ x 0) y,
    pot 1 (fun x => ξ x 0) y - pot 0 (fun x => ξ x 1) y]

/-- The divergence. -/
noncomputable def div (ξ : E3 → E3) (y : E3) : ℝ := ∑ i, fderiv ℝ ξ y (e i) i

variable {ξ : E3 → E3}

lemma comp_supp (hs : HasCompactSupport ξ) (k : Fin 3) : HasCompactSupport fun x => ξ x k :=
  hs.comp_left (g := fun v : E3 => v k) rfl

lemma contDiff_bs (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ) : ContDiff ℝ 1 (bs ξ) := by
  have h : ∀ i k, ContDiff ℝ 1 (pot i fun x => ξ x k) := fun i k =>
    contDiff_pot (contDiff_pi.1 hξ k) (comp_supp hs k) i
  refine contDiff_pi.2 fun i => ?_
  fin_cases i
  · exact (h 2 1).sub (h 1 2)
  · exact (h 0 2).sub (h 2 0)
  · exact (h 1 0).sub (h 0 1)

/-- **`curl BS(ξ) = ξ`** for `ξ` divergence-free, of class `C¹`, with compact support. -/
theorem curl_bs (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ) (hdiv : ∀ y, div ξ y = 0)
    (y : E3) : curl (bs ξ) y = ξ y := by
  have hc : ∀ k, ContDiff ℝ 1 fun x => ξ x k := contDiff_pi.1 hξ
  have hξd : Differentiable ℝ ξ := hξ.differentiable one_ne_zero
  have hp : ∀ i k, Differentiable ℝ (pot i fun x => ξ x k) := fun i k =>
    (contDiff_pot (hc k) (comp_supp hs k) i).differentiable one_ne_zero
  have hBd : Differentiable ℝ (bs ξ) := (contDiff_bs hξ hs).differentiable one_ne_zero
  have hco : ∀ {A : E3 → E3} (_ : Differentiable ℝ A) (z v : E3) (k : Fin 3),
      fderiv ℝ A z v k = fderiv ℝ (fun x => A x k) z v := fun hA z v k => by
    have := (hasFDerivAt_pi'.1 (hA z).hasFDerivAt k).fderiv
    rw [this]; rfl
  have hsub : ∀ i k j l v, fderiv ℝ (fun z => pot i (fun x => ξ x k) z - pot j (fun x => ξ x l) z)
      y v = pot i (fun x => fderiv ℝ (fun x => ξ x k) x v) y
        - pot j (fun x => fderiv ℝ (fun x => ξ x l) x v) y := fun i k j l v => by
    rw [fderiv_fun_sub (hp i k y) (hp j l y), ContinuousLinearMap.sub_apply,
      fderiv_pot (hc k) (comp_supp hs k), fderiv_pot (hc l) (comp_supp hs l)]
  have hcd : ∀ k i, Continuous fun x => fderiv ℝ (fun x => ξ x k) x (e i) := fun k i =>
    ((hc k).continuous_fderiv one_ne_zero).clm_apply continuous_const
  have hsd : ∀ k i, HasCompactSupport fun x => fderiv ℝ (fun x => ξ x k) x (e i) := fun k i =>
    (comp_supp hs k).fderiv_apply (𝕜 := ℝ) (e i)
  have hdv : ∀ i, ∑ k, pot i (fun x => fderiv ℝ (fun x => ξ x k) x (e k)) y = 0 := by
    intro i
    simp only [pot_apply]
    rw [← integral_finset_sum _ fun k _ => integrable_pot (hcd k k) (hsd k k) i y]
    simp only [← Finset.mul_sum]
    have : ∀ z, ∑ k, fderiv ℝ (fun x => ξ x k) z (e k) = 0 := fun z => by
      rw [← hdiv z, div]; exact Finset.sum_congr rfl fun k _ => (hco hξd z _ k).symm
    simp [this]
  have hrep := fun k => sum_pot_fderiv (hc k) (comp_supp hs k) y
  rw [curl_eq_classical (hBd y)]
  have h0 : ∀ v, fderiv ℝ (bs ξ) y v 0 = _ := fun v => (hco hBd y v 0).trans (hsub 2 1 1 2 v)
  have h1 : ∀ v, fderiv ℝ (bs ξ) y v 1 = _ := fun v => (hco hBd y v 1).trans (hsub 0 2 2 0 v)
  have h2 : ∀ v, fderiv ℝ (bs ξ) y v 2 = _ := fun v => (hco hBd y v 2).trans (hsub 1 0 0 1 v)
  simp only [h0, h1, h2]
  simp only [Fin.sum_univ_three] at hdv hrep
  ext k
  fin_cases k
  · simp only [Fin.zero_eta, Matrix.cons_val_zero]
    linear_combination hrep 0 - hdv 0
  · simp only [Fin.mk_one, Matrix.cons_val_one, Matrix.cons_val_zero]
    linear_combination hrep 1 - hdv 1
  · simp only [Fin.reduceFinMk, Matrix.cons_val]
    linear_combination hrep 2 - hdv 2

/-- The density of Gauss's linking integral: `K(x - y) · (u × v)` for velocities `u` at `x` and
`v` at `y`. -/
noncomputable def gauss (x y u v : E3) : ℝ := bsK (x - y) ⬝ᵥ (u ⨯₃ v)

lemma gauss_symm (x y u v : E3) : gauss x y u v = gauss y x v u := by
  rw [gauss, gauss, ← neg_sub, bsK_neg, ← cross_anticomm v u, neg_dotProduct_neg]

lemma dot_bs (hξ : Continuous ξ) (hs : HasCompactSupport ξ) (y : E3) :
    ξ y ⬝ᵥ bs ξ y = ∫ x, gauss y x (ξ y) (ξ x) := by
  have hi : ∀ i k, Integrable fun x => bsK (y - x) i * ξ x k := fun i k =>
    integrable_pot' ((continuous_apply k).comp hξ) (comp_supp hs k) i y
  simp only [gauss, dotProduct, Fin.sum_univ_three, bs, cross_apply, pot_swap,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  rw [← integral_sub (hi _ _) (hi _ _), ← integral_sub (hi _ _) (hi _ _),
    ← integral_sub (hi _ _) (hi _ _), ← integral_const_mul, ← integral_const_mul,
    ← integral_const_mul, ← integral_add, ← integral_add]
  · congr 1; funext x; ring
  · exact (((hi 2 1).sub (hi 1 2)).const_mul _).add (((hi 0 2).sub (hi 2 0)).const_mul _)
  · exact ((hi 1 0).sub (hi 0 1)).const_mul _
  · exact ((hi 2 1).sub (hi 1 2)).const_mul _
  · exact ((hi 0 2).sub (hi 2 0)).const_mul _

/-- **Helicity is the double integral of Gauss's density.** For any `C¹` potential `A` of the
divergence-free, compactly supported field `ξ` of class `C¹`. -/
theorem helicity_eq_gauss (hξ : ContDiff ℝ 1 ξ) (hs : HasCompactSupport ξ)
    (hdiv : ∀ y, div ξ y = 0) {A : E3 → E3} (hA : ContDiff ℝ 1 A) (hcurl : ∀ y, curl A y = ξ y) :
    helicity ξ A = ∫ y, ∫ x, gauss y x (ξ y) (ξ x) := by
  rw [helicity_gauge_invariance hs hA (contDiff_bs hξ hs) hcurl (curl_bs hξ hs hdiv)]
  unfold helicity
  simp only [dot_bs hξ.continuous hs]

end MathlibExt.AsymptoticLinking
