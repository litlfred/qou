*Let $k$ be a commutative ring and $h \in k$. Let $\sigma_0, \sigma_1$ in a $k$-algebra satisfy $\sigma_i^2 = h\sigma_i + 1$ and $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$, so that $\sigma_i^{-1} = \sigma_i - h$. For a unit $u \in k^\times$ put*

$$
  R_i(u) = (u - u^{-1})\,\sigma_i + u^{-1}h = u\,\sigma_i - u^{-1}\sigma_i^{-1} .
$$

1. *For all units $u, v$,*
$$
  R_0(u)\,R_1(uv)\,R_0(v) = R_1(v)\,R_0(uv)\,R_1(u) .
$$

*Let $V$ be a $k$-module with a finite basis, $P$ the swap of $V \otimes V$, and $\sigma$ an operator on $V \otimes V$ with $\sigma^2 = h\sigma + 1$ that satisfies the braid relation on $V^{\otimes 3}$. Write $\mathcal{R}(u) = P\bigl((u - u^{-1})\sigma + u^{-1}h\bigr)$. On the chain $V^{\otimes n}$, with an auxiliary copy of $V$ numbered $0$, define the transfer matrix*

$$
  t(u) = \operatorname{tr}_0\, \mathcal{R}_{0n}(u) \cdots \mathcal{R}_{02}(u)\,\mathcal{R}_{01}(u) .
$$

2. *$t(u)\,t(v) = t(v)\,t(u)$ for every $n$ and all units $u, v$.*
3. *Let $n \geq 2$, and let $\sigma_{i,i+1}$ be $\sigma$ on sites $i, i+1$, with site $n + 1$ read as site $1$. For $\varepsilon \in k$ with $\varepsilon^2 = 0$,*
$$
  t(1 + \varepsilon) = h^n S + \varepsilon\, h^{n-1}\, S\, H, \qquad H = \sum_{i=1}^{n} \bigl(\sigma_{i,i+1} + \sigma_{i,i+1}^{-1}\bigr),
$$
*where $S(v_1 \otimes \cdots \otimes v_n) = v_n \otimes v_1 \otimes \cdots \otimes v_{n-1}$ is the cyclic shift.*
4. *If $h$ is not a zero divisor in $k$, then $H$ commutes with every $t(u)$.*

*Jimbo's operator \cite{jimbo1986} on a free module of any finite rank satisfies the hypotheses on $\sigma$, with $h = q - q^{-1}$ for any unit $q$.*

**Proof.** *Part 1.* Write $R_i(u) = \alpha(u)\sigma_i + \beta(u)$ with $\alpha(u) = u - u^{-1}$ and $\beta(u) = u^{-1}h$, and expand both sides. The cubic terms agree by the braid relation, and the terms in $\sigma_0\sigma_1$ and $\sigma_1\sigma_0$ cancel. The terms in $\sigma_0^2$ and $\sigma_1^2$ reduce by the quadratic relation. What is left is a multiple of $\sigma_0 - \sigma_1$, whose coefficient is $h^2u^{-1}v^{-1}$ times $(u - u^{-1})(v - v^{-1}) + (v - v^{-1})u^{-1} + (u - u^{-1})v^{-1} - (uv - u^{-1}v^{-1}) = 0$. The same computation works with $u, u^{-1}$ replaced by any two commuting parameters $a, b$, that is, for $(a - b)\sigma_i + bh$. No division is used, which matters below.

*Part 2.* Moving the swaps to the left turns part 1 into $\mathcal{R}_{00'}(u/v)\,\mathcal{R}_{0j}(u)\,\mathcal{R}_{0'j}(v) = \mathcal{R}_{0'j}(v)\,\mathcal{R}_{0j}(u)\,\mathcal{R}_{00'}(u/v)$ for two auxiliary copies $0, 0'$ and a site $j$. Factors at different sites with different auxiliary copies commute, so $\mathcal{R}_{00'}(u/v)$ can be carried through the whole product site by site. It therefore exchanges the two ordered products whose traces are $t(u)$ and $t(v)$. The double trace over $0$ and $0'$ is cyclic for $\mathcal{R}_{00'}$, and $\mathcal{R}_{00'}(w)$ has an inverse up to the scalar $c(w) = h^2 - (w - w^{-1})^2$. This gives $c(u/v)\,\bigl(t(u)t(v) - t(v)t(u)\bigr) = 0$.

The scalar $c(u/v)$ may be zero or a zero divisor. So work first over $k[X]$, with the pairs $(u, u^{-1})$ and $(v, v^{-1})$ replaced by $(u + X, u^{-1})$ and $(v, v^{-1} + X)$. The scalar becomes a polynomial in $X$ with leading term $-X^4$, which is never a zero divisor, so the two transfer matrices commute over $k[X]$. Setting $X = 0$ gives the claim for all $u$ and $v$.

*Part 3.* Since $(1 + \varepsilon)^{-1} = 1 - \varepsilon$, we have $\mathcal{R}(1 + \varepsilon) = P\bigl(h + \varepsilon(\sigma + \sigma^{-1})\bigr)$. At order zero the trace is $h^n \operatorname{tr}_0 P_{0n} \cdots P_{01}$. Carrying $P_{0n}$ to the right gives $P_{n,n-1} \cdots P_{n,1}\operatorname{tr}_0 P_{0n}$, and $\operatorname{tr}_0 P_{0n} = 1$. The remaining product of swaps is $S$. At first order one factor $P_{0j}$ is followed by $\sigma_{0j} + \sigma_{0j}^{-1}$. For $j \geq 2$ the next swap $P_{0,j-1}$ turns it into the same operator on sites $j - 1, j$, which commutes with the swaps that are left. For $j = 1$ there is no next swap, and the trace turns the term into the one on sites $n, 1$, which closes the chain.

*Part 4.* Part 2 holds over every commutative ring, so it applies over $k[\varepsilon]/(\varepsilon^2)$ to $t(1 + \varepsilon)$ and $t(u)$. The coefficient of $\varepsilon$ says that $h^{n-1} S H$ commutes with $t(u)$. The shift $S$ also commutes with $t(u)$, by the argument of part 2 applied to the swaps in place of the second product, and $S$ is invertible. Hence $h^{n-1}\,(H\,t(u) - t(u)\,H) = 0$, and $h$ can be cancelled because $V^{\otimes n}$ is free. $\square$

*The braid limit.* Since $u^{-1}R_i(u) = \sigma_i - u^{-2}\sigma_i^{-1}$, letting $u \to \infty$ recovers the Hecke generator $\sigma_i$, and $R_i(1) = h$ is a scalar. The [transfer matrix](#def:transfer-matrix-operator) of this chapter is this braid limit, without a spectral parameter. The operator $H$ is the Temperley–Lieb Hamiltonian of the periodic chain.
