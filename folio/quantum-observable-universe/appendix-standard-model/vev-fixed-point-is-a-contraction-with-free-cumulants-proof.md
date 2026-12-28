*Part 1* (`D_ge`, `D_le`, `cx_le_one`, `F_mapsTo`, `D_sub`, `F_lipschitz`, `iterate_error`, `fixedPoint_unique`). On $I$, $cx \le 1$ and $T/2 \le D(x) \le T$, so $F(x) = 1/D(x) \in [1/T, 2/T] \subset I$. From $D(y) - D(x) = H(x - y)(1 - c(x + y))$ and $|1 - c(x + y)| \le 1$, $|F(x) - F(y)| = |D(y) - D(x)|/(D(x)D(y)) \le 4H|x - y|/T^2$. Iterate; two fixed points would contract onto each other.

*Part 2* (`fixedPoint_iff_Rtransform`, `semicircle_resolvent_root`). Rearrange; for the root, $(T + s)(T - s) = 4H$.

*Part 3* (`hecke_canonical_moments`, `hecke_canonical_cumulants`). Substitute.

*Part 4* (`scaling_obstruction`). $\kappa_2r^2\lambda^6 = \lambda^2s\,\kappa_3^2 = \lambda^2s\,c^2\kappa_2^2 = c^2s^3\lambda^6$; cancel $\lambda^6$.

*Part 5* (`loopCount_cubic`, `loopCount_quartic`). Linear arithmetic.
