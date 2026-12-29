import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionIsOpenComplLink

/-!
# Sections of the frame bundle that turn around closed curves

This is what remains of a special singular frame field if the frames along the curves need not be tangent, and nothing is asked in the cusps.

Archimedean step: T3 TurnSection.volume_link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

theorem volume_link [Countable Γ] : volume S.link = 0 := by
  have h : S.link = ⋃ (j : Fin S.r) (γ : Γ), range fun x => ((γ : SL2C) * S.E j x) • origin := by
    ext p
    simp only [mem_iUnion, mem_range, S.mem_link, mul_smul]
    exact ⟨fun ⟨j, x, γ, hγ, e⟩ => ⟨j, ⟨γ, hγ⟩, x, e.symm⟩, fun ⟨j, γ, x, e⟩ => ⟨j, x, γ, γ.2, e.symm⟩⟩
  rw [h]
  exact measure_iUnion_null fun j => measure_iUnion_null fun γ => volume_curve (contDiff_mul_left _ fun i k => (S.smooth j i k).of_le (by norm_num))

end TurnSection

end QOU.HyperbolicVolume.Neumann
