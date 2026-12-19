import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportRefl
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 18 of 23: `transport_symm`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 transport_symm
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

theorem transport_symm {x y : X} (γ : Path x y) : C.transport γ.symm = (C.transport γ)⁻¹ := by
  have h := C.transport_eq_of_homotopic ⟨Path.Homotopy.reflTransSymm γ⟩
  rw [transport_refl, transport_trans] at h
  exact eq_inv_of_mul_eq_one_right h.symm

end LocalCocycle

end MathlibExt
