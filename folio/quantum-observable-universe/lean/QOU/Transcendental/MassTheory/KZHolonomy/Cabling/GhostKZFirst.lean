import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostMonodromy

/-!
# On the first `r+1` strands, the monodromy with trivial strands is the monodromy on `(ℂ^d)^{⊗(r+1)}`

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `ghostKZ_first`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m k : ℕ} (c : ℂ)

/-- On the first `r+1` strands, the monodromy on `M` is the monodromy on `(ℂ^d)^{⊗(r+1)}`. -/
theorem ghostKZ_first {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) {r : ℕ} (h : r ≤ k) (i : Fin r)
    (φ : Tensor ℂ d (r + 1)) :
    endOf ℂ (d + 1) (k + 1) (ghostKZ d k c κ (σ (Fin.castLE h i)) : (MatN (d + 1) k)ˣ) (inn ℂ (firstSites h) φ) =
      inn ℂ (firstSites h) (endOf ℂ d (r + 1) (kzBraidRep permRepN κ c (σ i) : (MatN d r)ˣ) φ) := by
  choose V hV using fun r => exists_isKZJimbo hκ c d r
  obtain ⟨W, hW, -, hW', -⟩ := ghost_kz_conj V hV k
  have hinj : Function.Injective (W : Module.End ℂ (Tensor ℂ (d + 1) (k + 1))) := fun x y hxy => by
    have := congrArg ((W⁻¹ : (Module.End ℂ (Tensor ℂ (d + 1) (k + 1)))ˣ) : Module.End ℂ (Tensor ℂ (d + 1) (k + 1))) hxy
    rwa [← Module.End.mul_apply, ← Module.End.mul_apply, Units.inv_mul] at this
  refine hinj ?_
  have h1 := LinearMap.congr_fun (hW (Fin.castLE h i)) (inn ℂ (firstSites h) φ)
  rw [Module.End.mul_apply, Module.End.mul_apply, hW'] at h1
  rw [h1, hW', gBraid_inn_real (firstSites h) _ _ _ (i := i) rfl rfl, braidEnd, ← map_smul,
    ← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul, ← map_mul, hV r i]

end KZHolonomy.Cabling
