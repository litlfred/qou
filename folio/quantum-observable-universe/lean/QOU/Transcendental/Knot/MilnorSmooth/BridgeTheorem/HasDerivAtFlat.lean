import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.SmoothLink

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `hasDerivAt_flat`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `hasDerivAt_flat`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace SmoothLink

lemma hasDerivAt_flat (K : SmoothLink V) (u : V) (ε : ℝ) (c : Fin K.m) (t : ℝ) :
    HasDerivAt (fun s => flat u ε (K.γ c s)) (flat u ε (deriv (K.γ c) t)) t := by
  have h : HasDerivAt (K.γ c) (deriv (K.γ c) t) t :=
    ((K.smooth c).differentiable (by simp) t).hasDerivAt
  have h1 : HasDerivAt (fun s => ⟪u, K.γ c s⟫) ⟪u, deriv (K.γ c) t⟫ t := by
    simpa using (hasDerivAt_const t u).inner ℝ h
  exact (h1.smul_const u).add ((h.sub (h1.smul_const u)).const_smul ε)

end SmoothLink

end QOU.Transcendental.Knot.MilnorSmooth
