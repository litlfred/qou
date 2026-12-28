import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid
import QOU.BraidsAndKnots.NeumannFrames.QuatInvMul

/-!
# `eventually_norm_lt`

A periodic path in the rotation group that avoids the torus of rotations stays away from it.

Archimedean step: T1 eventually_norm_lt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- A periodic path in the rotation group that avoids the torus of rotations stays away from it. -/
theorem eventually_norm_lt {G : ℝ → SL2C} (hG : ∀ a b, ContDiff ℝ 2 fun x => G x a b) (hu : ∀ x, IsUnitary (G x))
    (hp : ∀ x, SameFrame (G (x + 1)) (G x)) {k : SL2C} (hk : IsUnitary k) (h0 : ∀ x, (k * G x) 0 1 ≠ 0) :
    ∀ᶠ t in 𝓝[<] (1 : ℝ), ∀ x, ‖(k * G x) 0 0‖ < t := by
  have hc : Continuous fun x => ‖(k * G x) 0 0‖ := (contDiff_mul_left k hG 0 0).continuous.norm
  obtain ⟨y, -, hy⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 (zero_le_one (α := ℝ))) hc.continuousOn
  have h1 : ‖(k * G y) 0 0‖ < 1 := by
    have h2 := (hk.mul (hu y)).norm_sq
    have h3 : 0 < ‖(k * G y) 0 1‖ := norm_pos_iff.2 (h0 y)
    nlinarith [norm_nonneg ((k * G y) 0 0)]
  have hper : Function.Periodic (fun x => ‖(k * G x) 0 0‖) 1 := fun x => by
    rcases (hp x).mul_left k with e | e
    · simp only [e]
    · simp only [e]; rw [show (-(k * G x)) 0 0 = -((k * G x) 0 0) by simp, norm_neg]
  filter_upwards [Ioo_mem_nhdsLT h1] with t ht x
  obtain ⟨z, hz, e⟩ := hper.exists_mem_Ico₀ one_pos x
  exact (e.trans_le (hy ⟨hz.1, hz.2.le⟩)).trans_lt ht.1

variable (S S' : TurnSection Γ)

end QOU.HyperbolicVolume.Neumann
