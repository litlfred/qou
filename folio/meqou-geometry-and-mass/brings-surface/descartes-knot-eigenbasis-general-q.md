*Let $R$ be a commutative ring and $V = R^2$, with $H_n(q)$ acting on $V^{\otimes n}$ through Jimbo's $R$-matrix. Let $n \ge 1$, and let $q \in R$ be a unit such that $q^{2k} - 1$ is a unit for $1 \le k \le n + 1$. Write $[k] = (q^k - q^{-k})/(q - q^{-1})$ and $f^\lambda$ for the number of standard tableaux of shape $\lambda$. Then:*

1. *$V^{\otimes n} \cong \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \le 2} V_\lambda \otimes S_\lambda$ as a module over $U_q(\mathfrak{sl}_2)$ and $H_n(q)$. If $R \neq 0$, the multiplicity space $V_\lambda$ is zero exactly when $\ell(\lambda) > 2$.*
2. *$U_q(\mathfrak{gl}_2)$ and $U_q(\mathfrak{sl}_2)$ have the same image in $\operatorname{End}_R(V^{\otimes n})$. Every endomorphism of $V_\lambda$ is the action of an element of this image that is zero on the other $V_\mu$. For $\ell(\lambda) \le 2$ the module $V_\lambda$ is free of rank $\lambda_1 - \lambda_2 + 1$, with highest weight $\lambda_1 - \lambda_2$.*
3. *There is exactly one Markov trace on the tower $H_1(q) \subset H_2(q) \subset \cdots$ with parameter $q^2/[2] = q^3/(1 + q^2)$. On $H_n(q)$ it is the normalised quantum trace of $V^{\otimes n}$, and with $\chi_\lambda$ the character of $S_\lambda$,*
$$
  \mathrm{tr}_M(x) = \frac{\operatorname{Tr}\bigl(K^{\otimes n} x\bigr)}{[2]^n}
  = \sum_{\lambda \vdash n,\ \ell(\lambda) \le 2} \frac{[\lambda_1 - \lambda_2 + 1]}{[2]^n}\, \chi_\lambda(x) .
$$
4. *At the identity braid the $\lambda$-component of $\mathrm{tr}_M$ is a unit times the integer $f^\lambda$ if $\ell(\lambda) \le 2$, and $0$ otherwise. So it is nonzero exactly when $\ell(\lambda) \le 2$ and $f^\lambda \neq 0$ in $R$.*
5. *If the hypothesis on $q$ holds for every $n$, the summands of item 1 span the direct limit $\varinjlim V^{\otimes n}$, for any linear transition maps.*

*Over a field, every nonzero $q$ that is not a root of unity satisfies the hypothesis for all $n$. Then the nonzero $V_\lambda$ are simple and pairwise non-isomorphic over $U_q(\mathfrak{gl}_2)$ and over $U_q(\mathfrak{sl}_2)$. In characteristic $0$ the Markov trace at the identity braid detects every summand that occurs.*
