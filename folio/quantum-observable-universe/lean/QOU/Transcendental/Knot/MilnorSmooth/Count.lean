import QOU.Transcendental.Knot.MilnorSmooth.Count.CritNumLe

/-!
# As many maxima as minima

On a closed curve a Morse height has as many minima as maxima, so at most `2 · maxNum` critical points
(`critNum_le`). After a minimum the height rises until the next critical point, which is therefore
a maximum, and different minima have different next critical points. Used for Milnor's theorem on
smooth links (`prop:milnor-total-curvature-bridge`).

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/
