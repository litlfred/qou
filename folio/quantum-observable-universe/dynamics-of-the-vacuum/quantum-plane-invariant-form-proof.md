The elements $x$ with $\beta(x \cdot w) = \epsilon(x)\beta(w)$ for all $w$ form a subalgebra of $U$, because $\epsilon$ is multiplicative. So invariance can be tested on the generators, and each generator gives four equations on the basis of $V \otimes V$.

*Part 1, the conditions are necessary.* Apply $F$, with $\epsilon(F) = 0$. From $\Delta F = F \otimes 1 + K^{-1} \otimes F$,
$$
  F(u \otimes u) = v \otimes u + q^{-1}\,u \otimes v, \qquad F(u \otimes v) = v \otimes v .
$$
So $\beta(v, u) = -q^{-1}\beta(u, v)$ and $\beta(v, v) = 0$. Apply $K$, with $\epsilon(K) = 1$: $K(u \otimes u) = q^2\,u \otimes u$ gives $(q^2 - 1)\beta(u, u) = 0$.

*Part 1, the conditions suffice.* For $F$, the two remaining basis vectors $v \otimes u$ and $v \otimes v$ go to $q\,v \otimes v$ and to $0$, so $\beta$ vanishes on them. The elements $K^{\pm1}$ fix $u \otimes v$ and $v \otimes u$, they multiply $u \otimes u$ by $q^{\pm2}$, where $q^{\pm2}\beta(u, u) = \beta(u, u)$, and they multiply $v \otimes v$ by $q^{\mp2}$, where $\beta(v, v) = 0$. For $E$, put $a = c\,(q - q^{-1})$. Then
$$
  E(v \otimes v) = a\,(q^{-1}\,u \otimes v + v \otimes u), \qquad E(u \otimes v) = a\,u \otimes u, \qquad E(v \otimes u) = aq\,u \otimes u, \qquad E(u \otimes u) = 0 .
$$
The form $\beta$ vanishes on the first element by the second condition. It vanishes on the next two because $a = c\,q^{-1}(q^2 - 1)$ and $(q^2 - 1)\beta(u, u) = 0$.

*Part 2.* The form $\varepsilon_q$ satisfies the three conditions.

*Part 3.* If $q^2 - 1$ is no zero divisor, the third condition says $\beta(u, u) = 0$, and then $\beta = \beta(u, v)\,\varepsilon_q$ by the other two. Conversely, let $(q^2 - 1)a = 0$. The form with $\beta(u, u) = a$ and the value $0$ on the other pairs of basis vectors is invariant by part 1. If it is $r\,\varepsilon_q$, then $a = r\,\varepsilon_q(u, u) = 0$. $\square$
