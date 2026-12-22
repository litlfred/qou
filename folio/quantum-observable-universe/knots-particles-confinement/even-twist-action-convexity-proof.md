The whole statement comes from one fact: $T$ has two eigenvalues, so $T^2$ also has two, namely $q^2$ and $q^{-2}$, and every sequence of the form $\mathrm{tr}(X^k)$ for such an $X$ obeys the same three-term recurrence as the powers of its eigenvalues.

For item 1, write $h = q - q^{-1}$, so $T^2 = hT + 1$. Multiplying by $T$ gives $T^3 = hT^2 + T = h(hT + 1) + T$. Then
$$
  (T^2)^2 = (hT + 1)T^2 = hT^3 + T^2 = h^2(hT+1) + hT + hT + 1 .
$$
On the other side, $(q^2 + q^{-2})T^2 - 1 = (h^2 + 2)(hT + 1) - 1$, because $h^2 = q^2 - 2 + q^{-2}$. Both sides equal $(h^3 + 2h)T + h^2 + 1$. So $X = T^2$ satisfies $X^2 = (q^2 + q^{-2})X - 1$, which says its eigenvalues are $q^{\pm 2}$.

For item 2, multiply that relation by $X^k$: $X^{k+2} + X^k = (q^2 + q^{-2})X^{k+1}$. Apply $\mathrm{tr}$. Linearity is the only property of the trace used, which is why the statement holds for the Markov trace and for the categorical action alike.

Item 3 is item 2 with $2f(k+1)$ subtracted from both sides, using $q^2 + q^{-2} - 2 = (q - q^{-1})^2$. Item 4 is item 3 at $k = 2$, rearranged. Item 5 follows from item 4: a nonzero real square is positive and $f(3) > 0$, so the right-hand side of item 4 is positive.

Item 5 compares two triples with the same total twist $k_1 + k_2 + k_3 = 9$: under its hypotheses the electroweak triple $(2,3,4)$ has the larger total trace, so minimising the total trace over these two picks $(3,3,3)$, three copies of $T(2,6)$.

For item 6, write $d(k) = f(k+1) - f(k)$. First $f(0) = \mathrm{tr}(1) > 0$ and $f(1) = \mathrm{tr}(T^2) = (q - q^{-1})\,\mathrm{tr}(T) + \mathrm{tr}(1)$, so $d(0) = (q - q^{-1})\,\mathrm{tr}(T) > 0$. Item 3 says $d(k+1) = d(k) + (q - q^{-1})^2 f(k+1)$. If $f(k) > 0$ and $d(k) > 0$, then $f(k+1) = f(k) + d(k) > 0$, and so $d(k+1) > d(k) > 0$. Induction on $k$ gives both claims. The factor $(q - q^{-1})^2 = \frac{(q-1)^2}{q}\cdot\frac{(q+1)^2}{q}$ is positive exactly when $q \neq 1$ (for $q > 0$): convexity and the strict growth come from the same positive quantity.

For item 7, $g_3 \le 3$ and the total $6$ force $g_1 + g_2 \ge 3$; with $1 \le g_1 \le g_2 \le g_3 \le 3$ the only solutions are $(1,2,3)$ and $(2,2,2)$, a finite check. With $k_i = g_i + 1$ these are the twists $(2,3,4)$ and $(3,3,3)$, and item 5 says the first has the strictly larger total trace, so it is the unique maximiser (Lean `ew_triple_unique_maximiser`).
