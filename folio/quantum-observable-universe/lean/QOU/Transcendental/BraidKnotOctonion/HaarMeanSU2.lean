import BraidKnotOctonion.UnitQuaternionSU2
import QOU.Transcendental.MathlibExt.UnitarianTrick
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.MeasureTheory.Function.LocallyIntegrable

/-!
# The Haar integral of `SU(2)` is an invariant mean on the coordinate algebra

On the unit quaternions the functions of the coordinate algebra are continuous, integration against the normalised Haar measure is an
invariant mean on them, and the pairing `∫ f g` is non-degenerate because `∫ conj f · f = ∫ |f|²` and Haar measure has full support.
Each `V(n)` is unitary in a suitable basis.

Archimedean step: T3 `haar_mean`
-/

set_option autoImplicit false

open MeasureTheory

namespace QOU.BraidKnot.SU2PeterWeyl

/-- **The Haar integral is an invariant mean, and it is faithful.** -/
theorem haar_mean [MeasurableSpace S3] [BorelSpace S3] (μ : Measure S3) [μ.IsHaarMeasure] [IsProbabilityMeasure μ] :
    Mean quat (fun f => ∫ p, f p ∂μ) ∧ (∀ f ∈ coord quat, Continuous f) ∧
      (∀ f ∈ coord quat, ∫ p, star (f p) * f p ∂μ = ((∫ p, ‖f p‖ ^ 2 ∂μ : ℝ) : ℂ)) ∧
      (∀ f ∈ coord quat, (∀ φ ∈ coord quat, ∫ p, φ p * f p ∂μ = 0) → f = 0) ∧
      ∃ P : ∀ n : ℕ, (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ), ∀ n, IsUnitaryForm quat n (P n) := by
  haveI : ProperSpace (Quaternion ℝ) := FiniteDimensional.proper ℝ _
  have hre : Continuous fun p : S3 => p.1.re := Quaternion.continuous_re.comp continuous_subtype_val
  have hi : Continuous fun p : S3 => p.1.imI := Quaternion.continuous_imI.comp continuous_subtype_val
  have hj : Continuous fun p : S3 => p.1.imJ := Quaternion.continuous_imJ.comp continuous_subtype_val
  have hk : Continuous fun p : S3 => p.1.imK := Quaternion.continuous_imK.comp continuous_subtype_val
  have ha : Continuous (al quat) := by
    have : al quat = fun p : S3 => (p.1.re : ℂ) + p.1.imI * Complex.I := by
      funext p; apply Complex.ext <;> simp [al, quat]
    rw [this]; fun_prop
  have hb : Continuous (be quat) := by
    have : be quat = fun p : S3 => (p.1.imJ : ℂ) + p.1.imK * Complex.I := by
      funext p; apply Complex.ext <;> simp [be, quat]
    rw [this]; fun_prop
  have hc : ∀ f ∈ coord quat, Continuous f := fun f hf => by
    induction hf using Algebra.adjoin_induction with
    | mem x hx =>
      rcases hx with rfl | rfl | rfl | rfl
      · exact ha
      · exact hb
      · exact continuous_star.comp ha
      · exact continuous_star.comp hb
    | algebraMap r => exact continuous_const
    | add x y _ _ hx hy => exact hx.add hy
    | mul x y _ _ hx hy => exact hx.mul hy
  have hint : ∀ f ∈ coord quat, Integrable f μ := fun f hf =>
    (hc f hf).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hsq : ∀ f ∈ coord quat, ∫ p, star (f p) * f p ∂μ = ((∫ p, ‖f p‖ ^ 2 ∂μ : ℝ) : ℂ) := fun f _ => by
    refine Eq.trans (integral_congr_ae (Filter.Eventually.of_forall fun p => ?_)) (integral_ofReal (𝕜 := ℂ))
    change star (f p) * f p = ((‖f p‖ ^ 2 : ℝ) : ℂ)
    rw [Complex.star_def, ← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq]
  refine ⟨⟨fun f hf g hg => integral_add (hint f hf) (hint g hg), fun c f _ => integral_const_mul c f, by simp,
    fun g f _ => integral_mul_left_eq_self f g⟩, hc, hsq, fun f hf h => ?_, ?_⟩
  · have h1 := h (star f) (star_mem quat hf)
    have h2 := (hsq f hf).symm.trans h1
    rw [Complex.ofReal_eq_zero] at h2
    have h3 : Continuous fun p => ‖f p‖ ^ 2 := (hc f hf).norm.pow 2
    have h4 := (Continuous.ae_eq_iff_eq μ h3 continuous_const).1 ((integral_eq_zero_iff_of_nonneg (fun p => sq_nonneg ‖f p‖)
      (h3.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).1 h2)
    funext p
    have h5 : ‖f p‖ ^ 2 = 0 := congrFun h4 p
    simpa using h5
  · choose P hP using fun n : ℕ => (MathlibExt.UnitarianTrick.exists_unitary_basis ((SL2.repV n).comp quat) fun v =>
      continuous_pi fun i => hc _ (fil_le quat n (repV_mem quat quat_mem n v i))).1
    exact ⟨P, hP⟩

end QOU.BraidKnot.SU2PeterWeyl
