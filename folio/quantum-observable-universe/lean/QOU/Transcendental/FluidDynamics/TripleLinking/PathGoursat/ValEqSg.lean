import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.SegPMem
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.SgEq

/-!
# Goursat's argument for additive functions of paths: `val_eq_sg`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `val_eq_sg`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

/-- A path in a convex subset of `U` has the value of the segment. -/
lemma val_eq_sg {C : Set V} (hC : Convex ℝ C) (hU : C ⊆ U) {a b : U} (γ : Path a b) (h : ∀ t, (γ t : V) ∈ C) : F.val γ = F.sg a b := by
  have ha : (a : V) ∈ C := by simpa using h 0
  have hb : (b : V) ∈ C := by simpa using h 1
  have hs := hC.segment_subset ha hb
  rw [sg_eq (hs.trans hU)]
  exact F.eq_of_convex hC hU _ _ h fun t => hs (segP_mem _ t)

end PathHom

end QOU.TripleLinking
