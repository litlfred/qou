The [real case](#cor:descartes-knot-eigenbasis) uses the order on $\mathbb{R}$. Here the argument is that every number one has to divide by is a product of units. The hypothesis covers $1 \le k \le \max(n, 2)$, so the [decomposition of the tensor tower](#meqou-foundations:prop:knot-eigenbasis-complete) applies.

*Decomposition.* That result gives the isomorphism of item 1, the vanishing of $V_\lambda$ for more than two rows, all endomorphisms of $V_\lambda$, and for $\ell(\lambda) \le 2$ a basis $v, Fv, \ldots, F^d v$ with $d = \lambda_1 - \lambda_2$, $Ev = 0$ and $K F^k v = q^{d - 2k} F^k v$. A free module of rank $d + 1 \geq 1$ over $R \neq 0$ is not zero.

*The two images.* The element $K$ acts on the span of the words with $r$ letters $e_-$ by $q^{n - 2r}$. The differences of these scalars are units, so the projection $P_r$ onto this span is a polynomial in $K$. A Cartan element of $U_q(\mathfrak{gl}_2)$ acts on $V$ by a diagonal matrix with entries $c_+, c_-$, hence on $V^{\otimes n}$ by $\sum_r c_+^{\,n - r} c_-^{\,r} P_r$. So it lies in the image of $U_q(\mathfrak{sl}_2)$. The remaining generators $E$ and $F$ are the same for both.

*The quantum trace is a Markov trace.* Let $\operatorname{qTr}_n(x) = \operatorname{Tr}(K^{\otimes n} x)$ for $x \in H_n(q)$, where $K$ acts on $V$ with eigenvalue $q^{-1}$ on the first basis vector and $q$ on the second. It is cyclic, because $K^{\otimes n}$ commutes with $H_n(q)$. If $x \in H_n(q)$ is viewed in $H_{n+1}(q)$, it does not act on the last factor, and the sum over the last letter gives
$$
  \operatorname{qTr}_{n+1}(x) = (q + q^{-1}) \operatorname{qTr}_n(x) .
$$
For $x \sigma_n$ fix the first $n$ letters of a basis word, the last of which is $a$, and sum over the letter $c$ in place $n + 1$. The generator $\sigma_n$ exchanges the last two letters, and adds the word itself with the coefficient $q$ if $a = c$, $q - q^{-1}$ if $a < c$, and $0$ if $a > c$. The exchanged word has another last letter than the original word if $a \neq c$, and $x$ does not change the last letter, so only the second part meets the diagonal. For $a$ the first letter the sum over $c$ is $q \cdot q^{-1} + (q - q^{-1}) \cdot q = q^2$, and for $a$ the second letter it is $q \cdot q = q^2$. Hence
$$
  \operatorname{qTr}_{n+1}(x \sigma_n) = q^2 \operatorname{qTr}_n(x) .
$$
So $\operatorname{qTr}_n / [2]^n$ is $1$ at the identity, cyclic, compatible with the inclusions, and has the Markov property with parameter $q^2/[2]$. Here $[2]$ is a unit because it divides $q^4 - 1$. These four properties determine a trace: an element of $H_{n+1}(q)$ is a combination of elements of $H_n(q)$ and products $x \sigma_n y$ with $x, y \in H_n(q)$, and on these the trace is known from the one on $H_n(q)$.

*The weights.* Compute $\operatorname{qTr}_n(x)$ in the decomposition of item 1. The operator $K$ acts on the factor $V_\lambda$ and $x$ on the factor $S_\lambda$, so the summand contributes $\operatorname{Tr}(K|_{V_\lambda})\, \chi_\lambda(x)$. By the weight basis,
$$
  \operatorname{Tr}(K|_{V_\lambda}) = q^{d} + q^{d-2} + \cdots + q^{-d} = [d + 1], \qquad d = \lambda_1 - \lambda_2 .
$$

*Detection.* At the identity $\chi_\lambda(1) = f^\lambda$. Since $q^{d}\,(q^2 - 1)\,[d+1] = q^{2(d+1)} - 1$ and $d + 1 \le n + 1$, the weight $[d + 1]$ is a unit. This is the only place that uses $k = n + 1$, for $\lambda = (n)$. It cannot be dropped: if $q^{2(n+1)} = 1$, then $[n + 1] = 0$ and the trace does not see the summand $(n)$. The integer $f^\lambda$ is positive, so it is nonzero in a field of characteristic $0$. In characteristic $p$ it can vanish: $f^{(2,1)} = 2$ is zero in characteristic $2$, although $V_{(2,1)} \neq 0$.

*Spanning.* An element of $\varinjlim V^{\otimes n}$ comes from some $v \in V^{\otimes n}$ at a single stage, and $v$ is the sum of its components in the two-row summands. This uses only that the transition maps are linear.

*Over a field.* The nonzero elements are the units, so the hypothesis says that $q^2$ is not a root of unity of order at most $n + 1$. A nonzero $V_\lambda$ on which all endomorphisms act is simple, and an element of the image that is $1$ on $V_\lambda$ and $0$ on $V_\mu$ shows that the two are not isomorphic. $\square$
