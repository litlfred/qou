Ring operations in $A_1 \times A_2$ are componentwise, so $u^2 + \delta u + 1$ vanishes exactly when both components do; this is item 1. The partner root is $u^{-1}$ by the computation in [the vacuum extension](#prop:vacuum-loop-extension). Over a domain, a root $v$ satisfies $(v - u)(v - u^{-1}) = v^2 + \delta v + 1 = 0$, so $v = u$ or $v = u^{-1}$.

For item 3, $(1,0)(0,1) = (0,0)$, so $f(1,0)f(0,1) = f(0) = 0$ in $D$, and one factor vanishes since $D$ has no zero divisors.

For item 4, $B$ is a domain, so by item 2 either $v = u$ or $v = u^{-1}$. If $v = u$, then $g_2(u) = g_2(u^{-1})$, so $g_2(u - u^{-1}) = 0$. If $v = u^{-1}$, then $g_1(u^{-1}) = g_1(u)$, so $g_1(u - u^{-1}) = 0$. In both cases $h = u - u^{-1} = 2u + \delta$ restricts to zero on one component, and there $\delta^2 - 4 = h^2 = 0$. This is `mixed_chirality_obstruction`, with the last step `mixed_chirality_obstruction_delta_sq`.
