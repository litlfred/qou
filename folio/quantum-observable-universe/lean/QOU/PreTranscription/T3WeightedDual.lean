import MathlibExt.TwistedDual
import QOU.Core.FreeFinRigid
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import Mathlib.LinearAlgebra.Trace

/-!
# The trace of a weighted dual is the weighted trace

For a free module `V` of finite rank over a commutative ring and an automorphism `K`, the module
`V*` is a left dual of `V` with the evaluation `v ⊗ φ ↦ φ (K v)` (`weightedDual`).  The closed trace
of `f` for it is the weighted trace `Tr (K f)` (`closedTrace_weighted`).  By
`MathlibExt.InternalEndFrobenius.name_counit` this is the value of the counit of the Frobenius
algebra `V ⊗ V*` on the name of `f`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt.InternalEndFrobenius

universe w

namespace QOU.FreeFin

variable {R : Type w} [CommRing R] (V : FreeFinModuleCat R)

/-- The duality `V* ⊣ V` whose evaluation is `v ⊗ φ ↦ φ (K v)`. -/
@[reducible] noncomputable def weightedDual (K : V.obj ≃ₗ[R] V.obj) : ExactPairing (dual V) V :=
  letI := BraidedCategory.exactPairing_swap V (dual V)
  twist (dual V) ⟨fh K.toLinearMap, fh K.symm.toLinearMap,
    by rw [fh_comp, QOU.FreeFin.id_eq]; exact fh_inj (by ext; simp),
    by rw [fh_comp, QOU.FreeFin.id_eq]; exact fh_inj (by ext; simp)⟩

theorem weightedDual_evaluation (K : V.obj ≃ₗ[R] V.obj) (v : V.obj) (φ : Module.Dual R V.obj) :
    (letI := weightedDual V K; ε_ (dual V) V).hom (v ⊗ₜ[R] φ) = φ (K v) := rfl

/-- **The closed trace of the weighted duality is the weighted trace.** -/
theorem closedTrace_weighted (K : V.obj ≃ₗ[R] V.obj) (f : V.obj →ₗ[R] V.obj) :
    (letI := weightedDual V K; closedTrace (dual V) (fh f)) =
      LinearMap.trace R V.obj (K.toLinearMap ∘ₗ f) • 𝟙 _ := by
  letI := BraidedCategory.exactPairing_swap V (dual V)
  refine (closedTrace_twist (dual V) _ (fh f)).trans ?_
  ext
  change contractLeft R V.obj (TensorProduct.comm R _ _ (LinearMap.rTensor _
    (K.toLinearMap ∘ₗ f) (coevalFree V.obj 1))) = LinearMap.trace R V.obj _ • (1 : R)
  rw [coevalFree_one, map_sum, map_sum, map_sum,
    LinearMap.trace_eq_matrix_trace R (Module.Free.chooseBasis R V.obj), smul_eq_mul, mul_one]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [LinearMap.rTensor_tmul, TensorProduct.comm_tmul, contractLeft_apply]
  exact (LinearMap.toMatrix_apply _ _ _ _ _).symm

end QOU.FreeFin
