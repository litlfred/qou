The point is that the trace of the atom word is a *product*, not a sum, so its order at a point is a sum of orders and nothing can cancel.

**The trace is a product.** On any Markov trace on a braided tower, a word whose blocks sit in consecutive strand windows has trace equal to the product of the block traces, each block read on strands $0, 1, 2$; this is the disjoint-block law of the Ocneanu trace, proved from the three Hecke relations. A bond letter $\sigma_{3k+2} + d_k$ between two windows contributes the scalar $z + d_k$, by the Markov property. Together these give

$$
  \mathrm{tr}_M W \;=\; \prod_{\text{bonds}} (z + d_k)\cdot P_p^{\,Z}\, P_n^{\,N}
$$

**Orders add.** An additive valuation satisfies $v(xy) = v(x) + v(y)$, so $v(\mathrm{tr}_M W) = \sum_k v(z + d_k) + Z\,v(P_p) + N\,v(P_n)$. In the ordering with all protons first there are $Z - 1$ proton–proton bonds, one proton–neutron bond and $N - 1$ neutron–neutron bonds; collecting terms gives the displayed affine formula, and adding one nucleon changes the order by $v(P_p) + v(z)$ or $v(P_n) + v(z - h)$ independently of the rest. This is why no argument about a leading term is needed: there is no sum whose leading parts could cancel.

**The five orders at $z = q^3/(q^2+1)$.** Take $v = \mathrm{ord}_{q=0}$ on $\mathbb{Q}(q)$. Each factor is a power of $q$ times a quotient of polynomials with non-zero constant terms, and the power is its order:

- $P_p = (q^4+1)(q^{18} - \dots + 3q^2 - 1)\,/\,4q^9(q^2+1)^2$ and $P_n = (q^4+1)(q^{14} - \dots + 3q^2 - 1)\,/\,4q^9$: order $-9$ each;
- $z = q^3/(q^2+1)$: order $3$;
- $z - h = 1/\bigl(q(q^2+1)\bigr)$: order $-1$;
- $z + d_{pn} = (q^{10} - 2q^9 + \dots - 2q + 1)/\bigl(12 q^5 (q^2+1)\bigr)$: order $-5$.

So $\mathrm{ord}_{q=0}\,\mathrm{tr}_M W = Z(-9 + 3) + N(-9 - 1) + (-5 - 3 + 1) = -(6Z + 10N + 7)$. Since $q = u^2$, the order in $u$ is twice that, and the pole order at $u = 0$ is $12Z + 20N + 14$.

**The other poles.** The only denominators above are powers of $q$ and of $q^2 + 1$, so the trace has no poles other than $q = 0$ and $q = \pm i$. Take $v = \mathrm{ord}_{q=i}$. The factor $q^2 + 1$ appears to the power $-2$ in $P_p$, $0$ in $P_n$ and $-1$ in each bond factor, and every numerator is non-zero at $q = i$: there $q^4 + 1 = 2$, the degree-18 and degree-14 factors $G_p$ and $G_n$ of the proton and neutron numerators equal $-58$ and $-25$, and the numerator $F_{pn}$ of $z + d_{pn}$ equals $12$. So the affine formula gives $Z(-2 - 1) + N(0 - 1) + (-1 + 1 + 1) = -(3Z + N - 1)$, and the same holds at $q = -i$. The map $u \mapsto u^2$ is unramified away from $u = 0$, so each of the four roots of $u^4 + 1$ is a pole of order $3Z + N - 1$.

Multiplying the five cleared factors together turns the whole argument into one polynomial identity,

$$
  \mathrm{tr}_M W \cdot 12 \cdot 4^{Z+N}\, q^{6Z+10N+7}\, (q^2+1)^{3Z+N-1} \;=\; F_{pn}(q)\,(q^4+1)^{Z+N}\, G_p(q)^Z\, G_n(q)^N ,
$$

which is the product formula with its denominators cleared. The right side is $(-1)^{Z+N}$ at $q = 0$ and $12 \cdot 2^{Z+N} (-58)^Z (-25)^N$ at $q = \pm i$. Neither value is zero, so the two powers cleared on the left are exactly the two pole orders. $\blacksquare$
