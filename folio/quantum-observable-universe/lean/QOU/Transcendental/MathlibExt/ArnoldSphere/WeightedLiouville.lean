import QOU.Transcendental.MathlibExt.AsymptoticLinking.FlowOfField
import Mathlib.Analysis.Calculus.Rademacher
import Mathlib.Analysis.Calculus.ParametricIntegral

/-!
# Liouville's theorem with a weight, on `ℝⁿ`

`ξ` is a Lipschitz field with compact support on `ℝⁿ`, `w` a continuous function, and `w ξ` is of
class `C¹` with `div (w ξ) = 0`. Then the flow `g` of `ξ` satisfies `∫ φ(g_t x) w(x) dx = ∫ φ w`
for every Lipschitz function `φ` with compact support (`integral_comp_flow_weight`).

The proof. `ψ = φ ∘ g_t` is Lipschitz, so by Rademacher's theorem it is differentiable almost
everywhere, and the derivative of `t ↦ ∫ φ(g_t x) w(x) dx` is `∫ Dψ(w ξ) = - ∫ ψ div (w ξ) = 0`.

Archimedean step: T2 Rademacher's theorem and integration by parts for Lipschitz functions
-/

open MeasureTheory Filter Topology Set
open scoped NNReal
open MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {n : ℕ}

/-- The standard basis vector of Euclidean `ℝⁿ`. -/
noncomputable abbrev ee (i : Fin n) : EuclideanSpace ℝ (Fin n) := EuclideanSpace.single i 1

lemma eq_sum_ee (v : EuclideanSpace ℝ (Fin n)) : v = ∑ i, v i • ee i := by
  have h := (EuclideanSpace.basisFun (Fin n) ℝ).sum_repr v
  simpa using h.symm

/-- The divergence on Euclidean `ℝⁿ`. -/
noncomputable def divE (V : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (x : EuclideanSpace ℝ (Fin n)) : ℝ := ∑ i, fderiv ℝ V x (ee i) i

/-- `∫ Dψ(V) = 0` for `ψ` Lipschitz and `V` divergence-free, of class `C¹`, with compact support. -/
lemma integral_fderiv_field {ψ : EuclideanSpace ℝ (Fin n) → ℝ} {L : ℝ≥0} (hψ : LipschitzWith L ψ)
    {V : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)} (hV : ContDiff ℝ 1 V)
    (hs : HasCompactSupport V) (hdiv : ∀ x, divE V x = 0) :
    ∫ x, fderiv ℝ ψ x (V x) = 0 := by
  have hVi : ∀ i, ContDiff ℝ 1 fun x => V x i := fun i => (contDiff_piLp 2).1 hV i
  have hsi : ∀ i, HasCompactSupport fun x => V x i := fun i =>
    hs.comp_left (g := fun v : EuclideanSpace ℝ (Fin n) => v i) rfl
  have hLi : ∀ i, ∃ C, LipschitzWith C fun x => V x i := fun i =>
    (hVi i).lipschitzWith_of_hasCompactSupport (hsi i) one_ne_zero
  choose C hC using hLi
  have hcomp : ∀ i x v, fderiv ℝ (fun x => V x i) x v = fderiv ℝ V x v i := by
    intro i x v
    have h := ((EuclideanSpace.proj i : EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ).hasFDerivAt.comp x
      ((hV.differentiable one_ne_zero) x).hasFDerivAt).fderiv
    exact congrArg (fun T => T v) h
  have hae : ∀ᵐ x, fderiv ℝ ψ x (V x) = ∑ i, lineDeriv ℝ ψ x (ee i) * V x i := by
    filter_upwards [hψ.ae_differentiableAt] with x hx
    conv_lhs => rw [eq_sum_ee (V x), map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul, hx.lineDeriv_eq_fderiv, smul_eq_mul, mul_comm]
  have hi : ∀ i, Integrable fun x => lineDeriv ℝ ψ x (ee i) * V x i := fun i =>
    ((hVi i).continuous.integrable_of_hasCompactSupport (hsi i)).bdd_mul
      (aestronglyMeasurable_lineDeriv hψ.continuous _)
      (Filter.Eventually.of_forall fun x => norm_lineDeriv_le_of_lipschitz ℝ hψ)
  have hj : ∀ i, Integrable fun x => fderiv ℝ (fun x => V x i) x (ee i) * ψ x := fun i =>
    ((((hVi i).continuous_fderiv one_ne_zero).clm_apply continuous_const).mul
      hψ.continuous).integrable_of_hasCompactSupport
      ((hsi i).fderiv_apply (𝕜 := ℝ) (ee i)).mul_right
  have hp : ∀ i, ∫ x, lineDeriv ℝ ψ x (ee i) * V x i =
      - ∫ x, fderiv ℝ (fun x => V x i) x (ee i) * ψ x := by
    intro i
    rw [hψ.integral_lineDeriv_mul_eq (hC i) (hsi i), ← integral_neg]
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    simp only
    rw [((hVi i).differentiable one_ne_zero x).lineDeriv_eq_fderiv, map_neg, neg_mul]
  rw [integral_congr_ae hae, integral_finset_sum _ fun i _ => hi i]
  simp only [hp]
  rw [Finset.sum_neg_distrib, ← integral_finset_sum _ fun i _ => hj i, neg_eq_zero]
  refine integral_eq_zero_of_ae (Eventually.of_forall fun x => ?_)
  simp only [Pi.zero_apply, hcomp]
  rw [← Finset.sum_mul]
  have := hdiv x
  rw [divE] at this
  rw [this, zero_mul]

lemma aesm_fderiv_field (ψ : EuclideanSpace ℝ (Fin n) → ℝ)
    {V : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)} (hV : Continuous V) :
    AEStronglyMeasurable (fun x => fderiv ℝ ψ x (V x)) volume := by
  have h1 : Measurable fun x => fderiv ℝ ψ x := measurable_fderiv ℝ ψ
  have h3 : Measurable fun p : (EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ) × EuclideanSpace ℝ (Fin n) =>
      p.1 p.2 := (isBoundedBilinearMap_apply (𝕜 := ℝ)).continuous.measurable
  have h4 : Measurable fun x => (fderiv ℝ ψ x, V x) := h1.prodMk hV.measurable
  exact (h3.comp h4).aestronglyMeasurable

section Flow

variable {ξ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)}
  {K : ℝ≥0} (hK : LipschitzWith K ξ) (hs : HasCompactSupport ξ)
  {w : EuclideanSpace ℝ (Fin n) → ℝ} (hw : Continuous w) (hV : ContDiff ℝ 1 fun x => w x • ξ x)
  (hdiv : ∀ x, divE (fun x => w x • ξ x) x = 0)
  {g : ℝ → EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)} (h0 : ∀ x, g 0 x = x)
  (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t)

include hs hw in
lemma integrable_bound (D : ℝ≥0) (Ξ : ℝ) :
    Integrable ((tsupport ξ).indicator fun x => (D : ℝ) * Ξ * |w x|) := by
  have h1 : Continuous fun x => (D : ℝ) * Ξ * |w x| := continuous_const.mul hw.abs
  exact (h1.continuousOn.integrableOn_compact hs).integrable_indicator
    (isClosed_tsupport ξ).measurableSet

include hK h0 hd

lemma lipschitz_integrand {Ξ : ℝ} (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ) (w : EuclideanSpace ℝ (Fin n) → ℝ)
    {ψ : EuclideanSpace ℝ (Fin n) → ℝ} {D : ℝ≥0} (hψ : LipschitzWith D ψ)
    (x : EuclideanSpace ℝ (Fin n)) :
    LipschitzWith (Real.nnabs ((tsupport ξ).indicator (fun x => D * Ξ * |w x|) x))
      fun h => ψ (g h x) * w x := by
  refine LipschitzWith.of_dist_le_mul fun a b => ?_
  by_cases hx : x ∈ tsupport ξ
  · rw [indicator_of_mem hx, Real.dist_eq, ← sub_mul, abs_mul]
    have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
    have a1 : |ψ (g a x) - ψ (g b x)| ≤ D * (Ξ * dist a b) := by
      refine (hψ.dist_le_mul _ _).trans ?_
      gcongr
      have := (lipschitz_time hd hΞ x).dist_le_mul a b
      rwa [Real.coe_toNNReal _ hΞ0] at this
    have a2 : ((Real.nnabs (D * Ξ * |w x|) : ℝ≥0) : ℝ) = D * Ξ * |w x| := by
      rw [Real.coe_nnabs, abs_of_nonneg (by positivity)]
    rw [a2]
    calc |ψ (g a x) - ψ (g b x)| * |w x| ≤ D * (Ξ * dist a b) * |w x| :=
          mul_le_mul_of_nonneg_right a1 (abs_nonneg _)
      _ = _ := by ring
  · have hz := image_eq_zero_of_notMem_tsupport hx
    simp only [flow_eq_self h0 hd hK hz, dist_self]
    positivity

omit hK in
lemma hasDerivAt_integrand (w : EuclideanSpace ℝ (Fin n) → ℝ) {ψ : EuclideanSpace ℝ (Fin n) → ℝ}
    {x : EuclideanSpace ℝ (Fin n)} (hx : DifferentiableAt ℝ ψ x) :
    HasDerivAt (fun h => ψ (g h x) * w x) (fderiv ℝ ψ x (w x • ξ x)) 0 := by
  have h1 : HasDerivAt (fun h => g h x) (ξ x) 0 := by simpa only [h0] using hd x 0
  have h2 : HasFDerivAt ψ (fderiv ℝ ψ x) (g 0 x) := by rw [h0]; exact hx.hasFDerivAt
  have h3 : HasDerivAt (fun h => ψ (g h x)) (fderiv ℝ ψ x (ξ x)) 0 := h2.comp_hasDerivAt (0 : ℝ) h1
  rw [map_smul, smul_eq_mul, mul_comm]
  exact h3.mul_const (w x)

include hw in
lemma continuous_integrand {ψ : EuclideanSpace ℝ (Fin n) → ℝ} {D : ℝ≥0} (hψ : LipschitzWith D ψ)
    (h : ℝ) : Continuous fun x => ψ (g h x) * w x := by
  have h1 : Continuous (g h) := (lipschitz_space h0 hd hK h).continuous
  have h2 : Continuous fun x => ψ (g h x) := hψ.continuous.comp h1
  exact h2.mul hw

include hs hw hV hdiv

lemma hasDerivAt_integral_zero {ψ : EuclideanSpace ℝ (Fin n) → ℝ} {D : ℝ≥0}
    (hψ : LipschitzWith D ψ) (hψs : HasCompactSupport ψ) :
    HasDerivAt (fun h => ∫ x, ψ (g h x) * w x) 0 0 := by
  obtain ⟨Ξ, hΞ⟩ := hs.exists_bound_of_continuous hK.continuous
  have hcs : HasCompactSupport fun x => w x • ξ x :=
    HasCompactSupport.intro hs fun x hx => by
      rw [image_eq_zero_of_notMem_tsupport hx, smul_zero]
  have hbi := integrable_bound hs hw D Ξ
  have hm : ∀ h, AEStronglyMeasurable (fun x => ψ (g h x) * w x) volume := fun h =>
    (continuous_integrand hK hw h0 hd hψ h).aestronglyMeasurable
  have hi : Integrable fun x => ψ (g 0 x) * w x := by
    simp only [h0]
    have hc : Continuous fun x => ψ x * w x := hψ.continuous.mul hw
    exact hc.integrable_of_hasCompactSupport hψs.mul_right
  have hdf : ∀ᵐ x, HasDerivAt (fun h => ψ (g h x) * w x) (fderiv ℝ ψ x (w x • ξ x)) 0 := by
    filter_upwards [hψ.ae_differentiableAt] with x hx
    exact hasDerivAt_integrand h0 hd w hx
  have hl : ∀ᵐ x, LipschitzOnWith (Real.nnabs ((tsupport ξ).indicator (fun x => D * Ξ * |w x|) x))
      (fun h => ψ (g h x) * w x) (Metric.ball 0 1) :=
    Eventually.of_forall fun x => (lipschitz_integrand hK h0 hd hΞ w hψ x).lipschitzOnWith
  have hF' := aesm_fderiv_field ψ hV.continuous
  have h5 := (hasDerivAt_integral_of_dominated_loc_of_lip (𝕜 := ℝ) (μ := volume)
    (F := fun h x => ψ (g h x) * w x) (x₀ := (0 : ℝ)) (F' := fun x => fderiv ℝ ψ x (w x • ξ x))
    (bound := (tsupport ξ).indicator fun x => (D : ℝ) * Ξ * |w x|) (s := Metric.ball (0 : ℝ) 1) (Metric.ball_mem_nhds _ one_pos) (Eventually.of_forall hm) hi
    hF' hl hbi hdf).2
  rwa [integral_fderiv_field hψ hV hcs hdiv] at h5

/-- **Liouville's theorem with a weight.** -/
theorem integral_comp_flow_weight {φ : EuclideanSpace ℝ (Fin n) → ℝ} {L : ℝ≥0}
    (hφ : LipschitzWith L φ) (hφs : HasCompactSupport φ) (t : ℝ) :
    ∫ x, φ (g t x) * w x = ∫ x, φ x * w x := by
  let I : ℝ → ℝ := fun t => ∫ x, φ (g t x) * w x
  have hI : ∀ t, HasDerivAt I 0 t := by
    intro t
    have hψs : HasCompactSupport fun x => φ (g t x) := by
      refine HasCompactSupport.intro (hs.isCompact.union hφs) fun x hx => ?_
      rw [flow_eq_self h0 hd hK (image_eq_zero_of_notMem_tsupport fun h => hx (Or.inl h))]
      exact image_eq_zero_of_notMem_tsupport fun h => hx (Or.inr h)
    have h5 := hasDerivAt_integral_zero hK hs hw hV hdiv h0 hd
      (hφ.comp (lipschitz_space h0 hd hK t)) hψs
    have h6 : HasDerivAt (fun h => ∫ x, (φ ∘ g t) (g h x) * w x) 0 (t - t) := by rwa [sub_self]
    have h7 := h6.comp_sub_const t t
    refine h7.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
    have : ∀ x, g s x = g t (g (s - t) x) := fun x => by
      rw [← flow_add h0 hd hK, add_sub_cancel]
    simp only [I, this, Function.comp_apply]
  have h1 := is_const_of_deriv_eq_zero (fun t => (hI t).differentiableAt) (fun t => (hI t).deriv) t 0
  simpa only [I, h0] using h1

end Flow

end MathlibExt.ArnoldSphere
