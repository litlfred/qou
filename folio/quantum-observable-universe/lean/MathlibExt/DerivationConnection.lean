import Mathlib.RingTheory.Derivation.Basic
import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.LinearAlgebra.TensorProduct.Associator
import Mathlib.LinearAlgebra.Prod

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

/-!
# Metric compatibility of the prolonged connection (`cor:jet-prolongation-C`)

The algebraic core of the archimedean jet prolongation. Over the jet
splitting `J¹𝒮 ≅ 𝒮 ⊕ (T*M ⊗ 𝒮)` the prolonged covariant derivative is

  `∇' = ∇^A ⊕ (∇^g ⊗ 1 + 1 ⊗ ∇^A)`,

and the claim formalised here is that `∇'` preserves the metric
`g ⊕ (g_M⁻¹ ⊗ g)` whenever `∇^A` preserves `g` and `∇^g` preserves `g_M⁻¹`.

The setting is ring-first: `A` is a commutative `k`-algebra (the smooth
functions), `D : Derivation k A A` a derivation (differentiation along a
vector field `X`), and bundles are `A`-modules. A connection along `D` is an
additive map `∇` with the Leibniz rule `∇ (a • s) = a • ∇ s + D a • s`, and
`∇` is compatible with a bilinear form `g` when
`D (g s t) = g (∇ s) t + g s (∇ t)`. Quantifying over every `X` gives the
usual covariant statement; the proof is the same for each `X`.

Proved here:
* `DerivConnection.sum`, `DerivConnection.tensor`: the direct sum and the
  tensor product of connections are connections (Leibniz rule);
* `isCompatible_sum`, `isCompatible_tensor`: they are compatible with
  `g₁ ⊕ g₂` and `g₁ ⊗ g₂`;
* `jet_prolongation_metric`: the prolonged connection `∇'` is compatible
  with `g ⊕ (h ⊗ g)`.

Not formalised (narrative and citation, see the block): the jet splitting
itself, metric compatibility of `∇^A` and of the Levi-Civita connection, and
the correspondence between metric connections and connections on the bundle
of orthonormal frames [kobayashi1963].

LaTeX label: `cor:jet-prolongation-C`
-/

open TensorProduct

namespace MathlibExt.DerivationConnection

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

/-- A connection along the derivation `D` on the `A`-module `E`: an additive
endomorphism with the Leibniz rule `∇ (a • s) = a • ∇ s + D a • s`. -/
structure DerivConnection (D : Derivation k A A) (E : Type*) [AddCommGroup E]
    [Module A E] where
  /-- The covariant derivative. -/
  toAddHom : E →+ E
  /-- The Leibniz rule. -/
  leibniz : ∀ (a : A) (s : E), toAddHom (a • s) = a • toAddHom s + D a • s

namespace DerivConnection

variable {D : Derivation k A A}
variable {E F : Type*} [AddCommGroup E] [Module A E] [AddCommGroup F] [Module A F]

instance : CoeFun (DerivConnection D E) (fun _ => E → E) := ⟨fun c => c.toAddHom⟩

/-- `∇` is compatible with the bilinear form `g`:
`D (g s t) = g (∇ s) t + g s (∇ t)`. -/
def IsCompatible (c : DerivConnection D E) (g : LinearMap.BilinForm A E) : Prop :=
  ∀ s t : E, D (g s t) = g (c s) t + g s (c t)

/-- The direct-sum connection `∇₁ ⊕ ∇₂` on `E × F`. -/
def sum (c₁ : DerivConnection D E) (c₂ : DerivConnection D F) :
    DerivConnection D (E × F) where
  toAddHom := c₁.toAddHom.prodMap c₂.toAddHom
  leibniz a x := by
    ext
    · exact c₁.leibniz a x.1
    · exact c₂.leibniz a x.2

@[simp] lemma sum_apply (c₁ : DerivConnection D E) (c₂ : DerivConnection D F)
    (x : E × F) : sum c₁ c₂ x = (c₁ x.1, c₂ x.2) := rfl

/-- The biadditive map `(s, u) ↦ ∇₁ s ⊗ u + s ⊗ ∇₂ u`. -/
def tensorAux (c₁ : DerivConnection D E) (c₂ : DerivConnection D F) :
    E →+ F →+ E ⊗[A] F :=
  AddMonoidHom.mk' (fun s => AddMonoidHom.mk' (fun u => c₁ s ⊗ₜ u + s ⊗ₜ c₂ u)
      (fun u v => by
        show c₁ s ⊗ₜ (u + v) + s ⊗ₜ c₂.toAddHom (u + v) = _
        rw [map_add, tmul_add, tmul_add]; (try dsimp only); abel))
    (fun s t => by
      ext u
      show c₁.toAddHom (s + t) ⊗ₜ u + (s + t) ⊗ₜ c₂ u = _
      simp only [map_add, add_tmul, AddMonoidHom.add_apply, AddMonoidHom.mk'_apply]
      abel)

/-- `tensorAux` is `A`-balanced: the two Leibniz terms `D a` cancel across `⊗`. -/
lemma tensorAux_balanced (c₁ : DerivConnection D E) (c₂ : DerivConnection D F)
    (a : A) (s : E) (u : F) :
    tensorAux c₁ c₂ (a • s) u = tensorAux c₁ c₂ s (a • u) := by
  show c₁.toAddHom (a • s) ⊗ₜ u + (a • s) ⊗ₜ c₂ u
      = c₁ s ⊗ₜ (a • u) + s ⊗ₜ c₂.toAddHom (a • u)
  rw [c₁.leibniz, c₂.leibniz, add_tmul, tmul_add, smul_tmul, smul_tmul, smul_tmul]
  abel

/-- The tensor-product connection `∇₁ ⊗ 1 + 1 ⊗ ∇₂` on `E ⊗[A] F`. -/
def tensor (c₁ : DerivConnection D E) (c₂ : DerivConnection D F) :
    DerivConnection D (E ⊗[A] F) where
  toAddHom := liftAddHom (tensorAux c₁ c₂) (tensorAux_balanced c₁ c₂)
  leibniz a x := by
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul s u =>
      rw [smul_tmul', liftAddHom_tmul, liftAddHom_tmul]
      show c₁.toAddHom (a • s) ⊗ₜ u + (a • s) ⊗ₜ c₂ u
          = a • (c₁ s ⊗ₜ u + s ⊗ₜ c₂ u) + D a • s ⊗ₜ[A] u
      rw [c₁.leibniz, add_tmul, smul_add, smul_tmul', smul_tmul', smul_tmul']
      abel
    | add x y hx hy =>
      rw [smul_add, map_add, hx, hy, map_add, smul_add, smul_add]
      abel

@[simp] lemma tensor_tmul (c₁ : DerivConnection D E) (c₂ : DerivConnection D F)
    (s : E) (u : F) : tensor c₁ c₂ (s ⊗ₜ u) = c₁ s ⊗ₜ u + s ⊗ₜ c₂ u := rfl

end DerivConnection

open DerivConnection

variable {E F : Type*} [AddCommGroup E] [Module A E] [AddCommGroup F] [Module A F]

/-- The orthogonal sum `g₁ ⊕ g₂` on `E × F`:
`(g₁ ⊕ g₂) ((s, u), (t, v)) = g₁ s t + g₂ u v`. -/
def sumForm (g₁ : LinearMap.BilinForm A E) (g₂ : LinearMap.BilinForm A F) :
    LinearMap.BilinForm A (E × F) :=
  g₁.compl₁₂ (LinearMap.fst A E F) (LinearMap.fst A E F)
    + g₂.compl₁₂ (LinearMap.snd A E F) (LinearMap.snd A E F)

@[simp] lemma sumForm_apply (g₁ : LinearMap.BilinForm A E)
    (g₂ : LinearMap.BilinForm A F) (x y : E × F) :
    sumForm g₁ g₂ x y = g₁ x.1 y.1 + g₂ x.2 y.2 := rfl

/-- The tensor-product form `g₁ ⊗ g₂` on `E ⊗[A] F`:
`(g₁ ⊗ g₂) (s ⊗ u, t ⊗ v) = g₁ s t * g₂ u v`. -/
def tensorForm (g₁ : LinearMap.BilinForm A E) (g₂ : LinearMap.BilinForm A F) :
    LinearMap.BilinForm A (E ⊗[A] F) :=
  LinearMap.compr₂ ((homTensorHomMap A E F A A).comp (TensorProduct.map g₁ g₂))
    (TensorProduct.lid A A).toLinearMap

@[simp] lemma tensorForm_tmul (g₁ : LinearMap.BilinForm A E)
    (g₂ : LinearMap.BilinForm A F) (s t : E) (u v : F) :
    tensorForm g₁ g₂ (s ⊗ₜ u) (t ⊗ₜ v) = g₁ s t * g₂ u v := by
  simp [tensorForm, homTensorHomMap_apply, TensorProduct.map_tmul, smul_eq_mul]

variable {D : Derivation k A A}

/-- **Direct sums.** If `∇₁` preserves `g₁` and `∇₂` preserves `g₂`, then
`∇₁ ⊕ ∇₂` preserves `g₁ ⊕ g₂`. -/
theorem isCompatible_sum {c₁ : DerivConnection D E} {c₂ : DerivConnection D F}
    {g₁ : LinearMap.BilinForm A E} {g₂ : LinearMap.BilinForm A F}
    (h₁ : c₁.IsCompatible g₁) (h₂ : c₂.IsCompatible g₂) :
    (sum c₁ c₂).IsCompatible (sumForm g₁ g₂) := by
  intro x y
  simp only [sumForm_apply, sum_apply, map_add, h₁ x.1 y.1, h₂ x.2 y.2]
  abel

/-- **Tensor products.** If `∇₁` preserves `g₁` and `∇₂` preserves `g₂`, then
`∇₁ ⊗ 1 + 1 ⊗ ∇₂` preserves `g₁ ⊗ g₂`. On pure tensors this is the Leibniz
rule for `D` applied to the product `g₁ s t * g₂ u v`; additivity in both
arguments extends it to all of `E ⊗[A] F`. -/
theorem isCompatible_tensor {c₁ : DerivConnection D E} {c₂ : DerivConnection D F}
    {g₁ : LinearMap.BilinForm A E} {g₂ : LinearMap.BilinForm A F}
    (h₁ : c₁.IsCompatible g₁) (h₂ : c₂.IsCompatible g₂) :
    (tensor c₁ c₂).IsCompatible (tensorForm g₁ g₂) := by
  intro x y
  induction x using TensorProduct.induction_on with
  | zero => simp
  | add x x' hx hx' =>
    simp only [map_add, LinearMap.add_apply, hx, hx']
    abel
  | tmul s u =>
    induction y using TensorProduct.induction_on with
    | zero => simp
    | add y y' hy hy' =>
      simp only [map_add, hy, hy']
      abel
    | tmul t v =>
      simp only [tensor_tmul, map_add, LinearMap.add_apply,
        tensorForm_tmul, Derivation.leibniz,
        h₁ s t, h₂ u v, smul_eq_mul]
      ring

/-- **Metric compatibility of the prolonged connection `∇'` (`cor:jet-prolongation-C`).**
On `𝒮 ⊕ (T ⊗ 𝒮)` (with `T` standing for `T*M`), if `∇^A` preserves the fibre
metric `g` on `𝒮` and `∇^g` preserves the metric `h` on `T` (for `T*M`,
`h = g_M⁻¹`), then the prolonged connection
`∇' = ∇^A ⊕ (∇^g ⊗ 1 + 1 ⊗ ∇^A)` preserves `g ⊕ (h ⊗ g)`. -/
theorem jet_prolongation_metric {S T : Type*} [AddCommGroup S] [Module A S]
    [AddCommGroup T] [Module A T]
    {cA : DerivConnection D S} {cg : DerivConnection D T}
    {g : LinearMap.BilinForm A S} {h : LinearMap.BilinForm A T}
    (hA : cA.IsCompatible g) (hg : cg.IsCompatible h) :
    (sum cA (tensor cg cA)).IsCompatible (sumForm g (tensorForm h g)) :=
  isCompatible_sum hA (isCompatible_tensor hg hA)

end MathlibExt.DerivationConnection
