Let $R$ be a commutative ring and $d \in R$. Let $E = R[x]/(x^2 - d\,x + 1)$, a free module of rank two, with $x^{-1} = d - x$, and let $c$ be the conjugation of $E$ that exchanges $x$ and $x^{-1}$. For $d = q + q^{-1}$ the roots of the polynomial are $q$ and $q^{-1}$. Let $N$ be multiplication by $x - x^{-1}$, and for $e \in E$ let $W_e$ be the map $v \mapsto e\,c(v)$. Call $N$ the *neutral* map and the $W_e$ the *charged* maps.

1. **Exchange.** $c\,x = x^{-1} c$ and $c\,N = -N\,c$ as maps on $E$.
2. **Triplet.** The $R$-span of $N$ and the $W_e$ is closed under commutators:
   $$
     [N, W_e] = W_{2(x - x^{-1})e}, \qquad [W_e, W_f] = (e_1 f_0 - e_0 f_1)\,N,
   $$
   where $e = e_0 + e_1 x$ and $f = f_0 + f_1 x$.
3. **What commutes with $x$ and $c$.** If $2$ is not a zero divisor in $R$, an $R$-linear map of $E$ that commutes with multiplication by $x$ and with $c$ is multiplication by an element of $R$. Here $c = W_1$, and $N$ is multiplication by $2x - d$. If $2$ is not a zero divisor, an $R$-linear map that commutes with every $W_e$ is also multiplication by an element of $R$.
