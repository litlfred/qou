import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.ExistsAmbientIsotopyOfDelta
import QOU.Transcendental.BraidKnotOctonion.PLDeltaIsotopy
import QOU.Core.PL.PolygonIndex
import Mathlib.Topology.Algebra.Order.Floor

/-!
# `PLDeltaMove`, step 3 of 6: `deltaPushProvider_ball`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deltaPushProvider_ball
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

/-- **The ball-hull push is a provider** (no extra property). -/
theorem deltaPushProvider_ball (a b c : E) : DeltaPushProvider (fun _ => True) a b c := by
  intro wa wb R' hsa hsb hta htb hR' hdisj
  obtain ⟨ρ, hρ, hA, hB, hR⟩ := exists_deltaBody hsa hsb hta htb hR' hdisj
  have haI : a ∉ interior (deltaBody a b c ρ) := not_mem_interior_of_ray hA
  have hbI : b ∉ interior (deltaBody a b c ρ) := not_mem_interior_of_ray hB
  exact ⟨deltaBody a b c ρ, deltaIso a b c hρ, hA, hB, hR, continuous_deltaIso hρ,
    continuous_deltaIso_symm hρ, deltaIso_zero hρ, fun x hx => deltaIso_of_not_mem hρ 1 hx,
    fun u hu0 hu1 => deltaIso_one_left hρ haI hu0 hu1,
    fun u hu0 hu1 => deltaIso_one_right hρ hbI hu0 hu1, trivial⟩

end QOU.MathlibExt.PL
