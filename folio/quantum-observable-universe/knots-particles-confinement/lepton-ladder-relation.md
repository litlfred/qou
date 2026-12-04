*Let $h = q - q^{-1}$, so that $\sigma_i^2 = h\sigma_i + 1$ in $H_3(q)$, and let $x_n = \sigma_0^n\sigma_1^{-1}$ for $n \ge 0$. Then*

$$
  x_{n+2} = h\,x_{n+1} + x_n \qquad (n \ge 0).
$$

*The photon vertex $V = \sigma_0\sigma_1^{-1}$ is $x_1$, the [muon](#def:muon) word is $x_4$ and the [tau lepton](#def:tau-lepton) word is $x_6$, and*

$$
  (1 + h^2)\,\tau = (1 + 3h^2 + h^4)\,\mu + h\,V .
$$

*Over $q$, $q^2(1 + h^2) = q^4 - q^2 + 1$ and $q^4(1 + 3h^2 + h^4) = q^8 - q^6 + q^4 - q^2 + 1$, the 12th and 20th cyclotomic polynomials evaluated at $q$.*

**Proof.** The recurrence is $\sigma_0^{n}\cdot\sigma_0^2 = \sigma_0^n(h\sigma_0 + 1)$ multiplied on the right by $\sigma_1^{-1}$. Applying it three times gives $x_6 = (1 + h^2)x_4 + h\,x_3$ and $(1 + h^2)x_3 = h\,x_4 + x_1$. Multiply the first by $1 + h^2$ and substitute the second. $\square$

The electron word $\sigma_0\sigma_1\sigma_0$ is not on the ladder and does not enter the relation. In the same algebra the vertex satisfies its cubic $V^3 = 1 + h^2V - h^2V^2$, so the Borromean core $\beta_{\mathrm{Bor}} = V^3$ is $1 + h^2(V - V^2)$, and the muon word factors as $\mu = \sigma_0^3\,V$, the trefoil word times one vertex.

The relation was found as a composition (S-polynomial) of the Gröbner–Shirshov basis $\sigma_0^2 \to h\sigma_0 + 1$, $\sigma_1^2 \to h\sigma_1 + 1$, $\sigma_1\sigma_0\sigma_1 \to \sigma_0\sigma_1\sigma_0$ of $H_3(q)$ \cite{bokutchen2015pbw}, computed between every ordered pair of particle words. An individual composition depends on the monomial order and is not an invariant; the relation above is a linear identity among the words and does not.
