**Proof.** The factor $2$ is a count: there are two ways to join four points by non-crossing arcs, and the trace of $e_{(2,2)}$ counts them. The limit is then a statement about one power series on the unit circle.

**The ideal and its unit.** The generators satisfy $u_i^2 = \delta u_i$. Call the pattern of two arcs side by side $1$ and the pattern of one arc inside the other $2$. A diagram with no through strand is a pair of patterns, one at the top and one at the bottom, so there are four:

$$
  c_{11} = u_1 u_3, \quad c_{12} = u_1 u_3 u_2, \quad c_{21} = u_2 u_1 u_3, \quad c_{22} = u_2 u_1 u_3 u_2 .
$$

Stacking $c_{ij}$ on $c_{kl}$ glues pattern $j$ to pattern $k$ and leaves $c_{il}$, with one factor $\delta$ for each closed loop. Gluing a pattern to itself closes two loops and gluing different patterns closes one, so $c_{ij}\, c_{kl} = G_{jk}\, c_{il}$ with

$$
  G = \begin{pmatrix} \delta^2 & \delta \\ \delta & \delta^2 \end{pmatrix},
  \qquad \det G = \delta^2 (\delta^2 - 1) .
$$

For $q > 0$ the value $\delta^2 = q^2 + q^{-2} + 2$ is greater than $1$, so $G$ is invertible. The unit of the ideal is $e_{(2,2)} = \sum_{i,j} (G^{-1})_{ij}\, c_{ij}$, because multiplying by $c_{kl}$ on either side cancels $G$ against $G^{-1}$. Explicitly,

$$
  e_{(2,2)} = \frac{\delta\,(c_{11} + c_{22}) - (c_{12} + c_{21})}{\delta(\delta^2 - 1)} .
$$

It commutes with each $u_i$: multiplying by $u_i$ on either side keeps a diagram in the ideal, where $e = e_{(2,2)}$ acts as the identity, so $u_i e = e\,(u_i e) = (e u_i)\,e = e u_i$.

**Its trace.** The operator $K^{\otimes 4}$ commutes with the action of $\mathrm{TL}_4(\delta)$, so $\operatorname{tr}_q$ is cyclic on $\mathrm{TL}_4(\delta)$. Its value at $1$ is $(q + q^{-1})^4 = \delta^4$. If $x$ is a product of generators with numbers less than $k$, then $\operatorname{tr}_q(x u_k) = \delta^{-1} \operatorname{tr}_q(x)$; this is the Markov property of the quantum trace. So $\operatorname{tr}_q(u_1) = \delta^3$, $\operatorname{tr}_q(u_1u_3) = \operatorname{tr}_q(u_1u_2) = \delta^2$ and $\operatorname{tr}_q(u_2u_1u_3) = \delta$. By cyclicity $\operatorname{tr}_q(c_{12}) = \operatorname{tr}_q(c_{21})$ and $\operatorname{tr}_q(c_{22}) = \delta \operatorname{tr}_q(c_{21})$, so $\operatorname{tr}_q(c_{ij}) = G_{ij}$: closing up $c_{ij}$ glues pattern $i$ to pattern $j$. If $\sum g_{ij} c_{ij} = 0$, multiplying by $c_{kl}$ and taking the trace gives $G\,g\,G = 0$, so $g = 0$ and the four diagrams are linearly independent. As $G$ is symmetric,

$$
  \operatorname{tr}_q\bigl(e_{(2,2)}\bigr) = \sum_{i,j} (G^{-1})_{ij}\, G_{ji} = \operatorname{tr}(I_2) = 2 .
$$

All dependence on $q$ has cancelled. The number $\mathrm{Li}_2^q(\zeta_6)$ is a scalar, so it comes out of the trace, and this gives the second formula of the statement.

**The limit.** For $q > 0$ the symmetric $q$-integer satisfies $[n]_q \ge n$, with equality at $q = 1$: its terms pair off as $x + x^{-1} \ge 2$, with a middle term $1$ when $n$ is odd. On $|z| \le 1$ the $n$-th term of $\mathrm{Li}_2^q(z)$ is therefore at most $1/n^2$ in absolute value, whatever $q$ is. This bound is summable, and each $[n]_q$ is continuous in $q$ with value $n$ at $q = 1$, so the limit $q \to 1$ may be taken term by term, and $\mathrm{Li}_2^q(z) \to \sum_{n \ge 1} z^n / n^2$. At $z = \zeta_6$ the imaginary part of the $n$-th term is $\sin(n\pi/3)/n^2$, and the sum of these is $\mathrm{Cl}_2(\pi/3)$. Multiplying by the trace gives $2\,\mathrm{Cl}_2(\pi/3)$. This is the volume of the figure-eight knot complement by [the theorem on its two tetrahedra](#meqou-geometry-and-mass:thm:figure-eight-complement). $\qquad\blacksquare$
