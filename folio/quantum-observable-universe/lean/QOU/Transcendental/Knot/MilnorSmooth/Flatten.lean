import QOU.Transcendental.Knot.MilnorSmooth.Flatten.CurvFlatLe

/-!
# Flattening a smooth closed curve onto a line

Fourth step of Milnor's theorem for smooth links (`prop:milnor-total-curvature-bridge`). Let `u` be a
unit vector whose height on the curve is Morse. The linear map `flat u ε` keeps the component along
`u` and multiplies the orthogonal part by `ε`. Then `curv_flat_le`: for every `η > 0` and all small
`ε`, the flattened curve has total curvature at most `2π · maxNum v u + η`.

**Proof.** Write the velocity as `f u + w` with `w ⟂ u`. Away from the critical points `|f|` is bounded
below, and the turning speed is `O(ε)`. Near a critical point `w ≠ 0`, and the tangent of the flattened
curve is that of `(h/ε) u + w/‖w‖` with `h = f/‖w‖` strictly monotone, so it turns by at most
`∫ |(arctan (h/ε))'| + ∫ ‖(w/‖w‖)'‖ ≤ π + small`. There are at most `2 · maxNum` critical points.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/
