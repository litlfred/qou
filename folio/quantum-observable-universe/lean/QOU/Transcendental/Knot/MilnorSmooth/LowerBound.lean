import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.MulLeSumCurv

/-!
# Milnor's lower bound for smooth closed curves

Second step of Milnor's theorem for smooth links (`prop:milnor-total-curvature-bridge`). Let
`v : ℝ → V` be the velocity of a `C²` regular closed curve of period `1`. Its total curvature is the
length of the closed curve of unit tangents, `curv v = ∫₀¹ ‖(v/‖v‖)'‖`. For a direction `u`,
`maxNum v u` is the number of local maxima of the height in one period. Then
`mul_le_sum_curv`: if finitely many closed curves together have at least `b` maxima in almost every
direction, their total curvatures add up to at least `2πb`.

**Proof.** Take the unit tangents at the times `i/n`. The angles between consecutive ones add up to at
most `curv v + o(1)` (`angle_sum_le`), since the angle of two unit vectors is their distance up to a
cubic error. A direction `u` lies in the lune of two consecutive tangents when its height goes from
rising to falling between them, and a lune fills the fraction `θ/2π` of the ball
(`MilnorCrofton.luneVol_eq`). For almost every `u` and large `n` each maximum is seen
(`eventually_maxNum_le`), and Fatou's lemma finishes the proof.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/
