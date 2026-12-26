import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.IntegralCurlDotGrad
import QOU.Transcendental.MathlibExt.PoincareOneForm
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct

/-!
# `KhesinHelicityR3`: helicity does not depend on the potential

Two `C¹` potentials of one compactly supported field differ by a closed one-form, which is the
derivative of a `C²` function `f` by the Poincaré lemma. Cutting `f` off outside the support of the
field changes nothing in the integral, and the field, being a curl, is orthogonal to the gradient
of the function so obtained.

Archimedean step: T3 `helicity_gauge_invariance`
-/

namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- **Gauge invariance of helicity.** For a compactly supported field `ξ` on `ℝ³` and any two `C¹`
potentials `A`, `A'` of `ξ`, `H(ξ, A) = H(ξ, A')`. This is the clause of Khesin's Def. 2.1 that
the helicity is independent of the choice of primitive.

Cited result: helicity03mmj#definition:2.1 (part; missing: manifolds other than R^3) -/
theorem helicity_gauge_invariance {ξ A A' : E3 → E3} (hξ : HasCompactSupport ξ)
    (hA : ContDiff ℝ 1 A) (hA' : ContDiff ℝ 1 A') (hcurl : ∀ y, curl A y = ξ y)
    (hcurl' : ∀ y, curl A' y = ξ y) : helicity ξ A = helicity ξ A' := by
  have hAd : Differentiable ℝ A := hA.differentiable one_ne_zero
  have hAd' : Differentiable ℝ A' := hA'.differentiable one_ne_zero
  let B : E3 → E3 := fun y => A y - A' y
  have hB : ContDiff ℝ 1 B := hA.sub hA'
  have hBd : Differentiable ℝ B := hB.differentiable one_ne_zero
  -- the one-form of `B`
  let L : E3 →L[ℝ] E3 →L[ℝ] ℝ :=
    ∑ i, ((ContinuousLinearMap.lsmul ℝ ℝ).flip (ContinuousLinearMap.proj i)).comp
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) i)
  have hL : ∀ u v, L u v = u ⬝ᵥ v := by
    intro u v
    simp [L, dotProduct, ContinuousLinearMap.sum_apply]
  have hω : ContDiff ℝ 1 fun y => L (B y) := L.contDiff.comp hB
  have hDω : ∀ x u v, fderiv ℝ (fun y => L (B y)) x u v = fderiv ℝ B x u ⬝ᵥ v := by
    intro x u v
    rw [show (fun y => L (B y)) = L ∘ B from rfl,
      (L.hasFDerivAt.comp x (hBd x).hasFDerivAt).fderiv, ← hL]; rfl
  have hcl : ∀ x u v, fderiv ℝ (fun y => L (B y)) x u v
      = fderiv ℝ (fun y => L (B y)) x v u := by
    intro x u v
    rw [hDω, hDω, ← sub_eq_zero]
    have h1 := dForm_eq_curl_dot_cross (hAd x) u v
    have h2 := dForm_eq_curl_dot_cross (hAd' x) u v
    rw [hcurl x, dForm_of_differentiableAt (hAd x)] at h1
    rw [hcurl' x, dForm_of_differentiableAt (hAd' x)] at h2
    have h3 : fderiv ℝ B x = fderiv ℝ A x - fderiv ℝ A' x := fderiv_sub (hAd x) (hAd' x)
    rw [h3]
    simp only [ContinuousLinearMap.sub_apply, sub_dotProduct]
    linear_combination h1 - h2
  obtain ⟨f, hf⟩ := MathlibExt.exists_hasFDerivAt_of_closed hω hcl
  have hf2 : ContDiff ℝ 2 f := by
    rw [show (2 : WithTop ℕ∞) = 1 + 1 by norm_num, contDiff_succ_iff_fderiv]
    refine ⟨fun x => (hf x).differentiableAt, by simp, ?_⟩
    rw [show fderiv ℝ f = fun y => L (B y) from funext fun x => (hf x).fderiv]
    exact hω
  -- a cut-off that is `1` near the support of `ξ`
  obtain ⟨R, hR0, hR⟩ : ∃ R : ℝ, 0 < R ∧ tsupport ξ ⊆ Metric.ball 0 R := by
    obtain ⟨R, hR⟩ := hξ.isBounded.subset_ball 0
    exact ⟨max R 1, lt_max_of_lt_right one_pos, hR.trans (Metric.ball_subset_ball (le_max_left _ _))⟩
  let b : ContDiffBump (0 : ℝ) := ⟨R, R + 1, hR0, by linarith⟩
  let χ : E3 → ℝ := fun y => b (y 0) * b (y 1) * b (y 2)
  have hbi : ∀ i : Fin 3, ContDiff ℝ 2 fun y : E3 => b (y i) := fun i =>
    b.contDiff.comp (contDiff_apply ℝ (fun _ : Fin 3 => ℝ) i)
  have hχ : ContDiff ℝ 2 χ := ((hbi 0).mul (hbi 1)).mul (hbi 2)
  have hχ1 : ∀ y ∈ Metric.ball (0 : E3) R, χ y = 1 := by
    intro y hy
    have h : ∀ i, b (y i) = 1 := fun i => b.one_of_mem_closedBall (by
      rw [mem_closedBall_zero_iff]
      exact (norm_le_pi_norm y i).trans (mem_ball_zero_iff.mp hy).le)
    simp only [χ, h, mul_one]
  have hχs : HasCompactSupport χ := by
    refine HasCompactSupport.of_support_subset_isCompact (isCompact_closedBall (0 : E3) (R + 1)) ?_
    intro y hy
    have h : ∀ i, b (y i) ≠ 0 := by
      intro i h0
      apply hy
      fin_cases i <;> simp_all [χ]
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg (by linarith)]
    intro i
    have := b.support_eq ▸ (Function.mem_support.mpr (h i))
    exact (mem_ball_zero_iff.mp this).le
  let g : E3 → ℝ := fun y => χ y * f y
  have hg : ContDiff ℝ 2 g := hχ.mul hf2
  have hgs : HasCompactSupport g := hχs.mul_right
  have hgrad : ∀ y, ξ y ⬝ᵥ A y - ξ y ⬝ᵥ A' y = curl A y ⬝ᵥ grad g y := by
    intro y
    rw [hcurl y, ← dotProduct_sub]
    by_cases hy : y ∈ tsupport ξ
    · have heq : g =ᶠ[nhds y] f := by
        filter_upwards [Metric.isOpen_ball.mem_nhds (hR hy)] with w hw
        simp only [g]
        rw [hχ1 w hw, one_mul]
      congr 1
      ext i
      simp only [grad]
      rw [heq.fderiv_eq, (hf y).fderiv, hL]
      simp [B, e]
    · rw [image_eq_zero_of_notMem_tsupport hy]; simp
  have hξc : Continuous ξ := by
    have : ξ = curl A := funext fun y => (hcurl y).symm
    rw [this, show curl A = _ from funext fun y => curl_eq_classical (hAd y)]
    have hD : ∀ j k, Continuous fun y => fderiv ℝ A y (e j) k := fun j k =>
      (continuous_apply k).comp
        ((hA.continuous_fderiv one_ne_zero).clm_apply continuous_const)
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact (hD 1 2).sub (hD 2 1)
    · exact (hD 2 0).sub (hD 0 2)
    · exact (hD 0 1).sub (hD 1 0)
  have hint : ∀ C : E3 → E3, Continuous C → Integrable fun y => ξ y ⬝ᵥ C y := by
    intro C hC
    refine (Continuous.dotProduct hξc hC).integrable_of_hasCompactSupport ?_
    refine hξ.mono fun y hy h0 => hy ?_
    simp only [h0, zero_dotProduct]
  rw [← sub_eq_zero]
  unfold helicity
  rw [← integral_sub (hint A hA.continuous) (hint A' hA'.continuous)]
  simp_rw [hgrad]
  exact integral_curl_dot_grad hA hg hgs

end QOU.FluidDynamics.KhesinHelicityR3
