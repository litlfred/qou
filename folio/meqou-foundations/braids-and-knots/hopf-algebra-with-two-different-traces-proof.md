**The module is finitely generated.** By $K X = s X K$ every product of generators is a power of $s$ times some $X^i K^j$. By the other two relations the $X^i K^j$ with $0 \le i < r$ and $0 \le j < 4r$ span $B$.

**Gaussian binomials.** Let $\binom{r}{k}_p$ be the Gaussian binomial, a polynomial in $p$ with integer coefficients. For $0 < k < r$ it is zero at $p = s^2$. Let $\zeta$ be a primitive $2r$-th root of unity in $\mathbb{C}$. Then $\zeta^2$ is a primitive $r$-th root of unity. From $(p^k - 1) \binom{r}{k}_p = (p^r - 1) \binom{r-1}{k-1}_p$ we see that $\binom{r}{k}_p$ is zero at $p = \zeta^2$. So the polynomial $\binom{r}{k}_{x^2}$ in $x$ is divisible by $\Phi_{2r}(x)$ in $\mathbb{Z}[x]$, and it is zero at $x = s$. In the same way $s^{2r} = 1$.

**The coproduct.** We check that $\Delta(K)$ and $\Delta(X)$ satisfy the relations of $B$. First,
$$
  \Delta(K)\,\Delta(X) = K X \otimes K^2 + 1 \otimes K X = s\,(X K \otimes K^2 + 1 \otimes X K) = s\,\Delta(X)\,\Delta(K) ,
$$
and $\Delta(K)^{4r} = 1$. Let $Y = X \otimes K$ and $Z = K^{-1} \otimes X$. We have $K^{-1} X = s^{-1} X K^{-1}$ and $X K = s^{-1} K X$. So $Z Y = K^{-1} X \otimes X K = s^{-2}\,X K^{-1} \otimes K X = s^{-2}\,Y Z$, that is $Y Z = s^2 Z Y$. By the $q$-binomial theorem
$$
  \Delta(X)^r = (Z + Y)^r = \sum_{k=0}^{r} \binom{r}{k}_{\! s^2}\, Z^k\,Y^{\,r - k} .
$$
The terms with $0 < k < r$ are zero by the previous step. The other two are zero because $X^r = 0$. So $\Delta$ is an algebra homomorphism. It is coassociative, because on the generators both sides are $K \otimes K \otimes K$ and $X \otimes K \otimes K + K^{-1} \otimes X \otimes K + K^{-1} \otimes K^{-1} \otimes X$. The counit respects the relations, and $(\varepsilon \otimes 1) \Delta$ and $(1 \otimes \varepsilon) \Delta$ are the identity on the generators.

**The antipode.** We want an algebra homomorphism $\gamma$ from $B$ to the opposite algebra. For the first relation we need $\gamma(X) \gamma(K) = s\,\gamma(K) \gamma(X)$, and indeed $-s X K^{-1} = s \cdot K^{-1} (-s X)$. The other two relations are clear. The two rules $\sum \gamma(a_{(1)})\,a_{(2)} = \varepsilon(a) = \sum a_{(1)}\,\gamma(a_{(2)})$ hold for products if they hold for the factors. They are clear for $K$, and for $X$ they say
$$
  -s\,X K + K X = 0 , \qquad X K^{-1} - s\,K^{-1} X = 0 .
$$
So $B$ is a Hopf algebra.

**The conditions (1).** As $\gamma$ reverses products, $\gamma^2$ is an algebra homomorphism, and so is $a \mapsto w a w^{-1}$. On $K$ both are the identity. On $X$ we have $\gamma^2(X) = s^2 X$ and $K^2 X K^{-2} = s^2 X$. The other three conditions are clear for $w = K^2$.

**The condition (2).** On $V$ we have $X = 0$ and $K^{4r} = 1$, so $V$ is a $B$-module, and $\theta = K^{-2}$ commutes with $X$ and $K$. The first trace is $\mathrm{tr}(K^{-2} K^2) = \mathrm{tr}(1) = 4r$. The second one is $\mathrm{tr}(K^{-4})$. As $r \ge 2$, $4$ is not zero in $\mathbb{Z}/4r$. So $K^{-4}$ permutes the basis without a fixed element, and its trace is $0$. As $4r \ne 0$ in $F$, the two traces are different.

**The last remarks.** In an integral domain of characteristic zero the roots of $\Phi_{2r}$ are the primitive $2r$-th roots of unity. For a module of rank $1$ with $X = 0$ and $K = \zeta$ the traces of $w$ and $w^{-1}$ are $\zeta^2$ and $\zeta^{-2}$, and they are equal only if $\zeta^4 = 1$. $\blacksquare$
