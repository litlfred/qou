*Let $h = q - q^{-1}$, so that $\sigma_i^2 = h\sigma_i + 1$ in $H_3(q)$, and let $x_n = \sigma_0^n\sigma_1^{-1}$ for $n \ge 0$. Then*

$$
  x_{n+2} = h\,x_{n+1} + x_n \qquad (n \ge 0).
$$

*The photon vertex $V = \sigma_0\sigma_1^{-1}$ is $x_1$, the [muon](#def:muon) word is $x_4$ and the [tau lepton](#def:tau-lepton) word is $x_6$, and*

$$
  (1 + h^2)\,\tau = (1 + 3h^2 + h^4)\,\mu + h\,V .
$$

*If $q$ is invertible and $h = q - q^{-1}$, then $q^2(1 + h^2) = q^4 - q^2 + 1$ and $q^4(1 + 3h^2 + h^4) = q^8 - q^6 + q^4 - q^2 + 1$.*

**Proof.** The whole ladder is driven by the quadratic Hecke relation $\sigma_0^2 = h\sigma_0 + 1$: multiplying it by $\sigma_0^n$ on the left and by $\sigma_1^{-1}$ on the right turns it into a three-term recurrence on the words $x_n$, so every rung is a linear combination of two lower rungs with coefficients in $\mathbb{Z}[h]$. The relation between $\tau = x_6$ and $\mu = x_4$ is the recurrence eliminated down to those two rungs and the vertex $x_1$.

*The recurrence.* $x_{n+2} = \sigma_0^{n}\,\sigma_0^2\,\sigma_1^{-1} = \sigma_0^{n}(h\sigma_0 + 1)\sigma_1^{-1} = h\,x_{n+1} + x_n$. The identifications $V = x_1$, $\mu = x_4$, $\tau = x_6$ are the definitions of the words.

*The relation.* Two steps of the recurrence give $x_6 = h x_5 + x_4 = (1 + h^2)\,x_4 + h\,x_3$. To remove $x_3$, write $x_4 = h x_3 + x_2$ and $x_3 = h x_2 + x_1$; then $h\,x_4 + x_1 = h^2 x_3 + (h x_2 + x_1) = (1 + h^2)\,x_3$. Multiplying the expression for $x_6$ by $1 + h^2$ and substituting gives $(1 + h^2)\,\tau = (1 + h^2)^2 \mu + h(h\mu + V) = (1 + 3h^2 + h^4)\,\mu + h\,V$.

*The evaluations.* With $q\,q^{-1} = 1$, $q\,h = q^2 - 1$, so $q^2(1 + h^2) = q^2 + (qh)^2 = q^2 + (q^2 - 1)^2 = q^4 - q^2 + 1$, and $q^4(1 + 3h^2 + h^4) = q^4 + 3q^2(qh)^2 + (qh)^4$, which expands to $q^8 - q^6 + q^4 - q^2 + 1$. No division is needed: only $q\,q^{-1} = 1$ is used.

The four parts are checked together in Lean, over any commutative ring, as `QOU.ParticleSPolyRelations.lepton_ladder`; there the relation is verified by reducing both sides to the normal basis of $H_3$. $\square$

The two polynomials in $q$ are the cyclotomic polynomials $\Phi_{12}(q)$ and $\Phi_{20}(q)$; this is a standard fact about cyclotomic polynomials and is not formalised here. The electron word $\sigma_0\sigma_1\sigma_0$ is not on the ladder and does not enter the relation. In the same algebra the vertex satisfies its cubic $V^3 = 1 + h^2V - h^2V^2$, so the Borromean core $\beta_{\mathrm{Bor}} = V^3$ is $1 + h^2(V - V^2)$, and the muon word factors as $\mu = \sigma_0^3\,V$, the trefoil word times one vertex.

The relation was found as a composition (S-polynomial) of the Gröbner–Shirshov basis $\sigma_0^2 \to h\sigma_0 + 1$, $\sigma_1^2 \to h\sigma_1 + 1$, $\sigma_1\sigma_0\sigma_1 \to \sigma_0\sigma_1\sigma_0$ of $H_3(q)$ \cite{bokutchen2015pbw}, computed between every ordered pair of particle words. An individual composition depends on the monomial order and is not an invariant; the relation above is a linear identity among the words and does not.
