**Why "flat".** On a curve there is one difference direction, so a $q$-difference connection has no integrability condition and no curvature. Every $\nabla_A$ is flat, just as every connection on a Riemann surface is flat. The name records that the flat sections determine the object.

**The limit $q \to 1$.** Write $A = 1 + (q-1)B$ with $B$ a matrix of holomorphic functions, and set

$$
  (D_q s)(z) = \frac{s(qz) - s(z)}{q - 1}.
$$

Then $\nabla_A = (q-1)\,(D_q - B)$. For fixed holomorphic $s$, Taylor expansion in $q$ at $q = 1$ gives $D_q s \to z\, s'$, uniformly on compact subsets of $\mathbb{C}^\times$. So the rescaled equation $D_q s = B s$ tends to the differential equation $z\, s'(z) = B(z)\, s(z)$, which is an ordinary connection on $\mathbb{C}^\times$. Gauge transformations have the same limit. For a fixed holomorphic $g \in \mathrm{GL}_n(\mathcal{O})$, the system $g \cdot A$ is again of the form $1 + (q-1)B'$, with

$$
  B' = (D_q g)\, g^{-1} + \sigma_q(g)\, B\, g^{-1} \;\longrightarrow\; z\, g'\, g^{-1} + g\, B\, g^{-1},
$$

which is the classical gauge transformation of $z s' = B s$ under $s \mapsto g s$. This limit is the sense in which "classical limit" is used for $q$-local systems in this chapter. The limit takes $q \to 1$ through values with $|q| \neq 1$. The bundles on $E_q$ have no limit, since $E_q$ degenerates as $q \to 1$; the limit is taken on $\mathbb{C}^\times$, not on $E_q$.
