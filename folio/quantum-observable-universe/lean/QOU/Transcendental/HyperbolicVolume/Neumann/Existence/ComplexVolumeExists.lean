import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspDataExists
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.FrameFieldExists
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.IntegrableOfBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.DensityBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.TubeDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.FrameSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.TubeTorsion

/-!
# The integral of the density of a frame field is finite

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 FrameField.exists_density
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The integral of the density of a frame field is finite.** -/
theorem FrameField.exists_density {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace) (h : IsFundamentalDomain Γ D hypVolume)
    (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S : FrameField Γ) :
    ∃ κ, S.IsDensity κ ∧ IntegrableOn κ D := by
  obtain ⟨R, r1, r2, -⟩ := S.exists_turnSection
  obtain ⟨F⟩ := R.exists_tubeFrame h hfree
  obtain ⟨E⟩ := F.exists_form h hfree
  obtain ⟨κ, k1, -, k3, k4⟩ := E.exists_density h
  obtain ⟨-, B, hB⟩ := E.exists_density_bound h hvol hfree (S₀ := S) isCompact_empty (empty_subset _) (fun p _ _ => by rw [r1]) k1 k3 k4
  refine ⟨fun p => κ p + div E.W p, fun p hp U β hU hpU hβ hs => ?_, (integrableOn_of_bound k3 hB hD hvol).add (E.integral_div hD h hfree).1⟩
  have hl : IsLift R.s p β := ⟨fun i j => ((hβ i j).contDiffAt (hU.mem_nhds hpU)).of_le (WithTop.coe_le_coe.2 le_top), by
    filter_upwards [hU.mem_nhds hpU] with q hq
    rw [r1]; exact hs q hq⟩
  show κ p + div E.W p = _
  rw [k1 p (by rw [r2]; exact hp) β hl, sub_add_cancel]

end QOU.HyperbolicVolume.Neumann
