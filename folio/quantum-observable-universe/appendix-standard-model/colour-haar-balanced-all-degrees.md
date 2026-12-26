*Over a commutative ring, let $G(n) = 1 + t + \dots + t^{n-1}$ and, for a partition $(l_1, l_2, l_3)$, let $N(l_1, l_2, l_3) = t^{l_2 + 2l_3}\,G(l_1 - l_2 + 1)\,G(l_2 - l_3 + 1)\,G(l_1 - l_3 + 2)$, which is $[2]_t$ times the principal specialisation $s_\lambda(1, t, t^2)$ (Weyl's classical formula, not proved here). Then*

1. *adding a column multiplies $N$ by $t^3$;*
2. *if $t\,t^{-1} = 1$, the balanced weight $t^{-|\lambda|}N$ is unchanged by adding a column;*
3. *if the raw weight $N$ were unchanged, then $(t^3 - 1)\,N = 0$;*
4. *with $t = q^2$, $P = 1 + 2q^2 + 2q^4 + q^6$ and $Q = 1 + 2q^{-2} + 2q^{-4} + q^{-6}$, the library's $\mathfrak{sl}_3$ trace gives $[2]_t\,\mathrm{tr}(\mathrm{Sym}_3) = P\,N(3,0,0)$, $[2]_t\,\mathrm{tr}(\mathrm{Alt}_3) = Q\,N(1,1,1)$ and $[2]_t\,\mathrm{tr}(PQ - Q\,\mathrm{Sym}_3 - P\,\mathrm{Alt}_3) = 2PQ\,N(2,1,0)$, for the unnormalised symmetriser and antisymmetriser and $PQ$ times the hook central idempotent.*

The tie between quantum dimension and trace weight in [the link-integral premise](#prop:haar-link-integral-premise) must hold for every partition with a given channel, and partitions with the same channel differ by columns. So the balanced tie is consistent in every degree, and the raw one fails off $t^3 = 1$.

> **Scope.** The closed form is Weyl's; the comparison with the library trace is checked in degree three.
