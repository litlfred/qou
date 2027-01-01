Let $\alpha = (\nabla_A q, L \wedge F^+)$ be the integrand of a vortex $\varrho$ in the archimedean model, $\hat{\tau}_n(\alpha)$ its descended part under the :refterm[descent projection]{#meqou-foundations:descent-involution}, and $\Sigma = \Sigma_0 \cup \bigcup_{i=1}^N D_i$ the blow-up decomposition of the [holonomy lemma](#lem:topological-mass-holonomy), with blow-up centres $p_i \in D_i$ that do not lie on $\Sigma_0$. Let $G$ be the structure group, with a length function $\lVert gh \rVert \leq \lVert g \rVert + \lVert h \rVert$. Assume hypotheses (a) to (e) of that lemma and:

- *(f)* the integral factors over the two parts of the integrand, $\mathrm{MI}\!\int_\Sigma \alpha = \mathrm{MI}\!\int_\Sigma \hat{\tau}_n(\alpha) \cdot \mathrm{MI}\!\int_\Sigma (\alpha - \hat{\tau}_n(\alpha))$, as in the [eigenspace decomposition](#lem:topological-mass-eigenspace-decomp);
- *(g)* the integral of the transient part is the ordered product of the integrals over the exceptional divisors, $\mathrm{MI}\!\int_\Sigma (\alpha - \hat{\tau}_n(\alpha)) = \prod_{i=1}^{N} \mathrm{MI}\!\int_{E_i} (\nabla_A q, L \wedge F^+)$, as in the [transient localisation](#lem:topological-mass-transient-localisation).

Then
$$
  \mathrm{MI}\!\!\int_\Sigma \alpha \;=\; \mathrm{Hol}_{\nabla_A}(\varrho_0; \mathfrak{G}) \cdot \prod_{i=1}^{N} \mathrm{MI}\!\!\int_{E_i} (\nabla_A q, L \wedge F^+)
$$
in $G$, and therefore
$$
  \Bigl\lVert \mathrm{MI}\!\!\int_\Sigma \alpha \Bigr\rVert \;\leq\; \bigl\lVert \mathrm{Hol}_{\nabla_A}(\varrho_0; \mathfrak{G}) \bigr\rVert + \sum_{i=1}^{N} \Bigl\lVert \mathrm{MI}\!\!\int_{E_i} (\nabla_A q, L \wedge F^+) \Bigr\rVert .
$$

The inequality can be strict under all of these hypotheses. In the model $G = (\mathbb{R}, +)$, with one centre and an integrand that contributes $1$ on the core and $-1$ at the centre, the left side is $0$ and the right side is $2$.

This is the archimedean counterpart of the [bound for the transcribed trace values](#prop:topological-mass-upper-bound). It is a second bound, for a second quantity: that $\lVert \mathrm{Hol}_{\nabla_A}(\varrho_0; \mathfrak{G}) \rVert$ is the norm of the descended trace, or that a divisor integral is bounded by a transient trace, is not claimed.
