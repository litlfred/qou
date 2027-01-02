For integers $a, b$,
$$
  c_a - c_b = q^{\,b+1}\,(q^{\,a-b} - 1)\,(1 - q^{-(a+b+2)}),
$$
so $c_a - c_b$ is a unit if $a \ne b$ and $a + b + 2 \ne 0$. In particular $c_{n-2k} - c_{n-2l}$ is a unit for $k \ne l$ in the range $0 \le k, l \le n/2$, and so is $2 - c_a = c_{-1} - c_a$ for $a \ge 0$.

**Lagrange projections.** If an operator $X$ satisfies $\prod_i (X - a_i) = 0$ with all differences $a_i - a_j$, $i \ne j$, units, then the operators $\prod_{j \ne i}(X - a_j)/(a_i - a_j)$ are idempotents with product zero for different $i$ and with sum $1$, and $X$ acts on the $i$-th by $a_i$. The sum is $1$ because a polynomial of degree less than $r$ that vanishes at $r$ points with unit differences is zero.

**The relations on $V^{\otimes n}$.** On $V$ the operator $EF - FE$ is $\mathrm{diag}(1, -1)$, so $h(EF - FE) = K - K^{-1}$ there. Since $h = q^{-1}(q^2 - 1)$ is a unit, [the bialgebra proposition](#meqou-foundations:prop:uq-sl2-bialgebra) with $c = h^{-1}$ carries this relation to $V^{\otimes n}$. So $C_n$ commutes with $E$, $F$ and $K$, as in [the previous proof](#prf:casimir-quadratic-one-more-strand).

**The value $2$ does not occur.** *If $C_nv = 2v$ for some $v \in V^{\otimes n}$, then $v = 0$.* The operator $C_n$ commutes with $K$, and $V^{\otimes n}$ is the direct sum of the spaces of weight $j$, on which $K = q^{j}$. So one may assume $Kv = q^jv$. Let $j \ge 0$ and suppose $v \ne 0$. Since $E^{n+1} = 0$ on $V^{\otimes n}$, there is a largest $r$ with $w = E^rv \ne 0$. Then $Ew = 0$ and $Kw = q^{j+2r}w$, so $C_nw = (q\,q^{j+2r} + q^{-1}q^{-j-2r})w = c_{j+2r}w$. Also $C_nw = 2w$, since $C_n$ commutes with $E$. As $2 - c_{j+2r}$ is a unit, $w = 0$, a contradiction. For $j < 0$ exchange $E$ with $F$ and $K$ with $K^{-1}$. This keeps the relations and the operator $C_n$, and $F^{n+1} = 0$, so the same argument applies.

**Induction on $n$.** For $n = 0$, $C_0 = q + q^{-1} = c_0$. Suppose the equation holds for $n$, and let $p_k$ be the projections on $V^{\otimes n}$. On the image of $p_k \otimes 1$ the operator $C_{n+1}$ is killed by $(X - c_{n-2k+1})(X - c_{n-2k-1})$ ([proposition](#prop:casimir-quadratic-one-more-strand)). The two numbers have a unit difference, so every polynomial that vanishes at both also kills $C_{n+1}$ there. Take
$$
  (X - 2)\prod_{0 \le l \le (n+1)/2} (X - c_{n+1-2l}) .
$$
It vanishes at $c_{n-2k+1}$ ($l = k$). It vanishes at $c_{n-2k-1}$, which is the factor $l = k + 1$ if $2k < n$ and equals $c_{-1} = 2$ if $2k = n$. Since the $p_k$ add to $1$, this polynomial kills $C_{n+1}$ on $V^{\otimes(n+1)}$. Its roots have unit differences, so there are Lagrange projections for them. The one for the root $2$ has its image in the vectors with $C_{n+1}v = 2v$, so it is zero. Hence the product without the factor $X - 2$ already kills $C_{n+1}$.

**The projections.** The statements on $p_k$ and $C_np_k$ are the Lagrange projections for $X = C_n$. By [the first proposition](#prop:jucys-murphy-sum-is-casimir), $(q^2 - 1)J\,p_k = (q^{n-1}c_{n-2k} - 1 - q^{-2})\,p_k$, and by part (b) of [the content-sum proposition](#prop:two-row-content-spin-casimir) the number in brackets is $q^2 - 1$ times the sum over the boxes of $(n-k, k)$. Divide by the unit $q^2 - 1$. $\square$
