The word $P_{k,n}$ has as many terms as a shorter factor $C$ on about half the strands. Each coefficient of $C$ is, up to a non-zero factor, the value at $(-q^2)^n$ of a polynomial that does not depend on $n$. It is enough that none of these polynomials is zero.

**The crossing.** Put $s = (-q^2)^n$. By induction on $n$,

$$
  [2]_q\, q^n\, (\sigma_0^{-1})^n = (1 - s)\,\sigma_0 + (q^{-1} + q s).
$$

**The reduced factor.** Put $N = (\sigma_0^{-1})^n$, $C_0 = 1$, and for $m \ge 0$

$$
  C_{2m+1} = C_{2m}\,(\sigma_m\cdots\sigma_1)\,N\,(\sigma_1\cdots\sigma_m),
  \qquad
  C_{2m+2} = C_{2m+1}\,N\,(\sigma_1\cdots\sigma_m).
$$

The braid relations move each letter $\sigma_i$ with a large index to the right, past the later crossings. By induction on $k$ this gives $P_{k,n} = C_k\,x$, where $x$ is a product of descending runs. Appending these runs to a normal word in the letters of $C_k$ gives again a normal word, and different words stay different. So $P_{k,n}$ and $C_k$ have the same number of terms. This is the argument behind the upper bound in [the term-count conjecture](#conj:shell-closure-nf-term-count).

**The coefficients.** Write $k = 2m + 1$ or $k = 2m + 2$, and $C = C_k$. The factor $C$ contains the crossing $k$ times and lies in the span of the basis elements $T_w$ with $w$ a permutation of $m + 2$ strands. So the count is at most $(m+2)! = (\lceil k/2\rceil + 1)!$, with equality when every such $T_w$ has a non-zero coefficient in $C$. Multiplying $C$ by $([2]_q q^n)^k$ replaces each crossing by the right side above. Hence $([2]_q q^n)^k$ times the coefficient of $T_w$ is $f_w(s)$, where the polynomial $f_w \in \mathbb{Z}[q, q^{-1}][x]$ does not depend on $n$.

**The polynomials are not zero.** Set $x = 0$ and $q = 2$. The crossing becomes $\sigma_0 + \tfrac12$. In the rule $T_w\sigma_i = T_{ws_i}$, or $T_w\sigma_i = (q - q^{-1})T_w + T_{ws_i}$, all coefficients are non-negative, so every coefficient of $C$ is non-negative. By induction on $m$ every one is positive. Adding the next electron strand multiplies by $\sigma_m\cdots\sigma_1$, by the crossing, and by $\sigma_1\cdots\sigma_m$. The first product moves the new largest value to the second place, the crossing allows it at the first or second place, and each further $\sigma_i$ allows it one place more. So at the end it may stand at any place, and every permutation of $m + 2$ strands occurs. For $k = 2m + 2$ the last electron multiplies by the crossing and $\sigma_1\cdots\sigma_m$ only, which keeps every coefficient positive. Hence $f_w(0) \ne 0$.

**Conclusion.** Each $f_w$ has finitely many roots, and there are finitely many $w$. The powers $(-q^2)^n$ are all different, so for all but finitely many $n$ no $f_w$ vanishes at $s$. $\square$
