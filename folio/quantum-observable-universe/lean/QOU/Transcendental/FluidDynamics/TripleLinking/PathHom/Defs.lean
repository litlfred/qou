import Mathlib.Algebra.Group.Commutator
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic
import Mathlib.Topology.LocallyConstant.Basic

/-!
# Additive functions of paths: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathHom`.

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

/-- An additive function of paths that is invariant under homotopies with fixed ends. -/
structure PathHom (U A : Type*) [TopologicalSpace U] [AddCommGroup A] where
  val : ∀ {x y : U}, Path x y → A
  trans : ∀ {x y z : U} (γ : Path x y) (γ' : Path y z), val (γ.trans γ') = val γ + val γ'
  htp : ∀ {x y : U} {γ γ' : Path x y}, γ.Homotopic γ' → val γ = val γ'

end QOU.TripleLinking

open Set Topology

namespace QOU.TripleLinking

namespace PathHom

variable {U A : Type*} [TopologicalSpace U] [AddCommGroup A] (F : PathHom U A)

/-- The restriction along a continuous map. -/
def pullHom {C : Type*} [TopologicalSpace C] {f : C → U} (hf : Continuous f) : PathHom C A where
  val γ := F.val (γ.map hf)
  trans γ γ' := by rw [Path.map_trans, F.trans]
  htp h := F.htp (h.map ⟨f, hf⟩)

end PathHom

end QOU.TripleLinking
