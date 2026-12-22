import QOU.Transcendental.MathlibExt.SiegelVolume
import Mathlib.Analysis.InnerProductSpace.GramSchmidtOrtho
import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.MeasureTheory.Constructions.BorelSpace.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Haar.Unique

/-!
# Haar measure of a Siegel set in `SL_n(ℝ)`
-/

open MeasureTheory Finset Module
open LinearMap (BilinForm)
open scoped ENNReal Pointwise

namespace LatticeReduction

variable {n : ℕ}

/-! ## Frames as endomorphisms -/

/-- The standard basis. -/
noncomputable abbrev stdB (n : ℕ) : OrthonormalBasis (Fin n) ℝ (EuclideanSpace ℝ (Fin n)) :=
  EuclideanSpace.basisFun (Fin n) ℝ

/-- The endomorphism that takes the standard basis to a given frame. -/
noncomputable def frameMap (n : ℕ) : (Fin n → EuclideanSpace ℝ (Fin n)) ≃L[ℝ]
    (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)) :=
  (((stdB n).toBasis.constr ℝ).trans LinearMap.toContinuousLinearMap).toContinuousLinearEquiv

theorem frameMap_std (b : Fin n → EuclideanSpace ℝ (Fin n)) (i : Fin n) :
    frameMap n b (stdB n i) = b i := by
  have := (stdB n).toBasis.constr_basis ℝ b i
  rwa [OrthonormalBasis.coe_toBasis] at this

theorem frameMap_comp (g : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n))
    (b : Fin n → EuclideanSpace ℝ (Fin n)) : frameMap n (fun i => g (b i)) = g ∘L frameMap n b := by
  refine ContinuousLinearMap.coe_injective ((stdB n).toBasis.ext fun i => ?_)
  simp only [OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe,
    ContinuousLinearMap.comp_apply, frameMap_std]

theorem frameMap_symm_apply (g : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)) :
    (frameMap n).symm g = fun i => g (stdB n i) := by
  rw [ContinuousLinearEquiv.symm_apply_eq]
  refine ContinuousLinearMap.coe_injective ((stdB n).toBasis.ext fun i => ?_)
  simp only [OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe, frameMap_std]

theorem det_frameMap (b : Fin n → EuclideanSpace ℝ (Fin n)) :
    (frameMap n b).det = (stdB n).toBasis.det b := by
  have h := (stdB n).toBasis.det_comp (frameMap n b : _ →ₗ[ℝ] _) (stdB n).toBasis
  rw [Basis.det_self, mul_one] at h
  rw [ContinuousLinearMap.det, ← h]
  congr 1
  funext i
  simp only [Function.comp_apply, OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe,
    frameMap_std]

theorem linearIndependent_of_det {b : Fin n → EuclideanSpace ℝ (Fin n)}
    (h : (frameMap n b).det ≠ 0) : LinearIndependent ℝ b := by
  have h1 : LinearMap.ker (frameMap n b).toLinearMap = ⊥ := by
    by_contra hk
    exact h (LinearMap.det_eq_zero_iff_ker_ne_bot.mpr hk)
  have h2 := (stdB n).toBasis.linearIndependent.map' (frameMap n b).toLinearMap h1
  convert h2 using 1
  funext i
  simp only [Function.comp_apply, OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe,
    frameMap_std]

theorem orth_eq_gramSchmidt {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {b : Fin n → E} (hb : LinearIndependent ℝ b) (i : Fin n) :
    orth (ip E) b i = InnerProductSpace.gramSchmidt ℝ b i := by
  refine orth_unique (fun i j => inner ℝ (InnerProductSpace.gramSchmidt ℝ b j) (b i) /
    ‖InnerProductSpace.gramSchmidt ℝ b j‖ ^ 2) (fun i => ?_)
    (fun i j h => InnerProductSpace.gramSchmidt_orthogonal ℝ b h) (fun i => ?_) i
  · conv_lhs => rw [InnerProductSpace.gramSchmidt_def'' ℝ b i]
    rw [← Finset.sum_filter]
    congr 1
    refine Finset.sum_congr (by ext; simp) fun _ _ => rfl
  · exact (inner_self_ne_zero (𝕜 := ℝ)).mpr (InnerProductSpace.gramSchmidt_ne_zero i hb)

/-- The product of the torus coordinates of a frame is the square of its determinant. -/
theorem prod_sqLen {b : Fin n → EuclideanSpace ℝ (Fin n)} (hb : LinearIndependent ℝ b) :
    ∏ i, sqLen (ip _) b i = (frameMap n b).det ^ 2 := by
  have hf : finrank ℝ (EuclideanSpace ℝ (Fin n)) = Fintype.card (Fin n) := by simp
  set β := InnerProductSpace.gramSchmidtOrthonormalBasis hf b
  have h1 : (stdB n).toBasis.det b = (stdB n).toBasis.det β * β.toBasis.det b := by
    have := (stdB n).toBasis.det.eq_smul_basis_det β.toBasis
    conv_lhs => rw [this]
    simp [smul_eq_mul]
  have h2 : (stdB n).toBasis.det β ^ 2 = 1 := by
    rcases (stdB n).det_to_matrix_orthonormalBasis_real β with h | h <;> rw [h] <;> norm_num
  have h3 : β.toBasis.det b = ∏ i, inner ℝ (β i) (b i) :=
    InnerProductSpace.gramSchmidtOrthonormalBasis_det hf b
  rw [det_frameMap, h1, mul_pow, h2, one_mul, h3, ← Finset.prod_pow]
  refine Finset.prod_congr rfl fun i _ => ?_
  have hd := sqLen_pos posDef_ip hb i
  have h4 : sqLen (ip _) b i = ‖orth (ip _) b i‖ ^ 2 :=
    real_inner_self_eq_norm_sq (orth (ip _) b i)
  have h5 : ‖orth (ip _) b i‖ ≠ 0 := fun h => by rw [h4, h] at hd; norm_num at hd
  have h6 : β i = ‖orth (ip _) b i‖⁻¹ • orth (ip _) b i := by
    have h7 : InnerProductSpace.gramSchmidtNormed ℝ b i =
        ‖orth (ip _) b i‖⁻¹ • orth (ip _) b i := by
      rw [orth_eq_gramSchmidt hb]; rfl
    rw [← h7]
    refine InnerProductSpace.gramSchmidtOrthonormalBasis_apply hf ?_
    rw [h7]
    exact smul_ne_zero (inv_ne_zero h5) (norm_ne_zero_iff.mp h5)
  have h8 : (inner ℝ (orth (ip _) b i) (b i) : ℝ) = sqLen (ip _) b i :=
    apply_orth_self posDef_ip b i
  rw [h6, real_inner_smul_left, h8, h4]
  field_simp

/-! ## The group `SL_n(ℝ)` -/

/-- `SL_n(ℝ)`, as the group of invertible endomorphisms of determinant one. -/
noncomputable def SLR (n : ℕ) :
    Subgroup (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n))ˣ where
  carrier := {g | (g : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)).det = 1}
  one_mem' := LinearMap.det_id
  mul_mem' {g h} hg hh := by
    change LinearMap.det _ = 1 at hg hh
    change LinearMap.det _ = 1
    rw [Units.val_mul]
    refine (LinearMap.det_comp _ _).trans ?_
    rw [hg, hh, one_mul]
  inv_mem' {g} hg := by
    change LinearMap.det _ = 1 at hg
    change LinearMap.det _ = 1
    have h := LinearMap.det_comp ((g⁻¹ : _ˣ) : EuclideanSpace ℝ (Fin n) →L[ℝ] _).toLinearMap
      (g : EuclideanSpace ℝ (Fin n) →L[ℝ] _).toLinearMap
    rw [hg, mul_one] at h
    rw [← h, ← ContinuousLinearMap.coe_comp, ← ContinuousLinearMap.mul_def, Units.inv_mul]
    exact LinearMap.det_id

/-- The underlying endomorphism. -/
def SLR.toEnd (g : SLR n) : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n) :=
  ((g : (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n))ˣ) : _)

theorem SLR.toEnd_mul (g h : SLR n) : SLR.toEnd (g * h) = SLR.toEnd g * SLR.toEnd h := rfl

theorem SLR.det_toEnd (g : SLR n) : (SLR.toEnd g).det = 1 := g.2

theorem SLR.isClosedEmbedding_toEnd : Topology.IsClosedEmbedding (SLR.toEnd (n := n)) := by
  refine ⟨Units.isOpenEmbedding_val.isEmbedding.comp Topology.IsEmbedding.subtypeVal, ?_⟩
  have : Set.range (SLR.toEnd (n := n)) = {g | g.det = 1} := by
    ext g
    refine ⟨fun ⟨h, e⟩ => e ▸ SLR.det_toEnd h, fun hg => ?_⟩
    have h0 : g.det ≠ 0 := by rw [show g.det = 1 from hg]; exact one_ne_zero
    exact ⟨⟨(ContinuousLinearEquiv.unitsEquiv ℝ _).symm (g.toContinuousLinearEquivOfDetNeZero h0),
      hg⟩, rfl⟩
  rw [this]
  exact isClosed_eq ContinuousLinearMap.continuous_det continuous_const

instance : LocallyCompactSpace (SLR n) :=
  haveI : ProperSpace (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)) :=
    FiniteDimensional.proper_real _
  SLR.isClosedEmbedding_toEnd.locallyCompactSpace

instance : SecondCountableTopology (SLR n) :=
  haveI : ProperSpace (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n)) :=
    FiniteDimensional.proper_real _
  SLR.isClosedEmbedding_toEnd.isEmbedding.secondCountableTopology

end LatticeReduction
