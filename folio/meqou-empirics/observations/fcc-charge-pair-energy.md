Let $\Lambda = \{v \in \mathbb{Z}^3 : v_1 + v_2 + v_3 \text{ even}\}$ be the face-centred cubic lattice and let $N$ be the set of its twelve shortest vectors $(\pm1,\pm1,0)$, $(\pm1,0,\pm1)$, $(0,\pm1,\pm1)$. Let $G$ be the function on $\Lambda$ that tends to zero at infinity and solves
$$
  G(v) - \frac1{12}\sum_{e \in N} G(v+e) = \begin{cases} 1 & v = 0, \\ 0 & v \ne 0. \end{cases}
$$

*(a) $G(0) = \dfrac{9\,\Gamma(1/3)^6}{2^{14/3}\,\pi^4}$, and $G(e) = G(0) - 1$ for every $e \in N$.*

*(b) $|v|\,G(v) \to \dfrac{3}{2\pi}$ as $v \to \infty$ in $\Lambda$.*

*(c) For every $v \in \Lambda$ there is $v' \in \Lambda$ with $v' \ne 0$ and $G(v') < G(v)$.*

Read $s\,G(v)$, with $s > 0$, as the energy of two equal charges on sites that differ by $v$. By (b), if the lattice unit is a length $a$ and $s = \tfrac{2\pi}{3}\,\kappa/a$, this energy is Coulomb's $\kappa/r$ to leading order at large distance $r = a|v|$. By (a) the energy of a nearest-neighbour pair is $s\,(G(0)-1)$, so Watson's constant is the only number that enters. By (c) the energy has no minimum: two charges that may use the whole lattice can always lower their energy by moving far enough apart. A pair of charges that stays on neighbouring sites does so because the model confines it there, not because the lattice energy is least.
