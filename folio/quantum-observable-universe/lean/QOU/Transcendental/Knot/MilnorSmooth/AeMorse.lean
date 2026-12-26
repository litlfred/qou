import QOU.Transcendental.Knot.MilnorSmooth.AeMorse.AeMorse

/-!
# Almost every height function on a smooth closed curve is Morse

First step of Milnor's theorem for smooth links (`prop:milnor-total-curvature-bridge`, Milnor 1950).
Let `v : ℝ → V` be the velocity of a `C²` closed curve with parameter of period `1`. The height in
the direction `u` has derivative `⟪u, v⟫`; it is Morse if `⟪u, v'(t)⟫ ≠ 0` wherever `⟪u, v(t)⟫ = 0`
(`Morse`). Then `ae_morse`: almost every `u` is Morse.

**Proof.** Divide the period into `n` parts. If `u` is not Morse because of a point `t` of the
`i`-th part, then `⟪u, v(i/n)⟫` is `o(1/n)`, uniformly in `u` of bounded norm, by the mean value
theorem and the uniform continuity of `v'`. So `u` lies in one of `n` slabs of width `o(1/n)`, whose
total volume tends to `0`. The volume of a slab is bounded by packing disjoint translates of it
(`mul_volume_slab_le`). This is Sard's theorem for this family, with no chart on the sphere.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/
