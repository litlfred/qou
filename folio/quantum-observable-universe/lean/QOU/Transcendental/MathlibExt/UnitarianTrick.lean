import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Complex.Basic

/-!
# Invariant inner products for a compact group

A continuous representation of a compact group on `ℂ^ι` preserves an inner product: average the standard one over the
group. In an orthonormal basis of the averaged form the group acts by unitary maps. This applies to `SU(2)`: the pairs
`(a, b)` with `|a|² + |b|² = 1` form a compact set (second item).

Archimedean step: T3 `exists_unitary_basis`
-/

set_option autoImplicit false

open MeasureTheory

namespace MathlibExt.UnitarianTrick

/-- The space `ℂ^ι` without its usual norm. -/
def Plain (ι : Type*) := ι → ℂ

noncomputable instance (ι : Type*) : AddCommGroup (Plain ι) := inferInstanceAs (AddCommGroup (ι → ℂ))
noncomputable instance (ι : Type*) : Module ℂ (Plain ι) := inferInstanceAs (Module ℂ (ι → ℂ))
instance (ι : Type*) [Fintype ι] : FiniteDimensional ℂ (Plain ι) := inferInstanceAs (FiniteDimensional ℂ (ι → ℂ))

/-- **Every continuous representation of a compact group on `ℂ^ι` is unitary in a suitable basis.** -/
theorem exists_unitary_basis {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    {ι : Type*} [Fintype ι] (ρ : G →* Module.End ℂ (ι → ℂ)) (hρ : ∀ v, Continuous fun g => ρ g v) :
    (∃ P : (ι → ℂ) ≃ₗ[ℂ] (ι → ℂ), ∀ (g : G) (v w : ι → ℂ),
      ∑ i, star (P (ρ g v) i) * P (ρ g w) i = ∑ i, star (P v i) * P w i) ∧
    IsCompact {p : ℂ × ℂ | p.1 * star p.1 + p.2 * star p.2 = 1} := by
  constructor
  swap
  · refine Metric.isCompact_of_isClosed_isBounded (isClosed_eq (by fun_prop) continuous_const)
      ((Metric.isBounded_closedBall (x := (0 : ℂ × ℂ)) (r := 1)).subset fun p hp => ?_)
    have h : ‖p.1‖ ^ 2 + ‖p.2‖ ^ 2 = 1 := by
      have h1 : p.1 * star p.1 + p.2 * star p.2 = 1 := hp
      rw [Complex.star_def, Complex.mul_conj, Complex.mul_conj, Complex.normSq_eq_norm_sq,
        Complex.normSq_eq_norm_sq] at h1
      exact_mod_cast h1
    rw [mem_closedBall_zero_iff, Prod.norm_def]
    exact max_le (by nlinarith [norm_nonneg p.1, sq_nonneg ‖p.2‖]) (by nlinarith [norm_nonneg p.2, sq_nonneg ‖p.1‖])
  borelize G
  let μ : Measure G := Measure.haar
  let F : (ι → ℂ) → (ι → ℂ) → G → ℂ := fun v w g => ∑ i, star (ρ g⁻¹ v i) * ρ g⁻¹ w i
  have hc : ∀ v w, Continuous (F v w) := fun v w => continuous_finset_sum _ fun i _ =>
    (continuous_star.comp ((continuous_apply i).comp ((hρ v).comp continuous_inv))).mul
      ((continuous_apply i).comp ((hρ w).comp continuous_inv))
  have hi : ∀ v w, Integrable (F v w) μ := fun v w =>
    (hc v w).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hF : ∀ v g, F v v g = ((∑ i, Complex.normSq (ρ g⁻¹ v i) : ℝ) : ℂ) := fun v g => by
    rw [Complex.ofReal_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [Complex.star_def, Complex.normSq_eq_conj_mul_self]
  have hB : ∀ v, ∫ g, F v v g ∂μ = ((∫ g, ∑ i, Complex.normSq (ρ g⁻¹ v i) ∂μ : ℝ) : ℂ) := fun v => by
    
    refine Eq.trans (integral_congr_ae (Filter.Eventually.of_forall (hF v))) ?_
    exact integral_ofReal (𝕜 := ℂ)
  have h0 : ∀ v g, 0 ≤ ∑ i, Complex.normSq (ρ g⁻¹ v i) := fun v g => Finset.sum_nonneg fun i _ => Complex.normSq_nonneg _
  have hcr : ∀ v, Continuous fun g => ∑ i, Complex.normSq (ρ g⁻¹ v i) := fun v => continuous_finset_sum _ fun i _ =>
    Complex.continuous_normSq.comp ((continuous_apply i).comp ((hρ v).comp continuous_inv))
  let core : InnerProductSpace.Core ℂ (Plain ι) :=
    { inner := fun v w => ∫ g, F v w g ∂μ
      conj_inner_symm := fun v w => by
        rw [← integral_conj]
        refine integral_congr_ae (Filter.Eventually.of_forall fun g => ?_)
        simp [F, mul_comm]
      re_inner_nonneg := fun v => by
        erw [hB]; exact integral_nonneg (h0 v)
      add_left := fun u v w => by
        rw [← integral_add (hi u w) (hi v w)]
        refine integral_congr_ae (Filter.Eventually.of_forall fun g => ?_)
        have e : ρ g⁻¹ (u + v) = ρ g⁻¹ u + ρ g⁻¹ v := map_add _ _ _
        simp [F, e, add_mul, Finset.sum_add_distrib]
      smul_left := fun v w c => by
        rw [← integral_const_mul]
        refine integral_congr_ae (Filter.Eventually.of_forall fun g => ?_)
        have e : ρ g⁻¹ (c • v) = c • ρ g⁻¹ v := map_smul _ _ _
        simp [F, e, Finset.mul_sum, mul_assoc]
      definite := fun v h => by
        erw [hB] at h
        rw [Complex.ofReal_eq_zero] at h
        have h1 := (Continuous.ae_eq_iff_eq μ (hcr v) continuous_const).1 ((integral_eq_zero_iff_of_nonneg (h0 v)
          ((hcr v).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).1 h)
        have h2 := congrFun h1 1
        funext i
        have h3 := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => Complex.normSq_nonneg _).1 h2 i (Finset.mem_univ i)
        have h4 : ρ 1⁻¹ v i = 0 := Complex.normSq_eq_zero.1 h3
        rw [inv_one, map_one] at h4
        exact h4 }
  letI n1 : NormedAddCommGroup (Plain ι) := @InnerProductSpace.Core.toNormedAddCommGroup ℂ (Plain ι) _ _ _ core
  letI n2 : InnerProductSpace ℂ (Plain ι) := InnerProductSpace.ofCore core.toCore
  have hinner : ∀ v w : Plain ι, inner ℂ v w = ∫ g, F v w g ∂μ := fun _ _ => rfl
  let b : OrthonormalBasis ι ℂ (Plain ι) := (stdOrthonormalBasis ℂ (Plain ι)).reindex
    (Fintype.equivOfCardEq ((Fintype.card_fin _).trans (Module.finrank_fintype_fun_eq_card ℂ)))
  let P : Plain ι ≃ₗ[ℂ] (ι → ℂ) := b.toBasis.equivFun
  have hP : ∀ v w : Plain ι, ∑ i, star (P v i) * P w i = ∫ g, F v w g ∂μ := fun v w => by
    rw [← hinner, ← b.sum_inner_mul_inner v w]
    refine Finset.sum_congr rfl fun i _ => ?_
    have h : ∀ u : Plain ι, P u i = inner ℂ (b i) u := fun u => by
      change b.toBasis.equivFun u i = _
      rw [Module.Basis.equivFun_apply, b.coe_toBasis_repr_apply, b.repr_apply_apply]
    rw [h, h, Complex.star_def, inner_conj_symm]
  refine ⟨P, fun h v w => ?_⟩
  refine (hP _ _).trans (Eq.trans ?_ (hP _ _).symm)
  have : ∀ g, F (ρ h v) (ρ h w) g = F v w (h⁻¹ * g) := fun g => by
    have e : ∀ u, ρ g⁻¹ (ρ h u) = ρ (h⁻¹ * g)⁻¹ u := fun u => by
      rw [mul_inv_rev, inv_inv, map_mul]; rfl
    simp only [F, e]
  simp only [this]
  exact integral_mul_left_eq_self (F v w) h⁻¹

end MathlibExt.UnitarianTrick
