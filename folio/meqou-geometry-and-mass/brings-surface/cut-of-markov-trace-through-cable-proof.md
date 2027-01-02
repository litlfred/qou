*Step 1: remove the strands on the right.* For each $m$ there is a linear map $\mathsf{E}\colon H_{1..m+1} \to H_{1..m}$, Ocneanu's conditional expectation, with $\mathsf{E}(x) = x$ and $\mathsf{E}(x\,\sigma_m\,y) = z\,xy$ for $x, y \in H_{1..m}$. It satisfies $\operatorname{tr}\circ\mathsf{E} = \operatorname{tr}$ and $\mathsf{E}(xy) = x\,\mathsf{E}(y)$ for $x \in H_{1..m}$, and it maps $H_{n..m+1}$ into $H_{n..m}$ for $n \le m$. Apply it to $b$ for $m = M - 1, \dots, N$. We get an element $b' \in H_{n..N}$ of the cable with
$$
  \operatorname{tr}(c\,b) = \operatorname{tr}(c\,b') \qquad\text{for all } c \in H_{1..N} .
$$

*Step 2: expand on the cable.* By the two conditions there are $\mu_k \in R$ with $e_{00}\,b'e_{k0}\,e_{00} = \mu_k\,e_{00}$. Since $e_{kk} = e_{k0}\,e_{00}\,e_{0k}$,
$$
  e_{00}\,b' = \sum_ke_{00}\,b'e_{kk} = \sum_k\mu_k\,e_{0k} .
$$

*Step 3: take traces.* Since $\operatorname{tr}(xy) = \operatorname{tr}(yx)$, we have $\operatorname{tr}(e_{ki}) = \operatorname{tr}(e_{k0}\,e_{0i}) = \operatorname{tr}(e_{0i}\,e_{k0}) = \delta_{ik}\operatorname{tr}(e_{00})$. So
$$
  \operatorname{tr}(e_{k0}\,b) = \operatorname{tr}(e_{k0}\,e_{00}\,b') = \sum_i\mu_i\operatorname{tr}(e_{ki}) = \mu_k\operatorname{tr}(e_{00}),
  \qquad
  \operatorname{tr}(a\,e_{00}\,b) = \operatorname{tr}(a\,e_{00}\,b') = \sum_k\mu_k\operatorname{tr}(a\,e_{0k}) .
$$
Multiply the second equation by $\operatorname{tr}(e_{00})$ and insert the first.

*The matrix units.* Let $q^{2m} - 1$ be a unit for every $m \ge 1$. The Jucys–Murphy elements of the cable commute, and their joint eigenvalues $q^{2c}$ are given by the contents $c$ of the boxes, in the order in which a standard tableau is filled. Different tableaux give different lists of contents, and the differences of the eigenvalues are units. So there is an idempotent $p_t$ for each standard tableau $t$. Two tableaux of the same shape are connected by exchanges of consecutive entries $i$, $i + 1$ that lead from one standard tableau to another, and each such exchange gives elements between the two idempotents that are inverse to each other after scaling. Products of these elements are the $e_{ij}$. Each $p_t$ is primitive, in the sense that $p_t\,y\,p_t \in R\,p_t$. This is the second condition. The sum of the $p_t$ over all tableaux of shape $\lambda$ is central, and this gives the first. These facts are classical \cite{jones1987, ram2003}. $\square$
