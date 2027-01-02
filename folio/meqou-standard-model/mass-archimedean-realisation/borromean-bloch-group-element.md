*Let $V(t) = -t^{3} + 3t^{2} - 2t + 4 - 2t^{-1} + 3t^{-2} - t^{-3}$ be the Jones polynomial of the Borromean rings $\mathcal{B}_3$ in the variable $t$, so that $V(1) = 4$. Put $t = q^{2}$ and $h = q - q^{-1}$. Then*

$$
  V(q^{2}) \;=\; 4 + h^{2} - 3h^{4} - h^{6},
  \qquad
  \frac{V(q^{2})}{4} \;=\; 1 + \frac{h^{2}}{4} - \frac{3}{4}\,h^{4} - \frac{h^{6}}{4}.
$$

*The first identity holds in every commutative ring in which $q$ is a unit; the second in every field of characteristic $0$.*

This is the Jones polynomial in the variable $t = q^{2}$, normalised by its value $4$ at $q = 1$. It is not the [Markov trace of the Borromean braid](#meqou-geometry-and-mass:prop:borromean-markov-trace-closed-form), which has the same numerator over $h^{2} + 4 = (q + q^{-1})^{2}$ and therefore a different expansion in $h$.

**Proof.** The polynomial is unchanged under $t \mapsto t^{-1}$, so it is a polynomial in $u = t + t^{-1}$. From $t^{2} + t^{-2} = u^{2} - 2$ and $t^{3} + t^{-3} = u^{3} - 3u$,

$$
  V \;=\; -(u^{3} - 3u) + 3(u^{2} - 2) - 2u + 4 \;=\; -u^{3} + 3u^{2} + u - 2 .
$$

With $t = q^{2}$ one has $u = q^{2} + q^{-2} = (q - q^{-1})^{2} + 2 = h^{2} + 2$, because $q \cdot q^{-1} = 1$. Substituting,

$$
  -(h^{2}+2)^{3} + 3(h^{2}+2)^{2} + (h^{2}+2) - 2
  \;=\; -h^{6} - 3h^{4} + h^{2} + 4 .
$$

Dividing by $4$ gives the normalised form. Only the relation $q \cdot q^{-1} = 1$ is used, so the first identity holds over any commutative ring with $q$ a unit, and the division by $4$ needs only that $4$ is invertible. $\square$
