*Let $R$ be a commutative ring, $h \in R$, and let $\sigma$ in an $R$-algebra satisfy $\sigma^2 = h\sigma + 1$. For $c, d \in R$ the [transfer matrix](#def:transfer-matrix-operator) $T = c\sigma + d$ satisfies*

$$
  T^2 = (ch + 2d)\,T - (d^2 + cdh - c^2),
$$

*so its powers obey the second-order linear difference equation*

$$
  T^{n+2} = (ch + 2d)\,T^{n+1} - (d^2 + cdh - c^2)\,T^{n} \qquad (n \ge 0).
$$

*When $h = q - q^{-1}$ for a unit $q$, the characteristic roots are $cq + d$ and $d - cq^{-1}$, the values of $T$ under the two characters $\sigma \mapsto q$ and $\sigma \mapsto -q^{-1}$.*

**Proof.** Expand $T^2 = c^2\sigma^2 + 2cd\,\sigma + d^2$ and substitute $\sigma^2 = h\sigma + 1$. This gives $(c^2h + 2cd)\sigma + c^2 + d^2$, which is the right-hand side. Multiplying by $T^n$ gives the recurrence. The product of the two roots is $(cq + d)(d - cq^{-1}) = d^2 + cdh - c^2$ and their sum is $ch + 2d$. $\square$

For $T = \sigma$ the solution is $\sigma^n = a_n\sigma + a_{n-1}$ with $a_n = \bigl(q^n - (-q^{-1})^n\bigr)/(q + q^{-1})$. A transfer matrix is therefore a finite-step operator in the sense of difference equations: its powers are fixed by two initial values and the two Hecke eigenvalues.
