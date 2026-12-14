Let $\rho$ be the two-dimensional block of $H_3(q)$,

$$
\rho(\sigma_0) = \begin{pmatrix} q & 1 \\ 0 & -q^{-1} \end{pmatrix},
\qquad
\rho(\sigma_1) = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q \end{pmatrix},
$$

which satisfies the braid relation and the Hecke relation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$. Write $\chi(w) = \operatorname{tr}\rho(w)$ for a braid word $w$, and $\bar w$ for the word with every letter replaced by its inverse.

**Proposition.** *For every word $w$ in $\sigma_0^{\pm 1}, \sigma_1^{\pm 1}$,*

$$
\chi(\bar w)(q) = (-1)^{|w|}\, \chi(w)(-q^{-1}).
$$

*On the ruled lepton words $e = \sigma_0\sigma_1\sigma_0$, $\mu = \sigma_0^4\sigma_1^{-1}$ and $\tau = \sigma_0^2\sigma_1^{-1}\sigma_0\sigma_1^{-1}$,*

$$
\chi(e) = 0, \qquad
\chi(\mu) = -\chi(\bar\mu) = -\frac{(q^2-1)(q^4+q^2+1)(q^4-q^2+1)}{q^5}, \qquad
\chi(\tau) = -\chi(\bar\tau) = \frac{(q^2-1)(q^8-q^6+q^4-q^2+1)}{q^5}.
$$

*Hence for every $q > 1$,*

$$
\chi(\mu) < 0 < \chi(\bar\mu), \qquad \chi(\bar\tau) < 0 < \chi(\tau).
$$

*Proof.* Conjugation by $\operatorname{diag}(1,-1)$ carries $\rho(\sigma_i^{-1})(q)$ to $-\rho(\sigma_i)(-q^{-1})$. This holds letter by letter, so it holds for products, and taking the trace gives the mirror law. The three values are direct products of $2\times 2$ matrices. For $q > 1$ each factor of the two numerators is positive: $q^2 - 1 > 0$; $q^4 - q^2 + 1 = (q^2-1)^2 + q^2$; and $q^8 - q^6 + q^4 - q^2 + 1 = q^6(q^2-1) + q^2(q^2-1) + 1$. $\square$

The confinement condition of [`def:iterated-confinement-layer`](../molecular-construction/iterated-confinement-layer.md) asks for $\chi \ge 0$ on this block. On each heavier lepton word it keeps exactly one chirality, but not the same one: it keeps the ruled $\tau$ and the mirror of the ruled $\mu$. By the convention of [`sec:knot-notation-convention`](../braids-and-knots/knot-notation-convention.md), mirroring a lepton word gives its antiparticle. The electron word lies on the boundary $\chi = 0$. The statement holds for every $q > 1$, so it does not depend on the value of $q_0$.
