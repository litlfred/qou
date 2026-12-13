import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Associator
import QOU.VariationalBicomplex.CoactionBicommutant

/-!
# Tangent vectors at the counit act as derivations on tensor comodules

`h2_vanishes_of_weyl_coaction` takes the premise (a): each `ad x` on `End(L)`
is the action `(φ x ⊗ id) ∘ δ` of a functional on the aether. The ring-free core
(`RingFreeQuantumUniverse`) carries a Hopf object with a Haar integral but no
Lie algebra and no comodule `L`, so (a) cannot be derived from the core: it is
the definition of the Lie algebra of the aether as tangent vectors at the counit.

What can be proved is that (a) propagates along tensor products. A tangent
vector at the counit is a functional `x` with
`x (a * b) = ε a * x b + x a * ε b`. On the tensor coaction of two comodules it
acts as a derivation (`actBy_tensorCoaction`):
`x` acts on `M ⊗ N` as `x_M ⊗ id + id ⊗ x_N`. This is the step that turns an
infinitesimal action on `L` into the commutator action on tensor powers of `L`.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

open TensorProduct

variable {K A M N : Type*} [CommRing K] [CommRing A] [Bialgebra K A]
  [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]

/-- The tensor coaction `m ⊗ n ↦ Σ a b ⊗ (m' ⊗ n')` of two comodules. -/
noncomputable def tensorCoaction (δM : M →ₗ[K] A ⊗[K] M) (δN : N →ₗ[K] A ⊗[K] N) :
    M ⊗[K] N →ₗ[K] A ⊗[K] (M ⊗[K] N) :=
  (LinearMap.rTensor (M ⊗[K] N) (LinearMap.mul' K A)) ∘ₗ
    (TensorProduct.tensorTensorTensorComm K A M A N).toLinearMap ∘ₗ TensorProduct.map δM δN

/-- The identity behind `actBy_tensorCoaction`, on arbitrary tensors. -/
theorem leibniz_core (x : A →ₗ[K] K)
    (hx : ∀ a b, x (a * b) = Coalgebra.counit a * x b + x a * Coalgebra.counit b)
    (t : A ⊗[K] M) (s : A ⊗[K] N) :
    TensorProduct.lid K (M ⊗[K] N) (LinearMap.rTensor _ x
      (LinearMap.rTensor _ (LinearMap.mul' K A)
        (TensorProduct.tensorTensorTensorComm K A M A N (t ⊗ₜ s)))) =
      TensorProduct.lid K M (LinearMap.rTensor M x t) ⊗ₜ
          TensorProduct.lid K N (LinearMap.rTensor N Coalgebra.counit s) +
        TensorProduct.lid K M (LinearMap.rTensor M Coalgebra.counit t) ⊗ₜ
          TensorProduct.lid K N (LinearMap.rTensor N x s) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add t₁ t₂ h₁ h₂ =>
    simp only [TensorProduct.add_tmul, map_add, h₁, h₂]; abel
  | tmul a m =>
    induction s using TensorProduct.induction_on with
    | zero => simp
    | add s₁ s₂ h₁ h₂ =>
      simp only [TensorProduct.tmul_add, map_add, h₁, h₂]; abel
    | tmul b n =>
      simp only [TensorProduct.tensorTensorTensorComm_tmul, LinearMap.rTensor_tmul,
        LinearMap.mul'_apply, TensorProduct.lid_tmul, hx, add_smul, TensorProduct.smul_tmul_smul,
        mul_comm (Coalgebra.counit a : K) (x b)]
      abel

/-- **A tangent vector at the counit acts as a derivation on the tensor
comodule.** Given counital coactions on `M` and `N`, the functional `x`
acts on `M ⊗ N` as `x_M ⊗ id + id ⊗ x_N`. -/
theorem actBy_tensorCoaction (δM : M →ₗ[K] A ⊗[K] M) (δN : N →ₗ[K] A ⊗[K] N)
    (x : A →ₗ[K] K)
    (hx : ∀ a b, x (a * b) = Coalgebra.counit a * x b + x a * Coalgebra.counit b)
    (hM : actBy δM Coalgebra.counit = LinearMap.id)
    (hN : actBy δN Coalgebra.counit = LinearMap.id) :
    actBy (tensorCoaction δM δN) x =
      TensorProduct.map (actBy δM x) LinearMap.id + TensorProduct.map LinearMap.id (actBy δN x) := by
  apply TensorProduct.ext'
  intro m n
  have em : TensorProduct.lid K M (LinearMap.rTensor M Coalgebra.counit (δM m)) = m :=
    LinearMap.congr_fun hM m
  have en : TensorProduct.lid K N (LinearMap.rTensor N Coalgebra.counit (δN n)) = n :=
    LinearMap.congr_fun hN n
  have := leibniz_core x hx (δM m) (δN n)
  rw [em, en] at this
  simpa [actBy, tensorCoaction] using this

end QOU.VariationalBicomplex
