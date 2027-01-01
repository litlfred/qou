If the condition holds, then by [the theorem on the trace radical](#thm:hecke-radical-is-tl-kernel) the radical is the kernel of $\sigma_i \mapsto q - e_i$. By item 4 of [the statement about photons](#meqou-standard-model:prop:photons-cannot-hear-tl-kernel) this kernel is the Temperley–Lieb ideal. So the condition is enough. We prove that it is needed.

*Notation.* Let $H_m$ be the Hecke algebra on $m + 1$ strands and $T_w$ its standard basis. Let $\tau$ be the linear map with $\tau(T_1) = 1$ and $\tau(T_w) = 0$ for $w \ne 1$. It satisfies $\tau(xy) = \tau(yx)$, and $x = 0$ if $\tau(xy) = 0$ for all $y$, because $\tau(T_wT_{v^{-1}}) = \delta_{w,v}$. Let $J_{k+1} = \sum_{i\le k}T_{(i\;k+1)}$ be the Jucys–Murphy elements, with $J_1 = 0$. By item 1 of [the Gram determinant of the Markov trace](#prop:markov-trace-gram-determinant)
$$
  \operatorname{tr}(x) = \tau(x\,P_m), \qquad P_m = \prod_{k=0}^m(1 + z\,J_{k+1}) ,
$$
and $P_m$ is central: $\tau(x\,yP_m) = \operatorname{tr}(xy) = \operatorname{tr}(yx) = \tau(yx\,P_m) = \tau(x\,P_my)$ for all $x$ and $y$, so $yP_m = P_my$. So $x$ is in the radical of $H_m$ if and only if $x\,P_m = 0$.

*The radical grows with the strands.* If $x \in H_m$ and $x\,P_m = 0$, then $x\,P_{m+1} = x\,P_m(1 + zJ_{m+2}) = 0$. So an element of the radical of $H_m$ is also in the radical of $H_{m+1}$.

*The symmetriser.* Let $\chi\colon H_m \to R$ be the algebra map with $\chi(\sigma_i) = q$, and let $X_m = \sum_wq^{\ell(w)}T_w$ over the permutations of $m + 1$ letters. Then $X_m\,y = \chi(y)\,X_m$ for all $y$. Indeed $X_m$ is a multiple $y'(1 + q\,\sigma_i)$ for each $i$, and $(1 + q\,\sigma_i)\,\sigma_i = q\,(1 + q\,\sigma_i)$ since $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$. Also
$$
  \chi(X_m) = \sum_wq^{2\ell(w)} = \{1\}\{2\}\cdots\{m+1\} .
$$

*The product $P_m$.* A transposition $(i\;k+1)$ has length $2(k + 1 - i) - 1$. So $\chi(J_{k+1}) = q + q^3 + \dots + q^{2k-1} = q\{k\}$. With $zq = q^4/(1 + q^2)$ we get
$$
  1 + z\,\chi(J_{k+1}) = \frac{1 + q^2 + q^4\{k\}}{1 + q^2} = \frac{\{k+2\}}{\{2\}} .
$$
The factor for $k = m$ shows that $\chi(P_m)$ is a multiple of $\{m+2\}$. Therefore, if $c \in R$ and $c\,\{m+2\} = 0$, then $c\,X_mP_m = c\,\chi(P_m)X_m = 0$, and $c\,X_m$ is in the radical of $H_m$.

*The end.* Let the radical of $H_n$ be the Temperley–Lieb ideal. The antisymmetriser of two neighbouring generators is $q^{-3}(uwu - u)$ with $u = q - \sigma_i$ and $w = q - \sigma_{i+1}$, and $\chi(u) = 0$. So $\chi$ is $0$ on the ideal, that is on the radical of $H_n$, and then also on the radical of $H_m$ for every $m \le n$. We show by induction on $m$ that $\{m + 2\}$ is not a zero divisor for $0 \le m \le n$. The elements $\{1\} = 1$ and $\{2\} = q(q + q^{-1})$ are units; this is the case $m = 0$. Let $m \ge 1$ and $c\,\{m+2\} = 0$. Then $c\,X_m$ is in the radical of $H_m$, so
$$
  0 = \chi(c\,X_m) = c\,\{1\}\{2\}\cdots\{m+1\} .
$$
By induction none of these factors is a zero divisor. So $c = 0$. $\square$
