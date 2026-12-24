import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Refl
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.MilnorBridgeThree

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number

The theorem of `prop:milnor-total-curvature-bridge`, for tame knots and links in `ℝ³`, and in fact in
every finite-dimensional real inner product space.

* `SmoothLink V`: finitely many disjoint, simple, regular, smooth closed curves of period `1`;
  `SmoothLink.totalCurvature` is `Σ ∫ ‖T'‖ = ∫ κ ds`, with `T` the unit tangent.
* `AmbientIsotopic K K'`: a level-preserving homeomorphism of `[0,1] × V`, the identity at time `0`,
  that carries `K` to `K'` at time `1`. It is an equivalence relation.
* `IsTame L`: `L` is ambient isotopic to a smooth link; `representatives L` are the smooth links in its
  isotopy class.
* `IsBridgeNumber L b`: `b` is the least number of maxima of a height function, over the
  representatives of `L` and the directions with only nondegenerate critical points. There is at most
  one such `b` (`IsLeast.unique`), and `milnor_bridge` proves that a tame link has one.
* `milnor_bridge`: **the infimum of the total curvature over `representatives L` is
  `2π b`, for `b` the bridge number of `L`**; `milnor_bridge_three` is the case `ℝ³`.

**Proof.** Lower bound: almost every direction is Morse for a given representative and sees at least
`b` maxima, so `mul_le_sum_curv` applies. Upper bound: take a representative and a
direction with exactly `b` maxima and flatten it onto that direction. The flattenings are
linear isomorphisms joined to the identity, so the isotopy class does not change, and `curv_flat_le`
bounds the total curvature by `2π b` plus any positive number.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/
