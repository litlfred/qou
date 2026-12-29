import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Contraction

/-!
# QOU.CategoricalActionExists — the categorical action is the trace, basis-free

For a finitely generated free module `M` over a commutative ring `R`, the
coevaluation `coev_M ∈ M ⊗ M^∨` is the element that the canonical map
`M ⊗ M^∨ → End_R(M)`, `m ⊗ f ↦ (x ↦ f(x) m)`, sends to `id_M`. That map is a
bijection for finite free `M` (`dualTensorHomEquiv`), so `coev_M` is defined
without choosing a basis, and it is the only element with that image.

The categorical action of `Φ ∈ End_R(M)` is `ev ∘ swap ∘ (Φ ⊗ id) ∘ coev`; the
theorem `categorical_action_exists` shows it is the module trace of `Φ`. The
basis formula `coev_M = Σᵢ bᵢ ⊗ bᵢ^∨` is a lemma (`coev_eq_sum_basis`), for
every finite basis, so the earlier basis statement
(`categorical_action_exists_of_basis`) is a corollary.

## References

- [leitner2026] §2-quantum-observable-universes/categorical-action-exists
-/

namespace QOU.CategoricalActionExists

open TensorProduct

section Canonical

variable (R M : Type*) [CommRing R] [AddCommGroup M] [Module R M]
  [Module.Free R M] [Module.Finite R M]

/-- The coevaluation `coev_M ∈ M ⊗ M^∨`: the swap of the element of `M^∨ ⊗ M`
that `dualTensorHom` sends to `id_M`. No basis is chosen. -/
noncomputable def coev : M ⊗[R] Module.Dual R M :=
  TensorProduct.comm R (Module.Dual R M) M ((dualTensorHomEquiv R M M).symm LinearMap.id)

variable {R M}

/-- The categorical action `ev ∘ swap ∘ (Φ ⊗ id) ∘ coev`. -/
noncomputable def action (Φ : Module.End R M) : R :=
  contractLeft R M (TensorProduct.comm R M (Module.Dual R M)
    (TensorProduct.map Φ LinearMap.id (coev R M)))

/-- `coev_M` is sent to `id_M` by `m ⊗ f ↦ (x ↦ f(x) m)`. -/
theorem dualTensorHom_comm_coev :
    dualTensorHom R M M (TensorProduct.comm R M (Module.Dual R M) (coev R M)) =
      LinearMap.id := by
  have hcc : ∀ t : Module.Dual R M ⊗[R] M,
      TensorProduct.comm R M (Module.Dual R M) (TensorProduct.comm R (Module.Dual R M) M t) = t := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul f m => simp
    | add x y hx hy => simp only [map_add, hx, hy]
  rw [coev, hcc]
  exact (dualTensorHomEquiv R M M).apply_symm_apply LinearMap.id

/-- `coev_M` is the only element of `M ⊗ M^∨` sent to `id_M`. -/
theorem eq_coev_of_dualTensorHom (t : M ⊗[R] Module.Dual R M)
    (ht : dualTensorHom R M M (TensorProduct.comm R M (Module.Dual R M) t) = LinearMap.id) :
    t = coev R M := by
  apply (TensorProduct.comm R M (Module.Dual R M)).injective
  apply (dualTensorHomEquiv R M M).injective
  change dualTensorHom R M M _ = dualTensorHom R M M _
  rw [ht, dualTensorHom_comm_coev]

end Canonical

section Lemmas

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- Post-composing with `Φ` acts on the second tensor factor:
`dualTensorHom ((id ⊗ Φ) t) = Φ ∘ dualTensorHom t`. -/
theorem dualTensorHom_map_id (Φ : Module.End R M) (t : Module.Dual R M ⊗[R] M) :
    dualTensorHom R M M (TensorProduct.map LinearMap.id Φ t) =
      Φ ∘ₗ dualTensorHom R M M t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul f m =>
    ext x
    simp [dualTensorHom_apply]
  | add x y hx hy => simp [map_add, hx, hy, LinearMap.comp_add]

end Lemmas

section Theorem

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  [Module.Free R M] [Module.Finite R M]

/-- **Existence of the categorical action** (basis-free): for a finitely
generated free module `M` and every `Φ ∈ End_R(M)`, the composite
`ev ∘ swap ∘ (Φ ⊗ id) ∘ coev` is a scalar and equals the trace of `Φ`. -/
theorem categorical_action_exists (Φ : Module.End R M) :
    action Φ = LinearMap.trace R M Φ := by
  set c := (dualTensorHomEquiv R M M).symm LinearMap.id with hc
  have hswap : TensorProduct.comm R M (Module.Dual R M)
      (TensorProduct.map Φ LinearMap.id (coev R M)) = TensorProduct.map LinearMap.id Φ c := by
    rw [coev, ← hc]
    induction c using TensorProduct.induction_on with
    | zero => simp
    | tmul f m => simp
    | add x y hx hy => simp only [map_add, hx, hy]
  have hid : dualTensorHom R M M c = LinearMap.id :=
    (dualTensorHomEquiv R M M).apply_symm_apply LinearMap.id
  rw [action, hswap, ← LinearMap.trace_eq_contract_apply, dualTensorHom_map_id, hid,
    LinearMap.comp_id]

/-- The coevaluation in any finite basis `(bᵢ)` with dual basis `(bᵢ^∨)`:
`coev_M = Σᵢ bᵢ ⊗ bᵢ^∨`. -/
theorem coev_eq_sum_basis {ι : Type*} [Fintype ι] (b : Module.Basis ι R M) :
    coev R M = ∑ i, b i ⊗ₜ b.coord i := by
  symm
  apply eq_coev_of_dualTensorHom
  ext x
  simp only [map_sum, TensorProduct.comm_tmul, dualTensorHom_apply, LinearMap.coeFn_sum,
    Finset.sum_apply, LinearMap.id_apply, Module.Basis.coord_apply]
  exact b.sum_repr x

/-- The basis form of the statement: with `coev_M = Σᵢ bᵢ ⊗ bᵢ^∨` for a chosen
finite basis, the composite is the trace; in particular it does not depend on
the basis. -/
theorem categorical_action_exists_of_basis {ι : Type*} [Fintype ι]
    (b : Module.Basis ι R M) (Φ : Module.End R M) :
    contractLeft R M (TensorProduct.comm R M (Module.Dual R M)
      (TensorProduct.map Φ LinearMap.id (∑ i, b i ⊗ₜ b.coord i))) =
      LinearMap.trace R M Φ := by
  rw [← coev_eq_sum_basis b]
  exact categorical_action_exists Φ

/-- **Every item of `prop:categorical-action-exists`.** For a finitely generated free module `M`: (1) `m ⊗ f ↦ (x ↦ f(x) m)` is a bijection
from `M ⊗ M^∨` to the endomorphisms, and `coev_M` is the only element that it sends to the identity. (2) The composite
`ev ∘ swap ∘ (Φ ⊗ id) ∘ coev` is the trace of `Φ`. (3) In every finite basis `coev_M = Σᵢ bᵢ ⊗ bᵢ^∨`. -/
theorem categorical_action_every_item :
    ((∀ (m : M) (f : Module.Dual R M) (x : M), dualTensorHom R M M (TensorProduct.comm R M (Module.Dual R M) (m ⊗ₜ f)) x = f x • m) ∧
      Function.Bijective (fun t : M ⊗[R] Module.Dual R M => dualTensorHom R M M (TensorProduct.comm R M (Module.Dual R M) t)) ∧
      ∀ t : M ⊗[R] Module.Dual R M,
        dualTensorHom R M M (TensorProduct.comm R M (Module.Dual R M) t) = LinearMap.id ↔ t = coev R M) ∧
    (∀ Φ : Module.End R M, contractLeft R M (TensorProduct.comm R M (Module.Dual R M) (TensorProduct.map Φ LinearMap.id (coev R M)))
      = LinearMap.trace R M Φ) ∧
    ∀ {ι : Type*} [Fintype ι] (b : Module.Basis ι R M), coev R M = ∑ i, b i ⊗ₜ b.coord i :=
  ⟨⟨fun _ _ _ => rfl, (dualTensorHomEquiv R M M).bijective.comp (TensorProduct.comm R M (Module.Dual R M)).bijective,
      fun t => ⟨eq_coev_of_dualTensorHom t, fun h => h ▸ dualTensorHom_comm_coev⟩⟩,
    categorical_action_exists, fun b => coev_eq_sum_basis b⟩

end Theorem

end QOU.CategoricalActionExists
