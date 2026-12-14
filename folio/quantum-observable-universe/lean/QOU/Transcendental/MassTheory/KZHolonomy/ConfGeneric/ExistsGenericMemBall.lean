import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric.TieSubNeTop

/-!
# `ConfGeneric`, step 5 of 9: `exists_generic_mem_ball`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConfGeneric.lean`.

Archimedean step: T3 exists_generic_mem_ball
-/

set_option autoImplicit false
namespace KZHolonomy

open Set Complex MeasureTheory Metric

variable {m : ℕ}
theorem exists_generic_mem_ball (x : Fin (m + 1) → ℂ) {r : ℝ} (hr : 0 < r) :
    ∃ y ∈ ball x r, Generic y := by
  obtain ⟨y, hy, hK⟩ := exists_avoid_submodules tieSub tieSub_ne_top isOpen_ball
    ⟨x, mem_ball_self hr⟩
  refine ⟨y, hy, fun q h => hK q ?_⟩
  exact Submodule.mem_inf.2 ⟨LinearMap.mem_ker.2 h.1, LinearMap.mem_ker.2 h.2⟩

end KZHolonomy
