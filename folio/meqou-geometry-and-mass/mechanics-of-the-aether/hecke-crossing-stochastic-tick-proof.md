Write $p = q^{-2}$.

*(a)* The column sums and the determinant are read off. By Cayley–Hamilton $T^2 = (1 - p)\,T + p$; multiply by $q^2$. If $T = S^2$, then $\det T = (\det S)^2 \ge 0$ in an ordered ring. But $\det T = -(q^{-1})^2 < 0$.

*(b)* Everything happens inside the set of states that have the same entries in some order. For two sites this is a pair $\{(a,b),(b,a)\}$ with $a > b$, or a single state $(a,a)$. On $(a,a)$ the step does nothing, so $E = 1$ there, and the relation reads $q^2 = (q - q^{-1})q + 1$. On a pair, $(Ef)(a,b) = f(b,a)$ and $(Ef)(b,a) = p f(a,b) + (1-p) f(b,a)$. This is the transpose of $T$, so (a) applies.

For the braid relation take three states $a, b, c$ and compare the two sides at $(a,b,c)$. Both are combinations of the values of $f$ at the permutations of $(a,b,c)$, and which of the three cases of $E$ applies at each step depends only on the order of $a, b, c$. If they decrease, all exchanges have weight $1$, and both sides are $f(c,b,a)$. In each of the other orders both sides are written out, and they agree as polynomials in $p$. The set $\Omega$ enters only through the order of three of its elements.

*(c)* On $(a,a)$ both sides are $2$. On a pair with $a > b$, $PEP$ is $E$ with the two states exchanged, so $E + PEP$ has diagonal entries $1 - p$ and off-diagonal entries $1 + p$.

For the monotone map take $a, b \in \Omega$. If $\pi(a) \ne \pi(b)$, then $\pi(a), \pi(b)$ are in the same order as $a, b$, and both sides have the same case of $E$. If $\pi(a) = \pi(b)$, exchanging $a$ and $b$ does not change $f(\pi(a), \pi(b))$, and the weights of moving and staying add to $1$, so both sides are $f(\pi(a), \pi(a))$.

*(d)* $\dfrac{q^2-1}{2(q^2+1)} - \dfrac{q-1}{2q} = \dfrac{(q-1)\bigl(q(q+1) - (q^2+1)\bigr)}{2q(q^2+1)} = \dfrac{(q-1)^2}{2q(q^2+1)}$. A unit times $(q-1)^2$ is $0$ only if $(q-1)^2$ is, and in an ordered field $2$ and $q^2+1$ are positive, hence units. $\square$
