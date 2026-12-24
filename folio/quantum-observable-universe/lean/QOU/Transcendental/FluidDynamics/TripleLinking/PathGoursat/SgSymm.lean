import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.SgEq
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.SgZero

/-!
# Goursat's argument for additive functions of paths: `sg_symm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `sg_symm`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

lemma sg_symm (a b : U) : F.sg b a = -F.sg a b := by
  by_cases h : segment ℝ (a : V) b ⊆ U
  · have h' : segment ℝ (b : V) a ⊆ U := by rwa [segment_symm]
    rw [sg_eq h, sg_eq h', ← F.symm]
    refine F.congr fun t => Subtype.ext ?_
    show AffineMap.lineMap (b : V) (a : V) (t : ℝ) = AffineMap.lineMap (a : V) (b : V) (1 - (t : ℝ))
    rw [AffineMap.lineMap_apply_one_sub]
  · have h' : ¬ segment ℝ (b : V) a ⊆ U := by rwa [segment_symm]
    rw [sg_zero h, sg_zero h', neg_zero]

end PathHom

end QOU.TripleLinking
