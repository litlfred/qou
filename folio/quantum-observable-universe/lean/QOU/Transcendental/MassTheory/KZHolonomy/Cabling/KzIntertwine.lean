import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenFundOfMem
import QOU.Transcendental.MassTheory.KohnoAssemblyGL
import BraidKnotOctonion.GhostStrands

/-!
# An intertwiner of the residues intertwines the KZ monodromies

Let `Ω`, `Ω'` be residues on `(ℂ^D)^{⊗(m+1)}` and on `(ℂ^d)^{⊗(M+1)}`, and `L` a linear map with `L Ω_{ab} = Ω'_{ab} L` for
`a ≠ b`. If `P'(s_j) L = L' P(s_j)` for the transposition `s_j`, then `σ'_j L = L' σ_j` for the monodromies of the half-turn.

*Proof.* The pairs `(x, y)` with `L x = y L` form a closed subalgebra; it contains the pairs of residues, hence the pair of
transports (`genFundOf_mem`). ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987).

Archimedean step: T3 `kz_intertwine`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {D d m M : ℕ}

/-- **An intertwiner of the residues intertwines the monodromies.** -/
theorem kz_intertwine {Ω : Fin (m + 1) → Fin (m + 1) → MatN D m} {Ω' : Fin (m + 1) → Fin (m + 1) → MatN d M}
    {P : Equiv.Perm (Fin (m + 1)) →* MatN D m} {P' : Equiv.Perm (Fin (m + 1)) →* MatN d M} (hΩ : FourT Ω) (hΩ' : FourT Ω')
    (hE : Equivariant P Ω) (hE' : Equivariant P' Ω') {L L' : Tensor ℂ D (m + 1) →ₗ[ℂ] Tensor ℂ d (M + 1)}
    (h : ∀ a b, a ≠ b → L ∘ₗ endOf ℂ D (m + 1) (Ω a b) = endOf ℂ d (M + 1) (Ω' a b) ∘ₗ L) (κ : ℂ) (j : Fin m)
    (hP : endOf ℂ d (M + 1) (P' (adjSwap j)) ∘ₗ L = L' ∘ₗ endOf ℂ D (m + 1) (P (adjSwap j))) :
    endOf ℂ d (M + 1) (kzBraidRepOf hΩ' κ hE' (σ j) : (MatN d M)ˣ) ∘ₗ L =
      L' ∘ₗ endOf ℂ D (m + 1) (kzBraidRepOf hΩ κ hE (σ j) : (MatN D m)ˣ) := by
  let S : Subalgebra ℂ (MatN D m × MatN d M) :=
    { carrier := {x | L ∘ₗ endOf ℂ D (m + 1) x.1 = endOf ℂ d (M + 1) x.2 ∘ₗ L}
      mul_mem' := fun {x y} hx hy => by
        change L ∘ₗ endOf ℂ D (m + 1) (x.1 * y.1) = endOf ℂ d (M + 1) (x.2 * y.2) ∘ₗ L
        rw [map_mul, map_mul]
        change (L ∘ₗ endOf ℂ D (m + 1) x.1) ∘ₗ endOf ℂ D (m + 1) y.1 = endOf ℂ d (M + 1) x.2 ∘ₗ (endOf ℂ d (M + 1) y.2 ∘ₗ L)
        rw [hx, ← hy]; rfl
      add_mem' := fun {_ _} hx hy => by
        change L ∘ₗ endOf ℂ D (m + 1) (_ + _) = endOf ℂ d (M + 1) (_ + _) ∘ₗ L
        rw [map_add, map_add, LinearMap.comp_add, LinearMap.add_comp]; exact congrArg₂ _ hx hy
      algebraMap_mem' := fun c => by
        change L ∘ₗ endOf ℂ D (m + 1) (algebraMap ℂ _ c) = endOf ℂ d (M + 1) (algebraMap ℂ _ c) ∘ₗ L
        rw [AlgEquiv.commutes, AlgEquiv.commutes]
        exact LinearMap.ext fun x => map_smul L c x }
  have hJ : L ∘ₗ endOf ℂ D (m + 1) (genFundOf hΩ κ j 1) = endOf ℂ d (M + 1) (genFundOf hΩ' κ j 1) ∘ₗ L :=
    genFundOf_mem (S := S) (Submodule.closed_of_finiteDimensional (Subalgebra.toSubmodule S)) hΩ hΩ' h κ j
  rw [kzBraidRepOf_σ, kzBraidRepOf_σ, map_mul, map_mul]
  change endOf ℂ d (M + 1) (P' (adjSwap j)) ∘ₗ (endOf ℂ d (M + 1) (genFundOf hΩ' κ j 1) ∘ₗ L) = _
  rw [← hJ, ← LinearMap.comp_assoc, hP]; rfl

end KZHolonomy.Cabling
