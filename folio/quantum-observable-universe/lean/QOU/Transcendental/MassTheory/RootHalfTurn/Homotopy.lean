import QOU.Transcendental.MassTheory.RootHalfTurn.TurnBase

/-!
# Two points that turn by a half turn, in logarithmic coordinates

A configuration of three points in `ℂ` of which the first two are closer to each other than twice
their distance to the third is written with the centre `m` of the first two as

    cfg (m, v, u) = (m - e^{v+u}/2, m + e^{v+u}/2, m + e^v),     Re u < log 2.

The triples `(m, v, u)` with `Re u < log 2` form a convex set `Near`, and `cfg` is a continuous map
from it to the configuration space. Adding `πi` to `u` exchanges the first two points
(`cfg_add_pi`), and along `u = u₀ + πi t` they turn by a counterclockwise half turn.

`turn_homotopic`: every path of configurations that lifts to a path in `Near` from `(m, v, u)` to
`(m, v, u + πi)` is, up to a path to the base configuration `(0, 1, 2)`, homotopic to the standard
half turn `genPath 0`. The reason is that `Near` is convex, so any two paths in it with the same end
points are homotopic.

Archimedean step: T1 turn_homotopic
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

instance : ContractibleSpace Near := convex_near.contractibleSpace ⟨base, base.2⟩

/-- **A path whose parameters go from `p` to `p + πi` is a half turn of the first two points**, seen
from the base configuration along the path `α`. -/
theorem turn_homotopic {p : Near} (r : Path p (shift p)) (α : Path base p) :
    ((α.map continuous_cfgC).trans (r.map continuous_cfgC)).Homotopic
      (((turn base).map continuous_cfgC).trans
        ((α.map continuous_shift).map continuous_cfgC)) := by
  have h : (α.trans r).Homotopic ((turn base).trans (α.map continuous_shift)) :=
    SimplyConnectedSpace.paths_homotopic _ _
  have := h.map (⟨cfgC, continuous_cfgC⟩ : C(Near, confSet 3))
  simpa only [Path.map_trans] using this

end QOU.Mass.RootHalfTurn
