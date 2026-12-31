*Let $R$ be a commutative ring, $h \in R$, and let $\sigma$ in an $R$-algebra satisfy $\sigma^2 = h\sigma + 1$, as the braiding does under the [Hecke relation from the braiding](#prop:hecke-relations-from-braiding). For $c, d \in R$ the transfer element $T = c\sigma + d$ satisfies*

$$
  T^2 = (ch + 2d)\,T - (d^2 + cdh - c^2),
$$

*so its powers obey the second-order linear difference equation*

$$
  T^{n+2} = (ch + 2d)\,T^{n+1} - (d^2 + cdh - c^2)\,T^{n} \qquad (n \ge 0).
$$

*When $h = q - q^{-1}$ for a unit $q$, the characteristic roots are $cq + d$ and $d - cq^{-1}$, the values of $T$ under the two characters $\sigma \mapsto q$ and $\sigma \mapsto -q^{-1}$.*

**Proof.** The whole statement comes from one fact: $\sigma$ satisfies a quadratic, so the algebra $R[\sigma]$ is spanned by $1$ and $\sigma$, and every element of it, $T$ included, satisfies a quadratic of its own. To find it, expand $T^2 = c^2\sigma^2 + 2cd\,\sigma + d^2$ and use $\sigma^2 = h\sigma + 1$ to remove $\sigma^2$. This leaves $(c^2h + 2cd)\sigma + c^2 + d^2$. The right-hand side $(ch + 2d)(c\sigma + d) - (d^2 + cdh - c^2)$ expands to the same expression, because the $\sigma$ terms are $c^2h + 2cd$ on both sides and the constants are $cdh + 2d^2 - d^2 - cdh + c^2 = c^2 + d^2$. Multiplying the quadratic on the left by $T^n$ gives the recurrence, since $T^n$ commutes with $T$ and with the scalars.

For the roots, take $h = q - q^{-1}$. Then $x = q$ and $x = -q^{-1}$ both satisfy $x^2 = hx + 1$, so they are the two values a character of the relation can give to $\sigma$, and $T$ takes the values $cq + d$ and $d - cq^{-1}$ under them. Their sum is $c(q - q^{-1}) + 2d = ch + 2d$. Their product is $cdq - c^2 + d^2 - cdq^{-1} = d^2 + cdh - c^2$, where the only cancellation is $q \cdot q^{-1} = 1$. So they are the two roots of $X^2 - (ch + 2d)X + (d^2 + cdh - c^2)$, the characteristic polynomial of the recurrence. Everything uses only the ring operations and the inverse of the unit $q$; no division is needed. $\square$

For $T = \sigma$ the solution is $\sigma^n = a_n\sigma + a_{n-1}$ for $n \ge 1$, where $a_0 = 0$, $a_1 = 1$ and $a_{n+1} = h\,a_n + a_{n-1}$. Its closed form, in cleared form, is $(q + q^{-1})\,a_n = q^n - (-q^{-1})^n$; both hold over any commutative ring, by induction on $n$ from $\sigma^2 = h\sigma + 1$ and $h = q - q^{-1}$. A transfer matrix is therefore a finite-step operator in the sense of difference equations: its powers are fixed by two initial values and the two Hecke eigenvalues.

In the regular representation on the basis $(\sigma, 1)$, $T$ is the ring-first [Hecke transfer matrix operator](#def:hecke-transfer-matrix-operator) $T(h; c, d)$, which specializes in Volume 2 to the [transfer matrix](#meqou-standard-model:def:transfer-matrix-operator) of nuclear crossings.
