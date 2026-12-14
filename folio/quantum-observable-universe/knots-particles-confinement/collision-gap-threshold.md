*In the setting of [collision transitions](#def:collision-transition), let $a, b$ be confined states joined by some transition. Then:*

1. *a [collision transition](#def:collision-transition) from $a$ to $b$ at energy $E$ exists if and only if $E \ge \mathrm{gap}(a, b)$, the [collision gap](#def:collision-transition);*
2. *every such transition ends low enough: $\mathrm{ht}(b) \le \mathrm{ht}(a) + E$;*
3. *a transition through confined states only is a collision transition, so passing through unconfined states can only lower a gap;*
4. *the reverse transition has $\mathrm{gap}(b, a) = \mathrm{gap}(a, b) - (\mathrm{ht}(b) - \mathrm{ht}(a))$, since both directions climb to the same highest state;*
5. *joining ceilings compose by the maximum: if $a$ and $b$ are joined by a path through states of height at most $L$, and $b$ and $c$ by one of height at most $M$, then $a$ and $c$ are joined below $\max(L, M)$. Hence the least such ceiling $\mathrm{join}(a, b)$, defined for states joined by some path, satisfies $\mathrm{join}(a, a) = 0$, $\mathrm{join}(a, b) \ge \max(\mathrm{ht}(a), \mathrm{ht}(b))$ for $a \ne b$, $\mathrm{join}(b, a) = \mathrm{join}(a, b)$, and $\mathrm{join}(a, c) \le \max(\mathrm{join}(a, b), \mathrm{join}(b, c))$: it is a pseudo-ultrametric on each class of joined states.*
