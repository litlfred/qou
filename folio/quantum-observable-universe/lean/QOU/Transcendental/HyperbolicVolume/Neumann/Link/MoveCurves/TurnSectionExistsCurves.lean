import QOU.Transcendental.HyperbolicVolume.Neumann.GeneralPosition
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.Motion
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MoveSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SeparatedBall

/-!
# `TurnSection.exists_curves`

The curves of `S` as a countable family.

Archimedean step: T1 TurnSection.exists_curves
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C}

/-- The curves of `S` as a countable family. -/
theorem exists_curves (S : TurnSection Γ) : ∃ c : Fin S.r × Γ → ℝ → Fin 3 → ℝ, (∀ i, ContDiff ℝ 1 (c i)) ∧ ∀ p, p ∈ S.link ↔ ∃ i x, p = c i x := by
  refine ⟨fun i x => ((i.2 : SL2C) * S.E i.1 x) • origin,
    fun i => contDiff_smul_origin (contDiff_mul_left _ fun a b => (S.smooth i.1 a b).of_le (by norm_num)), fun p => ?_⟩
  rw [S.mem_link]
  constructor
  · rintro ⟨j, x, γ, hγ, e⟩
    exact ⟨(j, ⟨γ, hγ⟩), x, e.trans (mul_smul _ _ _).symm⟩
  · rintro ⟨i, x, e⟩
    exact ⟨i.1, x, i.2, i.2.2, e.trans (mul_smul _ _ _)⟩

end TurnSection

end QOU.HyperbolicVolume.Neumann
