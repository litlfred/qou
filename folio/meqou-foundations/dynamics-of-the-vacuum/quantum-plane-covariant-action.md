Let $R$ be a commutative ring and $q \in R$ a unit with inverse $q^{-1}$. The **:defterm[quantum plane]{#quantum-plane}** is the $R$-algebra
$$
  \mathcal{O}_q = R\langle u, v\rangle \big/ (uv - q\,vu).
$$
The **:defterm[covariant action]{#quantum-plane-covariant-action}** of $\mathcal{U}_q(\mathfrak{sl}_2)$ on $\mathcal{O}_q$ consists of the $R$-algebra automorphisms $K, K^{-1}$ and the $R$-linear maps $E, F$ given on the generators by
$$
  K u = q^{-1} u,\quad K v = q\,v,\qquad E u = v,\quad E v = 0,\qquad F u = 0,\quad F v = u,
$$
and extended to products by the twisted Leibniz rules
$$
  E(xy) = x\,E(y) + E(x)\,K(y), \qquad F(xy) = F(x)\,y + K^{-1}(x)\,F(y).
$$
The two rules are the coproduct $\Delta(E) = E \otimes K + 1 \otimes E$, $\Delta(F) = F \otimes 1 + K^{-1} \otimes F$ followed by multiplication.
