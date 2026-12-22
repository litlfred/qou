import QOU.Transcendental.Realisation.KestenNormRealisation.HalfLineNormEqTwo
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Real.Archimedean
import QOU.Core.LawvereCut
import QOU.FluidDynamics.KestenFusionGap

/-!
# `KestenNormRealisation`, step 3 of 3: `fusionNorm_le`

Split from `QOU.Transcendental.Realisation.KestenNormRealisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fusionNorm_le
-/

set_option autoImplicit false


namespace QOU.Transcendental.Realisation.KestenNormRealisation

open Finset QOU.Core.LawvereCut QOU.FluidDynamics.KestenFusionGap

section Real


/-- **Kesten's inequality half at the real place**: the supremum of the fusion Rayleigh
quotients over a finite set of simples is at most `d X`. -/
theorem fusionNorm_le {ι : Type*} (s : Finset ι) (N : ι → ι → ℝ) (d : ι → ℝ) (dX : ℝ)
    (hN : ∀ a b, 0 ≤ N a b) (hsym : ∀ a b, N a b = N b a) (hd : ∀ a, 0 < d a)
    (hsup : ∀ a ∈ s, ∑ b ∈ s, N a b * d b ≤ dX * d a)
    (hs : ∃ x : ι → ℝ, 0 < ∑ i ∈ s, x i ^ 2) :
    sSup {r | ∃ x : ι → ℝ, 0 < ∑ i ∈ s, x i ^ 2 ∧
        r = |∑ i ∈ s, ∑ j ∈ s, N i j * (x i * x j)| / ∑ i ∈ s, x i ^ 2} ≤ dX := by
  obtain ⟨x₀, hx₀⟩ := hs
  refine csSup_le ⟨_, x₀, hx₀, rfl⟩ fun r ⟨x, hp, hr⟩ => ?_
  rw [hr, div_le_iff₀ hp]
  exact fusionCut_upper_dX s N d dX hN hsym hd hsup x


end Real
end QOU.Transcendental.Realisation.KestenNormRealisation
