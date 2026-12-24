import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Congr
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Defs

/-!
# Additive functions of paths: `eq_of_convex`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathHom`.

Archimedean step: T2 `eq_of_convex`

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

namespace PathHom

variable {U A : Type*} [TopologicalSpace U] [AddCommGroup A] (F : PathHom U A)

/-- Two paths in a convex subset with the same ends. -/
lemma eq_of_convex {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {U : Set V} (F : PathHom U A) {C : Set V} (hC : Convex ℝ C) (hU : C ⊆ U)
    {x y : U} (γ γ' : Path x y) (h : ∀ t, (γ t : V) ∈ C) (h' : ∀ t, (γ' t : V) ∈ C) : F.val γ = F.val γ' := by
  have hx : (x : V) ∈ C := by simpa using h 0
  have hy : (y : V) ∈ C := by simpa using h 1
  haveI : ContractibleSpace C := hC.contractibleSpace ⟨_, hx⟩
  let j : C → U := fun z => ⟨z, hU z.2⟩
  have cj : Continuous j := continuous_subtype_val.subtype_mk _
  let l : ∀ δ : Path x y, (∀ t, (δ t : V) ∈ C) → Path (⟨x, hx⟩ : C) ⟨y, hy⟩ := fun δ hδ =>
    ⟨⟨fun t => ⟨δ t, hδ t⟩, (continuous_subtype_val.comp δ.continuous).subtype_mk _⟩, Subtype.ext (by simp), Subtype.ext (by simp)⟩
  have e : ∀ δ hδ, F.val δ = (F.pullHom cj).val (l δ hδ) := fun δ hδ => F.congr fun t => rfl
  rw [e γ h, e γ' h']
  exact (F.pullHom cj).htp (SimplyConnectedSpace.paths_homotopic _ _)

end PathHom

end QOU.TripleLinking
