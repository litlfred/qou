import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostMonodromy

/-!
# Jimbo's braidings with trivial strands satisfy the braid relations

*Proof.* They are conjugate to a monodromy representation (`ghost_kz_conj`). ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `exists_gBraid_rep`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands General

attribute [local instance] matNNormedRing matNNormedAlgebra

/-- Jimbo's braidings with trivial strands satisfy the braid relations. -/
theorem exists_gBraid_rep {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (d L : ℕ) :
    ∃ ρ : BraidGroup L →* (Module.End ℂ (Tensor ℂ (d + 1) (L + 1)))ˣ,
      ∀ i, (ρ (σ i) : Module.End ℂ (Tensor ℂ (d + 1) (L + 1))) = gBraid (shiftC (⅟2 : ℂ) κ) (qC κ) (qC κ)⁻¹ i := by
  choose V hV using fun r => exists_isKZJimbo hκ (⅟2 : ℂ) d r
  obtain ⟨W, hW, -, -⟩ := ghost_kz_conj V hV L
  refine ⟨(MulAut.conj W).toMonoidHom.comp ((Units.map (endOf ℂ (d + 1) (L + 1) : _ →* _)).comp (ghostKZ d L (⅟2 : ℂ) κ)),
    fun i => ?_⟩
  change (W * endOf ℂ (d + 1) (L + 1) (ghostKZ d L (⅟2 : ℂ) κ (σ i) : (MatN (d + 1) L)ˣ) * ↑W⁻¹) = _
  rw [hW, Units.mul_inv_cancel_right]

end KZHolonomy.Cabling
