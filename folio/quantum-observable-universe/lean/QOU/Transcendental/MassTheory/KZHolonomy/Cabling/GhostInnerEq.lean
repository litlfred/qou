import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostStep
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMem

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The monodromy of the strands of one block, with trivial strands, is the monodromy `ghostKZ` acting on that block

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `ghost_inner_eq`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m k : ℕ} (c : ℂ)

/-- The monodromy of the strands of block `a` is the monodromy on `M`, acting on block `a`. -/
theorem ghost_inner_eq (κ : ℂ) (a : Fin (m + 1)) (β : BraidGroup k) :
    ((kzBraidRepOf (innerRes_fourT (pairRes_fourT (d := d) (m := m) (k := k) c) a) κ
      (innerRes_equivariant (pairRes_equivariant c) a) β : (MatN (d + 1) (len m k))ˣ) : MatN (d + 1) (len m k)) =
        onBlock (d + 1) m k a ((ghostKZ d k c κ β : (MatN (d + 1) k)ˣ) : MatN (d + 1) k) := by
  refine kzBraidRepOf_map (onBlock (d + 1) m k a) (onBlock (R := ℂ) (d + 1) m k a).toLinearMap.continuous_of_finiteDimensional
    (fun s t => ?_) (fun τ => ?_) (ghostRes_fourT c) _ (ghostRes_equivariant c) _ κ β
  · change (permRepN (finProdFinEquiv.permCongr (Equiv.swap (a, s) (a, t))) : MatN (d + 1) (len m k)) *
      (realN ℂ d _ (blockSites m k a s) * realN ℂ d _ (blockSites m k a t)) -
        c • (realN ℂ d _ (blockSites m k a s) * realN ℂ d _ (blockSites m k a t)) =
      onBlock (d + 1) m k a (permRepN (Equiv.swap s t) * (realN ℂ d k s * realN ℂ d k t) - c • (realN ℂ d k s * realN ℂ d k t))
    rw [map_sub, map_smul, map_mul, map_mul, onBlock_perm, onBlock_realN, onBlock_realN, innerPermAt_swap]
    rfl
  · rw [onBlock_perm]
    exact congrArg permRepN (Equiv.ext fun x => by
      change finProdFinEquiv (finProdFinEquiv.symm (innerPermAt a τ (finProdFinEquiv (finProdFinEquiv.symm x)))) = _
      rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply])

end KZHolonomy.Cabling
