The whole statement comes from one fact: $T$ has two eigenvalues, so $T^2$ also has two, namely $q^2$ and $q^{-2}$, and every sequence of the form $\mathrm{tr}(X^k)$ for such an $X$ obeys the same two-term recurrence as the powers of its eigenvalues.

For item 1, write $h = q - q^{-1}$, so $T^2 = hT + 1$. Multiplying by $T$ gives $T^3 = hT^2 + T = h(hT + 1) + T$. Then
$$
  (T^2)^2 = (hT + 1)T^2 = hT^3 + T^2 = h^2(hT+1) + hT + hT + 1 .
$$
On the other side, $(q^2 + q^{-2})T^2 - 1 = (h^2 + 2)(hT + 1) - 1$, because $h^2 = q^2 - 2 + q^{-2}$. Both sides equal $(h^3 + 2h)T + h^2 + 1$. So $X = T^2$ satisfies $X^2 = (q^2 + q^{-2})X - 1$, which says its eigenvalues are $q^{\pm 2}$.

For item 2, multiply that relation by $X^k$: $X^{k+2} + X^k = (q^2 + q^{-2})X^{k+1}$. Apply $\mathrm{tr}$. Linearity is the only property of the trace used, which is why the statement holds for the Markov trace and for the categorical action alike.

Item 3 is item 2 with $2f(k+1)$ subtracted from both sides, using $q^2 + q^{-2} - 2 = (q - q^{-1})^2$. Item 4 is item 3 at $k = 2$, rearranged. Item 5 follows from item 4: a nonzero real square is positive and $f(3) > 0$, so the right-hand side of item 4 is positive.

Read as a statement about least action, item 4 says that the trace is a convex function of the twist $k$. A convex function with a fixed total $k_1 + k_2 + k_3 = 9$ is smallest at the equal split, so minimising the total trace over three slots with this genus budget picks $k = (3,3,3)$, three copies of $T(2,6)$, and not the electroweak triple $(2,3,4)$.
