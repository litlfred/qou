import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMem
import QOU.Transcendental.MassTheory.KohnoAssemblyGL
import BraidKnotOctonion.BlockSites

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The monodromy of the strands of one block is the monodromy on `(ℂ^d)^{⊗(k+1)}`, acting on that block

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `inner_eq`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m k : ℕ}

/-- **The monodromy of the strands of block `a` is the monodromy on `W`, acting on block `a`.** -/
theorem inner_eq (c κ : ℂ) (a : Fin (m + 1)) (β : BraidGroup k) :
    ((kzBraidRepOf (innerRes_fourT (permResid_pairFourT (blockPermRep ℂ d m k) c) a) κ
      (innerRes_equivariant (permResid_equivariant (blockPermRep ℂ d m k) c) a) β : (MatN d (len m k))ˣ) :
        MatN d (len m k)) = onBlock d m k a ((kzBraidRep permRepN κ c β : (MatN d k)ˣ) : MatN d k) := by
  refine kzBraidRepOf_map (onBlock d m k a) (onBlock (R := ℂ) d m k a).toLinearMap.continuous_of_finiteDimensional
    (fun s t => ?_) (fun τ => ?_) (kzResidue_fourT _ c) _ (permResid_equivariant _ c) _ κ β
  · change (permRepN (finProdFinEquiv.permCongr (Equiv.swap (a, s) (a, t))) : MatN d (len m k)) - algebraMap ℂ _ c =
      onBlock d m k a (permRepN (Equiv.swap s t) - algebraMap ℂ _ c)
    rw [map_sub, onBlock_perm, AlgHom.commutes, innerPermAt_swap]
    rfl
  · rw [onBlock_perm]
    exact congrArg permRepN (Equiv.ext fun x => by
      change finProdFinEquiv (finProdFinEquiv.symm (innerPermAt a τ (finProdFinEquiv (finProdFinEquiv.symm x)))) = _
      rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply])

end KZHolonomy.Cabling
