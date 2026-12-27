import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates.PairEstFar

/-!
# Estimates under a change of charts: `exists_pair_estimates`

One step towards `cross_change`; see `ChangeEstimates.lean`.

Archimedean step: T2 exists_pair_estimates
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

section compact

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
  [NormedSpace ℝ W]

/-- **Taylor's estimate for the pairs of points of a compact set.** -/
theorem exists_pair_estimates {f : V → W} {K : Set V} (hK : IsCompact K)
    (h : ∀ x ∈ K, ContDiffAt ℝ 2 f x) : ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ K, ∀ y ∈ K, PairEst f C x y := by
  have h1 : ∃ C : ℝ, 0 ≤ C ∧ ∀ p ∈ K ×ˢ K, PairEst f C p.1 p.2 := by
    refine (hK.prod hK).induction_on (p := fun S => ∃ C : ℝ, 0 ≤ C ∧ ∀ p ∈ S, PairEst f C p.1 p.2)
      ⟨0, le_rfl, fun _ h => h.elim⟩ (fun S T hST ⟨C, h0, hC⟩ => ⟨C, h0, fun p hp => hC p (hST hp)⟩)
      (fun S T ⟨C, h0, hC⟩ ⟨D, h0', hD⟩ => ⟨C + D, by positivity, fun p hp => ?_⟩)
      fun ⟨x, y⟩ hp => ?_
    · rcases hp with hp | hp
      · exact (hC p hp).mono (by linarith)
      · exact (hD p hp).mono (by linarith)
    · have h2 : ∃ C : ℝ, ∀ᶠ p in 𝓝 (x, y), PairEst f C p.1 p.2 := by
        rcases eq_or_ne x y with rfl | hxy
        · exact pairEst_near (h x hp.1)
        · exact pairEst_far (h x hp.1) (h y hp.2) hxy
      obtain ⟨C, hC⟩ := h2
      exact ⟨_, mem_nhdsWithin_of_mem_nhds hC, |C|, abs_nonneg C, fun p hp =>
        PairEst.mono hp (le_abs_self C)⟩
  obtain ⟨C, h0, hC⟩ := h1
  exact ⟨C, h0, fun x hx y hy => hC (x, y) ⟨hx, hy⟩⟩

end compact

end MathlibExt.KhesinClosed
