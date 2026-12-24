import QOU.Transcendental.Knot.MilnorSmooth.UnitTangent.UnitTSmul
import QOU.Transcendental.Knot.MilnorSmooth.UnitTangent.NormDerivUnitTGraphLe

/-!
# The turning speed of a unit tangent

Third step of Milnor's theorem for smooth links (`prop:milnor-total-curvature-bridge`): two bounds
for `‖(g/‖g‖)'‖`.

* `norm_deriv_unitT_le`: it is at most `‖g' - c g‖/‖g‖`, for every number `c`, because `(g/‖g‖)'` is
  the part of `g'/‖g‖` orthogonal to `g`.
* `norm_deriv_unitT_graph_le`: for `g = φ u + e` with `u`, `e` orthogonal unit vectors, `u` fixed, it is
  at most `|φ'|/(1 + φ²) + ‖e'‖`. The first term is the derivative of `arctan φ`.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/
