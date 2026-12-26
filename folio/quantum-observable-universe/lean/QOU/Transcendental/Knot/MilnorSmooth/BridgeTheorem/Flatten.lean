import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.FlatFlat
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Defs
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.HasDerivAtFlat

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: definitions

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace SmoothLink

/-- The flattened link. -/
noncomputable def flatten (K : SmoothLink V) {u : V} (hu : ‖u‖ = 1) {ε : ℝ} (hε : 0 < ε) :
    SmoothLink V where
  m := K.m
  γ c t := flat u ε (K.γ c t)
  smooth c := by
    have h1 : ContDiff ℝ ∞ fun t => ⟪u, K.γ c t⟫ := contDiff_const.inner ℝ (K.smooth c)
    exact (h1.smul contDiff_const).add
      (contDiff_const.smul ((K.smooth c).sub (h1.smul contDiff_const)))
  periodic c t := by simp only [K.periodic c t]
  regular c t := by
    rw [(K.hasDerivAt_flat u ε c t).deriv]
    exact flat_ne_zero hu hε.ne' (K.regular c t)
  injective c c' s t h := by
    refine K.injective c c' s t ?_
    have flat_one : ∀ x : V, flat u 1 x = x := fun x => by
      rw [flat, perp, one_smul, add_sub_cancel]
    have := congrArg (flat u ε⁻¹) h
    simpa only [flat_flat hu, inv_mul_cancel₀ hε.ne', flat_one] using this

end SmoothLink

end QOU.Transcendental.Knot.MilnorSmooth
