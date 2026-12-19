import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportSymm
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 19 of 23: `transportQ_comp`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 transportQ_comp
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

theorem transportQ_comp {x y z : X} (p : Path.Homotopic.Quotient x y)
    (q : Path.Homotopic.Quotient y z) :
    C.transportQ (p.comp q) = C.transportQ p * C.transportQ q := by
  induction p using Quotient.inductionOn
  induction q using Quotient.inductionOn
  rw [← Path.Homotopic.comp_lift, transportQ_mk, transportQ_mk, transportQ_mk, transport_trans]

/-! ### Gauge between two cocycles with conjugate monodromy

Given two local cocycles `C₁, C₂` and `c : G` with `T₁(λ)⁻¹ · c · T₂(λ) = c` for every loop `λ`
at `x₀`, the element `T₁(γ)⁻¹ · c · T₂(γ)` depends only on the endpoint `y` of a path `γ` from
`x₀`.  This is the single-valued gauge between the two local systems. -/

section Gauge


variable (C₁ C₂ : LocalCocycle X G) (x₀ : X) (c : G)


/-- The gauge computed along a path from the base point. -/
noncomputable def gaugeAlong {y : X} (γ : Path x₀ y) : G :=
  (C₁.transport γ)⁻¹ * c * C₂.transport γ

/-- The monodromies of `C₁` and `C₂` at `x₀` are conjugate by `c`. -/
noncomputable def ConjMonodromy : Prop :=
  ∀ l : Path x₀ x₀, (C₁.transport l)⁻¹ * c * C₂.transport l = c

variable {C₁ C₂ x₀ c}


end Gauge
end LocalCocycle

end MathlibExt
