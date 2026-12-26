/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# Residues along horizontal lines

Archimedean step: T3 `exists_differentiableOn`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- Finitely many removable singularities in an open set can be removed. -/
theorem exists_differentiableOn {U : Set ℂ} (hU : IsOpen U) (P : Finset ℂ) : ∀ F : ℂ → ℂ,
    (∀ z ∈ U, z ∉ P → DifferentiableAt ℂ F z) →
    (∀ p ∈ P, ∃ g : ℂ → ℂ, AnalyticAt ℂ g p ∧ ∀ᶠ z in 𝓝[≠] p, F z = g z) →
    ∃ G : ℂ → ℂ, DifferentiableOn ℂ G U ∧ ∀ z ∉ P, F z = G z := by
  induction P using Finset.induction_on with
  | empty => exact fun F hF _ => ⟨F, fun z hz => (hF z hz (by simp)).differentiableWithinAt, fun _ _ => rfl⟩
  | insert p P hp ih =>
    intro F hF hg
    obtain ⟨g, hga, hge⟩ := hg p (Finset.mem_insert_self _ _)
    have hEq : Function.update F p (g p) =ᶠ[𝓝 p] g := by
      rw [eventually_nhdsWithin_iff] at hge
      filter_upwards [hge] with z hz
      by_cases h : z = p
      · subst h; simp
      · rw [Function.update_of_ne h, hz h]
    have hoff : ∀ z, z ≠ p → Function.update F p (g p) =ᶠ[𝓝 z] F := fun z hz => by
      filter_upwards [isOpen_compl_singleton.mem_nhds hz] with w hw
      exact Function.update_of_ne hw _ _
    obtain ⟨G, hG, hFG⟩ := ih (Function.update F p (g p)) (fun z hz hzP => by
      by_cases h : z = p
      · subst h; exact hEq.differentiableAt_iff.2 hga.differentiableAt
      · exact (hoff z h).differentiableAt_iff.2 (hF z hz (by simp [h, hzP]))) (fun q hq => by
      have hqp : q ≠ p := fun h => hp (h ▸ hq)
      obtain ⟨g', h1, h2⟩ := hg q (Finset.mem_insert_of_mem hq)
      refine ⟨g', h1, ?_⟩
      filter_upwards [h2, (hoff q hqp).filter_mono nhdsWithin_le_nhds] with z hz hz2
      rw [hz2, hz])
    refine ⟨G, hG, fun z hz => ?_⟩
    simp only [Finset.mem_insert, not_or] at hz
    rw [← hFG z hz.2, Function.update_of_ne hz.1]

end Complex.LineResidue
