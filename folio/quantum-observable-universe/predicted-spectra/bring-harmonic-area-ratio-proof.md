The ratio has two classical inputs, and the rest is arithmetic.

*The numerator.* By Hodge's theorem, the harmonic $1$-forms on a closed Riemannian surface are isomorphic to $H^1(M_g;\mathbb{R})$. The cell structure with one vertex, $2g$ edges and one face has vanishing boundary maps, so $b_1 = 2g$.

*The denominator.* Gauss–Bonnet gives $\int_{M_g} K \, dA = 2\pi\chi(M_g)$. With $K = -1$ and $\chi = 2 - 2g$, the area is $-2\pi\chi = 4\pi(g-1)$, which is positive because $g \ge 2$.

*The ratio.* Dividing gives $2g/(4\pi(g-1))$. At $g = 4$ this is $8/(12\pi) = 2/(3\pi)$.

The Lean declarations `photonZeroModeShiftP_eq` and `photonZeroModeShiftP_at_g4` carry out the arithmetic over any commutative ring, with a symbol $p$ standing for $\pi$. The two inputs $b_1 = 2g$ and $\mathrm{Area} = -2p\chi$ enter there as the definitions `betti1` and `areaP`; `areaP_eq_neg_two_p_chi` checks the second against the Euler characteristic.
