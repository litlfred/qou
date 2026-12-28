The proof is Green's identity for $L = 1 - P$, applied to the two potentials. Off $J$,
each of $Lh$ and $Lf$ is nonzero at one point at most, and $h$, $f$ vanish on $J$, so each
side of the identity reduces to a single term.

*Green's identity.* For any $u, g : \Gamma \to R$,
$$
  \sum_y \mu(y)\, u(y)\, (Lg)(y) \;=\; \sum_y \mu(y)\, g(y)\, (Lu)(y) .
$$
The terms $\sum_y \mu(y) u(y) g(y)$ agree on both sides. The remaining double sums
$\sum_{y,z} \mu(y) P_{yz}\, u(y) g(z)$ and $\sum_{y,z} \mu(y) P_{yz}\, g(y) u(z)$ agree
after exchanging $y$ and $z$, because $\mu(y) P_{yz} = \mu(z) P_{zy}$. This is the only
place reversibility enters.

*Evaluation.* Take $u = f$, $g = h$. On the left, $(Lh)(y) = 0$ for $y \notin \{x\}
\cup J$ because $h$ is harmonic there, and $f(y) = 0$ for $y \in J$. Only $y = x$
survives, and since $h(x) = 1$ it contributes $\mu(x)\, f(x)\, (1 - (Ph)(x))$. On the
right the same reasoning with the roles of $(x, h)$ and $(m, f)$ exchanged leaves only
$y = m$, contributing $\mu(m)\, h(m)\, (1 - (Pf)(m))$. Green's identity equates the two.

No division, no limit and no inequality is used: the order on $R$ enters only through the
hypothesis $\mu > 0$, which the identity itself does not need.
