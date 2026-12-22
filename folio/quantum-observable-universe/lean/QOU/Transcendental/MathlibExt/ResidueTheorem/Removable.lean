/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Removing finitely many singularities

Archimedean step: T3 `exists_entire`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.ResidueTheorem

open Filter Topology

/-- A function that is differentiable outside a finite set, and near each point of the set agrees
with an analytic function away from that point, agrees outside the set with an entire function. -/
theorem exists_entire (P : Finset ℂ) : ∀ F : ℂ → ℂ, (∀ z ∉ P, DifferentiableAt ℂ F z) →
    (∀ p ∈ P, ∃ g : ℂ → ℂ, AnalyticAt ℂ g p ∧ ∀ᶠ z in 𝓝[≠] p, F z = g z) →
    ∃ G : ℂ → ℂ, Differentiable ℂ G ∧ ∀ z ∉ P, F z = G z := by
  induction P using Finset.induction_on with
  | empty => exact fun F hF _ => ⟨F, fun z => hF z (by simp), fun _ _ => rfl⟩
  | insert p P hp ih =>
    intro F hF hg
    obtain ⟨g, hga, hge⟩ := hg p (Finset.mem_insert_self _ _)
    have hEq : Function.update F p (g p) =ᶠ[𝓝 p] g := by
      rw [eventually_nhdsWithin_iff] at hge
      filter_upwards [hge] with z hz
      by_cases h : z = p
      · rw [h, Function.update_self]
      · rw [Function.update_of_ne h, hz h]
    have hoff : ∀ q, q ≠ p → Function.update F p (g p) =ᶠ[𝓝 q] F := fun q hq => by
      filter_upwards [isOpen_ne.mem_nhds hq] with z hz using Function.update_of_ne hz _ _
    obtain ⟨G, hG, e⟩ := ih (Function.update F p (g p)) (fun z hz => by
        by_cases h : z = p
        · subst h; exact hga.differentiableAt.congr_of_eventuallyEq hEq
        · exact (hF z (by simp [h, hz])).congr_of_eventuallyEq (hoff z h))
      (fun q hq => by
        have hqp : q ≠ p := fun h => hp (h ▸ hq)
        obtain ⟨k, hk, hke⟩ := hg q (Finset.mem_insert_of_mem hq)
        exact ⟨k, hk, by
          filter_upwards [hke, (hoff q hqp).filter_mono nhdsWithin_le_nhds] with z h₁ h₂
          rw [h₂, h₁]⟩)
    refine ⟨G, hG, fun z hz => ?_⟩
    rw [Finset.mem_insert, not_or] at hz
    rw [← e z hz.2, Function.update_of_ne hz.1]

end QOU.MathlibExt.ResidueTheorem
