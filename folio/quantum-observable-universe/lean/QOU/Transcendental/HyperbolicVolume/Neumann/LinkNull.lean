import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull

/-!
# The link of a special singular frame field has volume zero

The lift of the link is a countable union of smooth curves in `ℝ³`.

Archimedean step: T3 FrameField.volume_link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **The link has volume zero.** -/
theorem FrameField.volume_link [Countable Γ] (S : FrameField Γ) : volume S.link = 0 := by
  have h : S.link = ⋃ (j : Fin S.r) (γ : Γ), range fun x => ((γ : SL2C) * (S.curve j).frame x) • origin := by
    ext p
    simp only [mem_iUnion, mem_range, S.mem_link, ClosedCurve.point, mul_smul]
    exact ⟨fun ⟨j, x, γ, hγ, e⟩ => ⟨j, ⟨γ, hγ⟩, x, e.symm⟩, fun ⟨j, γ, x, e⟩ => ⟨j, x, γ, γ.2, e.symm⟩⟩
  rw [h]
  refine measure_iUnion_null fun j => measure_iUnion_null fun γ => ?_
  exact volume_curve fun i k => contDiff_mul_left _ (fun i k =>
    ((S.curve j).smooth i k).of_le (show (1 : WithTop ℕ∞) ≤ ((⊤ : ℕ∞) : WithTop ℕ∞) by exact_mod_cast le_top)) i k

end QOU.HyperbolicVolume.Neumann
