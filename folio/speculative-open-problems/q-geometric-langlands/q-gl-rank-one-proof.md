The two sides are the same modules, described in two ways. A $\mathcal{D}_q$-module is an $R$-module with an operator $D$ and an invertible operator $x$. The operator $D$ alone makes it an $R[s]$-module, and the relation says how $x$ moves the polynomials in $D$.

**Moving $x$ past a polynomial.** For every $p \in R[s]$
$$
  p(D)\, x = x\, \sigma(p)(D) .
$$
This is the defining relation for $p = s$. It is clear for constants, it is additive in $p$, and it passes to products, so it holds for all $p$.

**Item 1.** By this formula a $\mathcal{D}_q$-module, with $s$ acting as $D$, is an $R[s]$-module with an automorphism $x$ of the required kind. A map between two such modules commutes with $s$ and $x$ exactly when it commutes with $D$, $x$ and $x^{-1}$, and these generate $\mathcal{D}_q$ over $R$. So the functor is fully faithful. Given $(M, x)$ on the spectral side, let $D$ act as $s$. Then $D(x m) = x(\sigma(s) \cdot m) = x(q D + 1) m$, so $M$ is a $\mathcal{D}_q$-module, and its image is $(M, x)$. So the functor is an equivalence.

**Item 2.** Consider $R[s] \to \delta_a$, $p \mapsto [p(D)]$. In $\delta_a$ we have $[c\,x] = a\,[c]$ for every operator $c$. With the formula, applied to $\sigma^{-1}(p)$,
$$
  x\,[p(D)] = [\sigma^{-1}(p)(D)\, x] = a\,[\sigma^{-1}(p)(D)] ,
$$
so the map is a map $\mathcal{O}(a) \to \mathbb{L}_q(\delta_a)$. In the same way $x^{-1}[p(D)] = a^{-1}[\sigma(p)(D)]$. So the image is stable under $x$, $x^{-1}$ and $D$. It contains $[1]$, and hence it is all of $\delta_a$. For injectivity let $\mathcal{D}_q$ act on $\mathcal{O}(a)$ by item 1. The operator $x - a$ sends the section $1$ to $a\,\sigma^{-1}(1) - a = 0$. So $c \mapsto c \cdot 1$ is defined on $\delta_a$, and it sends $[p(D)]$ to $p$. This is a left inverse of the map.

**Item 3.** Translation does not change $D$, and it multiplies $x$ by $b$. On the other side $\mathcal{O}(b) \otimes M \to M$, $p \otimes m \mapsto p\,m$, is an isomorphism of $R[s]$-modules. It takes $x \otimes x$ to $b\,\sigma^{-1}(p)\,x m = b\,x(p\,m)$. So the tensor product is $M$ with $x$ multiplied by $b$, and the two sides agree.

**Item 4.** By items 1 and 2 it is enough to show that $\mathcal{O}(a) \simeq \mathcal{O}(b)$ only for $a = b$. An isomorphism is multiplication by a unit $u$ of $R[s]$, and over a domain $u$ is a constant. That it commutes with $x$ means $a\,u = b\,\sigma^{-1}(u) = b\,u$. Since $u \neq 0$, we get $a = b$.

**Item 5.** The elements $x$ and $D$ of $\mathcal{D}_{f(q)}$ satisfy the relation of $\mathcal{D}_q$ over $R$, because $q$ acts there as $f(q)$. This gives the homomorphism, and $D^n \mapsto D^n$ gives its values on polynomials. On a $\mathcal{D}_{f(q)}$-module $M$ the operators $x$ and $D$ are the same over $R$ and over $R'$, and $\mathbb{L}$ only reads them. $\square$
