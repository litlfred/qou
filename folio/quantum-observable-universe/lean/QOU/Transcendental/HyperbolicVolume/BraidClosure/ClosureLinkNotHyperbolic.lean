import QOU.Transcendental.HyperbolicVolume.BraidClosure.ClosureLinkNotHyperbolicCover

/-!
# Closures of braid words that are not hyperbolic: `closureLink_not_hyperbolic`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.BraidClosure`.

Archimedean step: T3 `closureLink_not_hyperbolic`
-/

set_option autoImplicit false

open Set Metric
open QOU.FluidDynamics QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot
open _root_.MathlibExt _root_.MathlibExt.SphereChart

namespace QOU.HyperbolicVolume

/-- **The closure of a braid word that uses each generator at most once is not hyperbolic.** The word may have any signs
and any order. -/
theorem closureLink_not_hyperbolic {k : ℕ} (w : BraidWord (k + 1))
    (h : ∀ i, (w.map BraidCrossing.gen).count i ≤ 1) :
    ¬ IsHyperbolicOfFiniteVolume ((linkInSphere (closureLink w))ᶜ : Set HyperbolicVolume.S3) := by
  by_cases hm : ∃ j, (w.map BraidCrossing.gen).count j = 0
  · obtain ⟨j, hj⟩ := hm
    rintro ⟨q, hq, -⟩
    exact closureLink_not_hyperbolicCover w (j := j)
      (fun c hc e => List.count_eq_zero.1 hj (e ▸ List.mem_map_of_mem hc)) q hq
  · push_neg at hm
    exact (isUnknot_of_deltaEquiv (deltaEquiv_unknot_of_each_once w fun i => by
      have := h i; have := hm i; omega)).not_hyperbolic

end QOU.HyperbolicVolume
