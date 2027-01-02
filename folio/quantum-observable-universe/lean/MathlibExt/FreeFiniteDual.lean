import MathlibExt.TwistedDual
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import Mathlib.LinearAlgebra.Contraction
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.LinearAlgebra.Trace

/-!
# Duality of free modules of finite rank over a commutative ring

Mathlib builds the coevaluation `1 ↦ Σ bᵢ ⊗ bᵢ*` over a field, from `Basis.ofVectorSpace`.  For a
free module `V` of finite rank the same formula works over every commutative ring.

* `Module.coevalFree` and the two triangle identities.
* `ModuleCat.freeDual`: in `ModuleCat R` the module `V*` is a right dual of `V`.
* `ModuleCat.weightedDual`: for an automorphism `K` of `V`, the module `V*` is also a left dual of
  `V`, with the evaluation `v ⊗ φ ↦ φ (K v)`.
* `ModuleCat.closedTrace_weighted`: the closed trace of `f` for this duality is the weighted trace
  `Tr (K f)`.  By `MathlibExt.InternalEndFrobenius.name_counit` this is the value of the counit of
  the Frobenius algebra `V ⊗ V*` on the name of `f`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct

universe w

namespace Module

variable {R : Type w} [CommRing R]
variable (V : Type w) [AddCommGroup V] [Module R V] [Module.Free R V] [Module.Finite R V]

/-- Coevaluation over a commutative ring, for a free finite module. -/
noncomputable def coevalFree : R →ₗ[R] V ⊗[R] Module.Dual R V :=
  LinearMap.toSpanSingleton R _
    (∑ i, (Module.Free.chooseBasis R V) i ⊗ₜ[R] (Module.Free.chooseBasis R V).coord i)

theorem coevalFree_one : coevalFree V 1 =
    ∑ i, (Module.Free.chooseBasis R V) i ⊗ₜ[R] (Module.Free.chooseBasis R V).coord i := by
  simp [coevalFree]

theorem contractLeft_assoc_coevalFree :
    (contractLeft R V).rTensor _ ∘ₗ
        (TensorProduct.assoc R _ _ _).symm.toLinearMap ∘ₗ
          (coevalFree V).lTensor (Module.Dual R V) =
      (TensorProduct.lid R _).symm.toLinearMap ∘ₗ (TensorProduct.rid R _).toLinearMap := by
  apply TensorProduct.ext
  apply (Module.Free.chooseBasis R V).dualBasis.ext; intro j; apply LinearMap.ext_ring
  rw [LinearMap.compr₂ₛₗ_apply, LinearMap.compr₂ₛₗ_apply, TensorProduct.mk_apply]
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_toLinearMap]
  rw [rid_tmul, one_smul, lid_symm_apply]
  simp only [LinearMap.lTensor_tmul, coevalFree_one]
  rw [TensorProduct.tmul_sum, map_sum]; simp only [assoc_symm_tmul]
  rw [map_sum]; simp only [LinearMap.rTensor_tmul, contractLeft_apply]
  simp only [Basis.coe_dualBasis, Basis.coord_apply, Basis.repr_self_apply, TensorProduct.ite_tmul]
  rw [Finset.sum_ite_eq']; simp only [Finset.mem_univ, if_true]

theorem contractLeft_assoc_coevalFree' :
    (contractLeft R V).lTensor _ ∘ₗ
        (TensorProduct.assoc R _ _ _).toLinearMap ∘ₗ (coevalFree V).rTensor V =
      (TensorProduct.rid R _).symm.toLinearMap ∘ₗ (TensorProduct.lid R _).toLinearMap := by
  apply TensorProduct.ext
  apply LinearMap.ext_ring; apply (Module.Free.chooseBasis R V).ext; intro j
  rw [LinearMap.compr₂ₛₗ_apply, LinearMap.compr₂ₛₗ_apply, TensorProduct.mk_apply]
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_toLinearMap]
  rw [lid_tmul, one_smul, rid_symm_apply]
  simp only [LinearMap.rTensor_tmul, coevalFree_one]
  rw [TensorProduct.sum_tmul, map_sum]; simp only [assoc_tmul]
  rw [map_sum]; simp only [LinearMap.lTensor_tmul, contractLeft_apply]
  simp only [Basis.coord_apply, Basis.repr_self_apply, TensorProduct.tmul_ite]
  rw [Finset.sum_ite_eq]; simp only [Finset.mem_univ, if_true]

end Module

namespace ModuleCat

open Module MathlibExt.InternalEndFrobenius

variable {R : Type w} [CommRing R] (V : Type w) [AddCommGroup V] [Module R V] [Module.Free R V]
  [Module.Finite R V]

/-- For a free module `V` of finite rank, `V*` is a right dual of `V` in `ModuleCat R`. -/
noncomputable instance freeDual : ExactPairing (of R V) (of R (Module.Dual R V)) where
  coevaluation' := ofHom (coevalFree V)
  evaluation' := ofHom (contractLeft R V)
  coevaluation_evaluation' := by ext : 1; apply contractLeft_assoc_coevalFree V
  evaluation_coevaluation' := by ext : 1; apply contractLeft_assoc_coevalFree' V

variable {V}

/-- The duality `V* ⊣ V` whose evaluation is `v ⊗ φ ↦ φ (K v)`. -/
@[reducible] noncomputable def weightedDual (K : V ≃ₗ[R] V) :
    ExactPairing (of R (Module.Dual R V)) (of R V) :=
  letI := BraidedCategory.exactPairing_swap (of R V) (of R (Module.Dual R V))
  twist (of R (Module.Dual R V)) K.toModuleIso

theorem weightedDual_evaluation (K : V ≃ₗ[R] V) (v : V) (φ : Module.Dual R V) :
    (letI := weightedDual K; ε_ (of R (Module.Dual R V)) (of R V)).hom (v ⊗ₜ[R] φ) = φ (K v) := rfl

/-- **The closed trace of the weighted duality is the weighted trace.** -/
theorem closedTrace_weighted (K : V ≃ₗ[R] V) (f : V →ₗ[R] V) :
    (letI := weightedDual K; closedTrace (of R (Module.Dual R V)) (ofHom f)) =
      LinearMap.trace R V (K.toLinearMap ∘ₗ f) • 𝟙 _ := by
  letI := BraidedCategory.exactPairing_swap (of R V) (of R (Module.Dual R V))
  refine (closedTrace_twist (of R (Module.Dual R V)) _ (ofHom f)).trans ?_
  ext
  change contractLeft R V (TensorProduct.comm R _ _ (LinearMap.rTensor _
    (K.toLinearMap ∘ₗ f) (coevalFree V 1))) = LinearMap.trace R V _ • (1 : R)
  rw [coevalFree_one, map_sum, map_sum, map_sum,
    LinearMap.trace_eq_matrix_trace R (Module.Free.chooseBasis R V), smul_eq_mul, mul_one]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [LinearMap.rTensor_tmul, TensorProduct.comm_tmul, contractLeft_apply]
  exact (LinearMap.toMatrix_apply _ _ _ _ _).symm

end ModuleCat
