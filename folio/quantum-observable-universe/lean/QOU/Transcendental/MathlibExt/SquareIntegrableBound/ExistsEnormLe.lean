import QOU.Transcendental.MathlibExt.ConeMeasure
import QOU.Transcendental.MathlibExt.HaarUnits
import QOU.Transcendental.MathlibExt.SquareIntegrableClass

/-!
# The class of a form bounds its integrals over compact subsets of the cone, step 1 of 3: `exists_enorm_le`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableBound`.

Archimedean step: T3 `SquareIntegrableForms.exists_enorm_le`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
  HomogeneousRepresentation
open scoped Topology ContDiff ENNReal NNReal

section Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- **A form is bounded by its components in a moving frame**, uniformly on compact sets of the
group. -/
theorem exists_enorm_le {β : Type*} [Fintype β] (b : Module.Basis β ℝ (Herm A)) {C : Set Aˣ}
    (hC : IsCompact C) : ∃ M : ℝ≥0, ∀ (ζ : Herm A → Herm A [⋀^Fin n]→L[ℝ] E), ∀ g ∈ C,
      ‖ζ (square g)‖ₑ ≤ M * ∑ x : Fin n → β, ‖translate ζ (fun i => b (x i)) (g : A)‖ₑ := by
  let c (i : β) : Herm A →L[ℝ] ℝ := LinearMap.toContinuousLinearMap (b.coord i)
  let N (g : Aˣ) : ℝ≥0 := ∑ x : Fin n → β, ∏ i, ‖(c (x i)).comp
    (sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) : Herm A →L[ℝ] Herm A)‖₊
  have hN : Continuous N := by
    have h₁ : ContDiff ℝ ∞ fun g : A => sandwich g (star g) :=
      contDiffOn_univ.1 (contDiffOn_sandwich contDiffOn_id
          (starL' ℝ : A ≃L[ℝ] A).contDiff.contDiffOn)
    have h₂ : Continuous fun g : Aˣ => (sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) : Herm A →L[ℝ] Herm
        A) :=
      h₁.continuous.comp (Units.continuous_val.comp continuous_inv)
    exact continuous_finset_sum _ fun x _ => continuous_finset_prod _ fun i _ =>
      (continuous_const.clm_comp h₂).nnnorm
  obtain ⟨M, hM⟩ := (hC.image hN).bddAbove
  refine ⟨M, fun ζ g hg => ?_⟩
  let T : MultilinearMap ℝ (fun _ : Fin n => Herm A) E :=
    ((ζ (square g)).toAlternatingMap.compLinearMap
      (sandwich (g : A) (star (g : A)) : Herm A →L[ℝ] Herm A).toLinearMap).toMultilinearMap
  let S : Herm A →L[ℝ] Herm A := sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A))
  have h₁ (v : Fin n → Herm A) : ζ (square g) v =
      ∑ x : Fin n → β, (∏ i, c (x i) (S (v i))) • translate ζ (fun i => b (x i)) (g : A) := by
    have h₂ : ζ (square g) v = T fun i => S (v i) := by
      refine congrArg (ζ (square g)) (funext fun i => ?_)
      have h₃ := sandwich_inv_sandwich g⁻¹ (v i)
      rw [inv_inv] at h₃
      exact h₃.symm
    rw [h₂, ← MultilinearValues.ext_values b T, MultilinearValues.ext_apply]
    rfl
  have h₂ : ‖ζ (square g)‖ ≤ ∑ x : Fin n → β,
      (∏ i, ‖(c (x i)).comp S‖) * ‖translate ζ (fun i => b (x i)) (g : A)‖ := by
    refine ContinuousAlternatingMap.opNorm_le_bound _ (by positivity) fun v => ?_
    rw [h₁, Finset.sum_mul]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun x _ => ?_)
    rw [norm_smul, norm_prod, mul_right_comm, ← Finset.prod_mul_distrib]
    exact mul_le_mul_of_nonneg_right (Finset.prod_le_prod (fun i _ => norm_nonneg _) fun i _ =>
      ((c (x i)).comp S).le_opNorm (v i)) (norm_nonneg _)
  have h₃ : ‖ζ (square g)‖₊ ≤ ∑ x : Fin n → β, M * ‖translate ζ (fun i => b (x i)) (g : A)‖₊ := by
    refine (show ‖ζ (square g)‖₊ ≤ ∑ x : Fin n → β, (∏ i, ‖(c (x i)).comp S‖₊) *
      ‖translate ζ (fun i => b (x i)) (g : A)‖₊ from
        NNReal.coe_le_coe.1 (by push_cast; exact h₂)).trans
        (Finset.sum_le_sum fun x hx => mul_le_mul_right' ?_ _)
    exact (Finset.single_le_sum (f := fun x : Fin n → β => ∏ i, ‖(c (x i)).comp S‖₊)
      (fun _ _ => zero_le _) hx).trans (hM (mem_image_of_mem N hg))
  rw [← Finset.mul_sum] at h₃
  simp only [enorm_eq_nnnorm]
  exact_mod_cast h₃

end Pointwise

end MathlibExt.SquareIntegrableForms
