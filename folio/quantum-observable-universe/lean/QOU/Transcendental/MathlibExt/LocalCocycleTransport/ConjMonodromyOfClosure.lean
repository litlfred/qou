import QOU.Transcendental.MathlibExt.LocalCocycleTransport.GaugeAlongEq
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 21 of 23: `conjMonodromy_of_closure`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 conjMonodromy_of_closure
-/


namespace MathlibExt

open Topology Set unitInterval Bundle

namespace LocalCocycle

variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

section Gauge

variable (C₁ C₂ : LocalCocycle X G) (x₀ : X) (c : G)
variable {C₁ C₂ x₀ c}


/-- **Conjugacy on generators suffices.**  If the monodromies are conjugate by `c` on a set of
loop classes generating the fundamental group, they are conjugate on every loop. -/
theorem conjMonodromy_of_closure (S : Set (FundamentalGroup X x₀))
    (hS : ∀ g ∈ S, (C₁.transportQ g.toPath)⁻¹ * c * C₂.transportQ g.toPath = c)
    (hgen : Subgroup.closure S = ⊤) : ConjMonodromy C₁ C₂ x₀ c := by
  let K : Subgroup (FundamentalGroup X x₀) :=
    { carrier := {g | (C₁.transportQ g.toPath)⁻¹ * c * C₂.transportQ g.toPath = c}
      one_mem' := by
        show (C₁.transportQ ⟦Path.refl x₀⟧)⁻¹ * c * C₂.transportQ ⟦Path.refl x₀⟧ = c
        rw [transportQ_mk, transportQ_mk, transport_refl, transport_refl]
        simp
      mul_mem' := by
        intro g h hg hh
        show (C₁.transportQ (h.toPath.trans g.toPath))⁻¹ * c * C₂.transportQ (h.toPath.trans g.toPath) = c
        rw [C₁.transportQ_comp, C₂.transportQ_comp]
        simp only [Set.mem_setOf_eq] at hg hh
        calc (C₁.transportQ h.toPath * C₁.transportQ g.toPath)⁻¹ * c *
              (C₂.transportQ h.toPath * C₂.transportQ g.toPath)
            = (C₁.transportQ g.toPath)⁻¹ * ((C₁.transportQ h.toPath)⁻¹ * c * C₂.transportQ h.toPath) *
                C₂.transportQ g.toPath := by group
          _ = c := by rw [hh, hg]
      inv_mem' := by
        intro g hg
        have hid : g.toPath.trans g.toPath.symm = Quotient.mk _ (Path.refl x₀) :=
          CategoryTheory.Groupoid.comp_inv g.toArrow
        have e₁ := congrArg C₁.transportQ hid
        have e₂ := congrArg C₂.transportQ hid
        rw [C₁.transportQ_comp, transportQ_mk, transport_refl] at e₁
        rw [C₂.transportQ_comp, transportQ_mk, transport_refl] at e₂
        show (C₁.transportQ g.toPath.symm)⁻¹ * c * C₂.transportQ g.toPath.symm = c
        rw [eq_inv_of_mul_eq_one_right e₁, eq_inv_of_mul_eq_one_right e₂]
        simp only [Set.mem_setOf_eq] at hg
        conv_lhs => rw [← hg]
        group }
  have hK : Subgroup.closure S ≤ K := (Subgroup.closure_le K).mpr hS
  intro l
  let g : FundamentalGroup X x₀ :=
    FundamentalGroup.fromPath (Quotient.mk _ l)
  have hg : g ∈ K := hK (hgen ▸ Subgroup.mem_top g)
  exact hg

variable (C₁ C₂ x₀ c) in
/-- The single-valued gauge on a path-connected space. -/
noncomputable def gauge [PathConnectedSpace X] (y : X) : G :=
  gaugeAlong C₁ C₂ x₀ c (PathConnectedSpace.somePath x₀ y)


end Gauge
end LocalCocycle
end MathlibExt
