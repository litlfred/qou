*(a)* The relation $h(EF - FE) = K - K^{-1}$ holds on $V^{\otimes n}$, and $C_n$ commutes with $E$, $F$ and $K$ ([the previous proof](#prf:casimir-polynomial-n-strands)). On a vector $w$ of weight $j$, this relation and the definition of $C_n$ give
$$
  h^2EFw = h^2FEw + h(q^j - q^{-j})w = \bigl(C_n - q^{j+1} - q^{-j-1} + (q - q^{-1})(q^j - q^{-j})\bigr)w = (C_n - c_{j-2})\,w ,
$$
because $c_{j-2} = q^{j-1} + q^{1-j}$. The vector $F^mv$ has weight $j - 2m$. So $h^2EF\,(F^mv) = (C_n - c_{j-2-2m})F^mv$. Apply $h^{2m}E^m$, which commutes with $C_n$, and use induction on $m$.

*(b)* *$\Phi_m$ is a left inverse on weight $m$.* Let $v$ have weight $m$. By (a) with $j = m$, $\Phi_mF^mv = G_m\,Q(C_n)\,v$ with $Q(X) = \prod_{i=0}^{m-1}(X - c_{m-2-2i})$. The indices $b = m-2-2i$ run from $m - 2$ down to $-m$. If $n - 2k \ge m$, then $n - 2k > b$ and $n - 2k + b + 2 \ge 2$, so each $c_{n-2k} - c_b$ is a unit (see [the previous proof](#prf:casimir-polynomial-n-strands)), and $G_m$ is defined. On the image of $p_k$ the operator $Q(C_n)$ is the number $Q(c_{n-2k})$. Hence
$$
  G_m\,Q(C_n)\,v = \sum_{k\,:\;n-2k \ge m} p_kv .
$$
The missing terms are zero: let $n - 2k < m$ and $w = p_kv$. Then $w$ has weight $m$ and $C_nw = c_{n-2k}w$. If $w \ne 0$, let $r$ be the largest number with $E^rw \ne 0$. This vector is killed by $E$ and has weight $m + 2r$, so $C_n$ acts on it by $c_{m+2r}$. But $c_{n-2k} - c_{m+2r}$ is a unit, since $n - 2k < m + 2r$ and $n - 2k \ge 0$. This is a contradiction. So the sum is $\sum_k p_kv = v$.

*$\Phi_m$ is a right inverse on weight $-m$.* Exchange $E$ with $F$ and $K$ with $K^{-1}$. This keeps the relations and $C_n$, hence also $G_m$. A vector $u$ of weight $-m$ has weight $m$ for the exchanged action, so the first part gives $h^{2m}G_mE^m$ with $E$ and $F$ exchanged, that is $h^{2m}\,G_m\,F^mE^mu = u$. Since $G_m$ commutes with $F$, this is $F^m\Phi_mu = u$. Finally, $F^m$ lowers the weight by $2m$ and $\Phi_m$ raises it by $2m$, so they map the two spaces into each other.

*(c)* The spaces $V^{\otimes n}[\pm m]$ are free with bases among the products of $e_0$ and $e_1$. By (b), $X$ on $V^{\otimes n}[-m]$ is $F^m\,(X|_{V^{\otimes n}[m]})\,\Phi_m$, a conjugate of $X$ on $V^{\otimes n}[m]$. $\square$
