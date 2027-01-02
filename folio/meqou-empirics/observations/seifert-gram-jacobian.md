Let $V_1$ and $V_2$ be Seifert pairings of rank $8$ of the torus knots $T(2,9)$ and $T(3,5)$, both of genus $4$, so that $\det(qV_1 - V_1^{\mathsf T}) = \Delta_{T(2,9)}(q)$ and $\det(qV_2 - V_2^{\mathsf T}) = \Delta_{T(3,5)}(q)$, where
$$\Delta_{T(2,9)}(q) = \sum_{i=0}^{8}(-q)^i, \qquad \Delta_{T(3,5)}(q) = 1 - q + q^3 - q^4 + q^5 - q^7 + q^8 .$$
For a unit $s$ put $G_i(s) = sV_i - s^{-1}V_i^{\mathsf T}$. At $s = 1$ this is the intersection form of the Seifert surface.

**Proposition.** *Let $q = s^2$.*

1. *$q^8\,\det G_1(s)\,\det G_2(s) = \Delta_{T(2,9)}(q)\,\Delta_{T(3,5)}(q)$, and $\det G_1(1)\,\det G_2(1) = 1$. So where the determinants are units,*
$$\kappa_{\mathrm{Seifert}}(q) := \frac{q^8}{\Delta_{T(2,9)}(q)\,\Delta_{T(3,5)}(q)} = \frac{\det G_1(1)\,\det G_2(1)}{\det G_1(s)\,\det G_2(s)} .$$
2. *The power $q^8$ is forced: $q^k/(\Delta_{T(2,9)}\,\Delta_{T(3,5)})$ is unchanged by $q \mapsto q^{-1}$ exactly when $q^{2k} = q^{16}$. If $q$ is not a root of unity, this is $k = 8$.*

Two pairings are needed. A single pairing of rank $8$ has a determinant of degree at most $8$ in $q$, and the product of the two Alexander polynomials has degree $16$.

Each factor $1/\Delta_K$ is a standard one-loop object. It is the leading term of the coloured Jones polynomial at large colour (Melvin–Morton–Rozansky, proved by Bar-Natan and Garoufalidis) and, up to $t - 1$, the Reidemeister torsion of the knot complement (Milnor, Turaev), which is the one-loop Chern–Simons term of the abelian flat connection. To call $G$ the Chern–Simons Gram form of the two surfaces is a reading of the proposition, not part of it.

The fine-structure value built on $\kappa_{\mathrm{Seifert}}$ is parameter-free and misses by about 160 standard deviations as an exact formula. It is kept only as a labelled backup, not as a conditional prediction.
