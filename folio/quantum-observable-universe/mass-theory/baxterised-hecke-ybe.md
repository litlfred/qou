*Let $K$ be a field, $h \in K$, and let $\sigma_0, \sigma_1$ in a $K$-algebra satisfy $\sigma_i^2 = h\sigma_i + 1$ and $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$. For $u \in K^\times$ put*

$$
  R_i(u) = (u - u^{-1})\,\sigma_i + u^{-1}h = u\,\sigma_i - u^{-1}\sigma_i^{-1} ,
$$

*where $\sigma_i^{-1} = \sigma_i - h$. Then for all $u, v \in K^\times$*

$$
  R_0(u)\,R_1(uv)\,R_0(v) = R_1(v)\,R_0(uv)\,R_1(u) .
$$

**Proof.** Write $R_i(u) = \alpha(u)\sigma_i + \beta(u)$ with $\alpha(u) = u - u^{-1}$ and $\beta(u) = u^{-1}h$. Expand both sides. The cubic terms agree by the braid relation, and the terms in $\sigma_0\sigma_1$ and $\sigma_1\sigma_0$ cancel. The terms in $\sigma_0^2$ and $\sigma_1^2$ reduce by the quadratic relation. What is left is a multiple of $\sigma_0 - \sigma_1$, whose coefficient is $h^2/(uv)$ times $(u - u^{-1})(v - v^{-1}) + (v - v^{-1})u^{-1} + (u - u^{-1})v^{-1} - (uv - u^{-1}v^{-1}) = 0$. $\square$

As $u \to \infty$, $u^{-1}R_i(u) \to \sigma_i$, so the braid limit recovers the Hecke generator, and $R_i(1) = h$ is a scalar. On the chain $V^{\otimes n}$ this gives a family of commuting transfer matrices $t(u) = \operatorname{tr}_0 R_{0n}(u)\cdots R_{01}(u)$, and their expansion at $u = 1$ gives commuting operators whose first term is the Temperley–Lieb Hamiltonian $\sum_i (\sigma_i + \sigma_i^{-1})$. These consequences are standard and are taken from the literature. The [transfer matrix](#def:transfer-matrix-operator) of this chapter is the braid limit, without a spectral parameter.
