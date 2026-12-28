import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.ConeTerm
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

/-!
# A projective change of the parameter of an edge

Archimedean step: T3 integral_theta_reparam
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set

/-- The projective change of the parameter of an edge with the weights `u`, `v`. -/
noncomputable def edgeProj (u v t : ℝ) : ℝ := v * t / (u * (1 - t) + v * t)

/-- **The integral of `½ (f dg - g df)`** does not change under a projective change of the parameter. -/
theorem integral_theta_reparam {u v : ℝ} (hu : 0 < u) (hv : 0 < v) : (∀ t ∈ Icc (0 : ℝ) 1, 0 < u * (1 - t) + v * t ∧ edgeProj u v t ∈ Icc (0 : ℝ) 1) ∧
    ∀ {f g f' g' : ℝ → ℂ} {W : Set ℝ}, IsOpen W → Icc 0 1 ⊆ W → ContDiffOn ℝ 1 f W → ContDiffOn ℝ 1 g W →
      (∀ t ∈ Icc (0 : ℝ) 1, f' t = f (edgeProj u v t)) → (∀ t ∈ Icc (0 : ℝ) 1, g' t = g (edgeProj u v t)) →
      ∫ t in (0 : ℝ)..1, theta f' g' t = ∫ t in (0 : ℝ)..1, theta f g t := by
  let D : ℝ → ℝ := fun t => u * (1 - t) + v * t
  have hD : ∀ t ∈ Icc (0 : ℝ) 1, 0 < D t := fun t ht => by
    rcases ht.1.lt_or_eq with h | h
    · have := mul_pos hv h
      have := mul_nonneg hu.le (sub_nonneg.2 ht.2)
      show 0 < u * (1 - t) + v * t; linarith
    · rw [← h]; simpa [D] using hu
  let τ : ℝ → ℝ := edgeProj u v
  let τ' : ℝ → ℝ := fun t => u * v / D t ^ 2
  have hτm : ∀ t ∈ Icc (0 : ℝ) 1, τ t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨div_nonneg (mul_nonneg hv.le ht.1) (hD t ht).le, by
      show v * t / D t ≤ 1
      rw [div_le_one (hD t ht)]; show v * t ≤ u * (1 - t) + v * t
      linarith [mul_nonneg hu.le (sub_nonneg.2 ht.2)]⟩
  refine ⟨fun t ht => ⟨hD t ht, hτm t ht⟩, fun {f g f' g' W} hW hS hf hg ef eg => ?_⟩
  have hτ : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt τ (τ' t) t := fun t ht => by
    have h := (hD t ht).ne'
    have a1 : HasDerivAt D (u * (0 - 1) + v * 1) t :=
      (((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).const_mul u).add ((hasDerivAt_id t).const_mul v)
    refine (((hasDerivAt_id t).const_mul v).div a1 h).congr_deriv ?_
    simp only [τ', id]
    congr 1
    simp only [D]; ring
  have hDc : Continuous D := by fun_prop
  have hτc : ContinuousOn τ' (Icc 0 1) := continuousOn_const.div (hDc.pow 2).continuousOn fun t ht => (pow_pos (hD t ht) 2).ne'
  have hd : ∀ {k : ℝ → ℂ}, ContDiffOn ℝ 1 k W → ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt k (deriv k t) t :=
    fun hk t ht => ((hk.contDiffAt (hW.mem_nhds (hS ht))).differentiableAt (by simp)).hasDerivAt
  have hdc : ∀ {k : ℝ → ℂ}, ContDiffOn ℝ 1 k W → ContinuousOn (deriv k) (Icc 0 1) := fun hk => (hk.continuousOn_deriv_of_isOpen hW le_rfl).mono hS
  let G : ℝ → ℂ := theta f g
  have hG : ContinuousOn G (Icc 0 1) :=
    (((hf.continuousOn.mono hS).mul (hdc hg)).sub ((hg.continuousOn.mono hS).mul (hdc hf))).div_const 2
  have e1 : ∀ t ∈ Ioo (0 : ℝ) 1, theta f' g' t = τ' t • G (τ t) := fun t ht => by
    have ht' := Ioo_subset_Icc_self ht
    have hev : ∀ {k k' : ℝ → ℂ}, (∀ t ∈ Icc (0 : ℝ) 1, k' t = k (τ t)) → k' =ᶠ[nhds t] fun t => k (τ t) := fun h =>
      Filter.eventually_of_mem (Icc_mem_nhds ht.1 ht.2) h
    have e2 : ∀ {k k' : ℝ → ℂ}, ContDiffOn ℝ 1 k W → (∀ t ∈ Icc (0 : ℝ) 1, k' t = k (τ t)) → deriv k' t = τ' t • deriv k (τ t) :=
      fun hk h => by rw [(hev h).deriv_eq]; exact ((hd hk _ (hτm t ht')).scomp t (hτ t ht')).deriv
    simp only [theta, G, e2 hf ef, e2 hg eg, ef t ht', eg t ht', Complex.real_smul]
    ring
  have e3 : ∫ t in (0 : ℝ)..1, τ' t • (G ∘ τ) t = ∫ t in τ 0..τ 1, G t :=
    intervalIntegral.integral_comp_smul_deriv' (by rwa [uIcc_of_le zero_le_one]) (by rwa [uIcc_of_le zero_le_one])
      (hG.mono (by rw [uIcc_of_le zero_le_one]; exact image_subset_iff.2 hτm))
  have t0 : τ 0 = 0 := by simp [τ, edgeProj]
  have t1 : τ 1 = 1 := by simp [τ, edgeProj, hv.ne']
  rw [t0, t1] at e3
  refine Eq.trans ?_ e3
  rw [intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_of_le zero_le_one, integral_Ioc_eq_integral_Ioo, integral_Ioc_eq_integral_Ioo]
  exact setIntegral_congr_fun measurableSet_Ioo e1

end QOU.HyperbolicVolume.Neumann
