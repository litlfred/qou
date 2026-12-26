import QOU.Transcendental.BraidKnotOctonion.PLPerturb.EventuallyDeltaEquiv
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.EventuallyReachesPolyOf

/-!
# `PLPerturb`, step 4 of 5: `eventually_deltaEquiv_realizes`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPerturb` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_deltaEquiv_realizes
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink

variable {L₀ : PolygonalLink ℝ E} {N : Fin L₀.k → ℕ}
variable {X : Type*} [TopologicalSpace X] {x₀ : X}


/-- **Local form with a fixed index type.** -/
theorem eventually_deltaEquiv_realizes {k : ℕ} {N : Fin k → ℕ}
    (V : X → (i : Fin k) → Fin (N i + 3) → E) (hV : ∀ i, Continuous fun x => V x i)
    {L₀ : PolygonalLink ℝ E} (h₀ : Realizes (V x₀) L₀) :
    ∀ᶠ x in 𝓝 x₀, ∀ L, Realizes (V x) L → DeltaEquiv L₀ L := by
  obtain ⟨hk, hc⟩ := h₀
  have h₀' : ∀ i : Fin L₀.k, L₀.comp i = polyOf ℝ (V x₀ (Fin.cast hk.symm i)) := fun i => by
    have := hc (Fin.cast hk.symm i)
    rwa [Fin.cast_cast] at this
  filter_upwards [eventually_deltaEquiv (N := fun i => N (Fin.cast hk.symm i))
    (fun x i => V x (Fin.cast hk.symm i)) (fun i => hV _) h₀'] with x hx
  rintro L ⟨hk2, hc2⟩
  refine hx L (hk.symm.trans hk2) fun i => ?_
  have := hc2 (Fin.cast hk.symm i)
  rwa [Fin.cast_cast] at this


end PolygonalLink
end QOU.MathlibExt.PL
