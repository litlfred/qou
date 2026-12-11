*Let $R$ be a commutative ring, $h \in R$, and let $\sigma$ in an $R$-algebra satisfy $\sigma^2 = h\sigma + 1$. For $c, d \in R$ the [transfer matrix](#def:transfer-matrix-operator) $T = c\sigma + d$ satisfies*

$$
  T^2 = (ch + 2d)\,T - (d^2 + cdh - c^2),
$$

*so its powers obey the second-order linear difference equation*

$$
  T^{n+2} = (ch + 2d)\,T^{n+1} - (d^2 + cdh - c^2)\,T^{n} \qquad (n \ge 0).
$$

*When $h = q - q^{-1}$ for a unit $q$, the characteristic roots are $cq + d$ and $d - cq^{-1}$, the values of $T$ under the two characters $\sigma \mapsto q$ and $\sigma \mapsto -q^{-1}$.*

**Proof.** Everything follows from one fact: $\sigma$ is annihilated by the quadratic $x^2 - hx - 1$, so any polynomial in $\sigma$ reduces to a linear one, and $T = c\sigma + d$, being linear in $\sigma$, inherits a quadratic relation of its own. Expanding gives $T^2 = c^2\sigma^2 + 2cd\,\sigma + d^2$, and substituting $\sigma^2 = h\sigma + 1$ turns this into $(c^2h + 2cd)\sigma + c^2 + d^2$. Rewriting $c\sigma$ as $T - d$ shows that this equals $(ch + 2d)T - (d^2 + cdh - c^2)$, the first display. Only the ring axioms and the quadratic for $\sigma$ are used, so the identity holds in any algebra over any commutative ring.

The recurrence is the quadratic multiplied by $T^n$: since $T^n$ commutes with $T$ and with scalars, $T^{n+2} = T^n \cdot T^2 = (ch + 2d)\,T^{n+1} - (d^2 + cdh - c^2)\,T^n$.

The roots of the characteristic polynomial $t^2 - (ch + 2d)t + (d^2 + cdh - c^2)$ are where a character of the algebra can send $T$. A character sends $\sigma$ to a scalar $s$ with $s^2 = hs + 1$, hence sends $T$ to $cs + d$, and multiplying $s^2 = hs + 1$ by $c^2$ shows that $cs + d$ is a root. For $h = q - q^{-1}$ both $q$ and $-q^{-1}$ solve $s^2 = hs + 1$, because $q \cdot q^{-1} = 1$; these are the characters $\sigma \mapsto q$ and $\sigma \mapsto -q^{-1}$. The corresponding values are $cq + d$ and $d - cq^{-1}$; their sum is $c(q - q^{-1}) + 2d = ch + 2d$, and their product $cqd - c^2 qq^{-1} + d^2 - cdq^{-1}$ equals $d^2 + cdh - c^2$ once $qq^{-1} = 1$ is used. A monic quadratic is determined by the sum and product of its roots, so these two values are its roots. $\square$

For $T = \sigma$ the solution is $\sigma^n = a_n\sigma + a_{n-1}$, where $a_{-1} = 1$, $a_0 = 0$ and $a_{n+1} = h\,a_n + a_{n-1}$; induction on $n$ gives $(q + q^{-1})\,a_n = q^n - (-q^{-1})^n$, so $a_n = \bigl(q^n - (-q^{-1})^n\bigr)/(q + q^{-1})$ wherever $q + q^{-1}$ is invertible. A transfer matrix is therefore a finite-step operator in the sense of difference equations: its powers are fixed by two initial values and the two Hecke eigenvalues.
