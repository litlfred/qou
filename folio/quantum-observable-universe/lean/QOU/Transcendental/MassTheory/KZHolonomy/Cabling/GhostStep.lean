import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CornerTransport
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsPsiAtEqMul
import QOU.Transcendental.MassTheory.KohnoAssemblyGL
import BraidKnotOctonion.GhostArrays

/-!
# The KZ monodromy with trivial strands, on one set of real sites

On `U^{⊗(m+1)}`, `U = ℂ^d ⊕ ℂ`, consider the KZ equation with the residues `ghostRes`. On the part with real sites `ι`, the
monodromy `ghostKZ` of the half-turn `σ_j` is computed by the KZ transport on the real sites alone (`ghost_step`).

*Proof.* `corner_radialTransport` for the map `X ↦ inn ι ∘ X ∘ out ι`. ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `ghost_step`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands General

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m r : ℕ}

/-- The monodromy of the KZ equation with trivial strands. -/
noncomputable def ghostKZ (d m : ℕ) (c κ : ℂ) : BraidGroup m →* (MatN (d + 1) m)ˣ :=
  kzBraidRepOf (ghostRes_fourT c) κ (ghostRes_equivariant c)

/-- **The monodromy on the part with real sites `ι`** is computed by the transport on the real sites. -/
theorem ghost_step {B : Type*} [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B] [FiniteDimensional ℂ B]
    (g : B →ₐ[ℂ] Module.End ℂ (Tensor ℂ d r)) {Ω' : Fin r → Fin r → B} (hΩ' : FourT Ω')
    (c : ℂ) (hg : ∀ s t, g (Ω' s t) = permHom ℂ d r (Equiv.swap s t) - algebraMap ℂ _ c) (κ : ℂ) (ι : Fin r ↪ Fin (m + 1)) (hι : StrictMono ι)
    (j : Fin m) (φ : Tensor ℂ d r) :
    endOf ℂ (d + 1) (m + 1) (ghostKZ d m c κ (σ j) : (MatN (d + 1) m)ˣ)
        (inn ℂ ι (g (radialTransport (kzFormOf Ω' κ) (kzCenter r) (basePt 1 ∘ ι)) φ)) =
      permE ℂ (d + 1) (Equiv.swap j.castSucc j.succ)
        (inn ℂ ι (g (radialTransport (kzFormOf Ω' κ) (kzCenter r) (basePt (Equiv.swap j.castSucc j.succ) ∘ ι)) φ)) := by
  let E := endOf ℂ (d + 1) (m + 1)
  let f : B →ₗ[ℂ] MatN (d + 1) m := E.symm.toLinearMap ∘ₗ
    { toFun := fun X => inn ℂ ι ∘ₗ g X ∘ₗ out ℂ ι
      map_add' := fun X Y => by rw [map_add, LinearMap.add_comp, LinearMap.comp_add]
      map_smul' := fun c X => by rw [map_smul, LinearMap.smul_comp, LinearMap.comp_smul]; rfl }
  have hf : ∀ X ψ, E (f X) ψ = inn ℂ ι (g X (out ℂ ι ψ)) := fun X ψ => by
    change E (E.symm _) ψ = _
    rw [AlgEquiv.apply_symm_apply]; rfl
  have hfi : ∀ X ψ, E (f X) (inn ℂ ι ψ) = inn ℂ ι (g X ψ) := fun X ψ => by rw [hf, out_inn]
  have hmul : ∀ x y, f (x * y) = f x * f y := fun x y => E.injective (LinearMap.ext fun ψ => by
    rw [map_mul E, Module.End.mul_apply, hf, hf, hf, out_inn, map_mul]; rfl)
  have hf1 : ∀ ψ, E (f 1) ψ = inn ℂ ι (out ℂ ι ψ) := fun ψ => by rw [hf, map_one]; rfl
  have key := fun z hz => corner_radialTransport f (LinearMap.continuous_of_finiteDimensional f) hmul hι
    (ghostRes_fourT (d := d) (m := m) c) hΩ' (fun s t => E.injective (LinearMap.ext fun ψ => by
      rw [map_mul, Module.End.mul_apply, hf1, hf, endOf_ghostRes, sRes_inn, hg]))
    (fun a b hab => E.injective (LinearMap.ext fun ψ => by
      rw [map_mul, Module.End.mul_apply, hf1, endOf_ghostRes, map_zero]
      rcases hab with h | h
      · exact sRes_inn_left ι c (fun s hs => h ⟨s, hs⟩) b _
      · exact sRes_inn_right ι c (fun s hs => h ⟨s, hs⟩) a _)) κ (z := z) hz
  have hpsi : ∀ π ψ, E (psiOf permRepN (ghostRes d m c) κ π)
      (inn ℂ ι (g (radialTransport (kzFormOf Ω' κ) (kzCenter r) (kzCenter (m + 1) ∘ ι)) ψ)) =
      permE ℂ (d + 1) π (inn ℂ ι (g (radialTransport (kzFormOf Ω' κ) (kzCenter r) (basePt π ∘ ι)) ψ)) := fun π ψ => by
    rw [psiOf, map_mul, Module.End.mul_apply, endOf_perm, ← hfi, ← hfi, ← key _ (basePt_mem π), map_mul,
      Module.End.mul_apply]
  have h1 := hpsi 1 φ
  have hone : permE ℂ (d + 1) (1 : Equiv.Perm (Fin (m + 1))) = 1 := rfl
  rw [hone, Module.End.one_apply] at h1
  rw [← h1, ← hpsi, ← Module.End.mul_apply, ← map_mul]
  congr 2
  rw [ghostKZ, kzBraidRepOf_σ]
  have := gen_mul_psiOf (ghostRes_fourT (d := d) (m := m) c) κ (ghostRes_equivariant c) j 1 (by simp)
  rwa [mul_one] at this

end KZHolonomy.Cabling
