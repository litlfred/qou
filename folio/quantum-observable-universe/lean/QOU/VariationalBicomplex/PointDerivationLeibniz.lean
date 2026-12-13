import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Associator
import QOU.VariationalBicomplex.CoactionBicommutant
import QOU.VariationalBicomplex.HelmholtzFromComplement
import QOU.MathlibExt.Comodule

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

variable {K A M N : Type*} [CommRing K] [Ring A] [Bialgebra K A]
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

/-- A comodule map between two comodules commutes with the action of every functional. -/
theorem comodule_hom_comm_actBy (δM : M →ₗ[K] A ⊗[K] M) (δN : N →ₗ[K] A ⊗[K] N)
    (φ : A →ₗ[K] K) (f : M →ₗ[K] N) (hf : δN ∘ₗ f = (LinearMap.lTensor A f) ∘ₗ δM) :
    f ∘ₗ actBy δM φ = actBy δN φ ∘ₗ f := by
  apply LinearMap.ext; intro m
  have h := LinearMap.congr_fun hf m
  simp only [LinearMap.comp_apply] at h
  simp only [actBy, LinearMap.comp_apply, h]
  induction δM m using TensorProduct.induction_on with
  | zero => simp
  | add t₁ t₂ h₁ h₂ => simp only [map_add, h₁, h₂]
  | tmul a m => simp

section EndAction

variable {L : Type*} [LieRing L] [LieAlgebra K L]

/-- **The infinitesimal action on `L` determines the one on `End(L)`.** If the
coaction on `End(L)` makes evaluation `End(L) ⊗ L → L` a comodule map, and a
tangent vector `x` at the counit acts on `L` as `ad y`, then it acts on `End(L)`
as the commutator `[ad y, -]`. This discharges premise (a) on `End(L)` from
premise (a) on `L`. -/
theorem actBy_end_eq_adActL (δL : L →ₗ[K] A ⊗[K] L)
    (δE : (L →ₗ[K] L) →ₗ[K] A ⊗[K] (L →ₗ[K] L)) (x : A →ₗ[K] K) (y : L)
    (hx : ∀ a b, x (a * b) = Coalgebra.counit a * x b + x a * Coalgebra.counit b)
    (hL : actBy δL Coalgebra.counit = LinearMap.id)
    (hE : actBy δE Coalgebra.counit = LinearMap.id)
    (hev : δL ∘ₗ TensorProduct.lift LinearMap.id =
      (LinearMap.lTensor A (TensorProduct.lift LinearMap.id)) ∘ₗ tensorCoaction δE δL)
    (hy : ∀ l, actBy δL x l = ⁅y, l⁆) (w : L →ₗ[K] L) :
    actBy δE x w = adActL y w := by
  apply LinearMap.ext; intro l
  have h := LinearMap.congr_fun (comodule_hom_comm_actBy (tensorCoaction δE δL) δL x
    (TensorProduct.lift LinearMap.id) hev) (w ⊗ₜ l)
  rw [actBy_tensorCoaction δE δL x hx hE hL] at h
  simp only [LinearMap.comp_apply, LinearMap.add_apply, TensorProduct.map_tmul,
    LinearMap.id_apply, map_add, TensorProduct.lift.tmul, hy] at h
  show actBy δE x w l = ⁅y, w l⁆ - w ⁅y, l⁆
  rw [← h]; abel

end EndAction

/-! ### The same statements for comodules (`QOU.MathlibExt.Comodule`) -/

section Classes

open QOU.MathlibExt

/-- **A tangent vector at the counit acts as a derivation on a tensor product of
comodules.** For `x` in the tangent Lie algebra `tangentLie K A`, the action on
`M ⊗ N` is `x_M ⊗ id + id ⊗ x_N`. -/
theorem Comodule.act_tensor_of_mem_tangentLie [Comodule K A M] [Comodule K A N]
    {x : ConvDual K A} (hx : x ∈ tangentLie K A) :
    Comodule.act (M := M ⊗[K] N) x =
      TensorProduct.map (Comodule.act x) LinearMap.id +
        TensorProduct.map LinearMap.id (Comodule.act x) :=
  actBy_tensorCoaction (Comodule.coact (K := K) (A := A)) (Comodule.coact (K := K) (A := A))
    (ConvDual.toLinearMap x) hx (Comodule.counit_coact) (Comodule.counit_coact)

variable {L : Type*} [LieRing L] [LieAlgebra K L]

/-- **Premise (a) on `End(L)` from premise (a) on `L`, for comodules.** If
evaluation `End(L) ⊗ L → L` is a comodule map and the tangent vector `x` acts on
`L` as `ad y`, then `x` acts on `End(L)` as `[ad y, -]`. -/
theorem Comodule.act_end_eq_adActL [Comodule K A L] [Comodule K A (L →ₗ[K] L)]
    (hev : Comodule.IsHom (K := K) (A := A) (TensorProduct.lift (LinearMap.id :
      (L →ₗ[K] L) →ₗ[K] L →ₗ[K] L)))
    {x : ConvDual K A} (hx : x ∈ tangentLie K A) (y : L)
    (hy : ∀ l, Comodule.act (M := L) x l = ⁅y, l⁆) (w : L →ₗ[K] L) :
    Comodule.act x w = adActL y w :=
  actBy_end_eq_adActL (Comodule.coact (K := K) (A := A)) (Comodule.coact (K := K) (A := A))
    (ConvDual.toLinearMap x) y hx Comodule.counit_coact Comodule.counit_coact hev hy w

end Classes

end QOU.VariationalBicomplex
