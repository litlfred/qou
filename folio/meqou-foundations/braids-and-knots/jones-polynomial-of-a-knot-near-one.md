Let $s$ be a variable and $t = s^2$. By [Markov's theorem](#prop:markov-theorem) a link type with at least one component is a class of braids, and an invariant of links is a function on these classes. The *Jones polynomial* $V_L \in \mathbb{Z}[s, s^{-1}]$ is the only such function with $V = 1$ for the unknot and
$$
  t^{-1}\, V_{L_+} - t\, V_{L_-} = (s - s^{-1})\, V_{L_0}
$$
for links that differ only at one crossing, which is positive in $L_+$, negative in $L_-$ and smoothed in $L_0$ \cite{jones1985}. If the number of components is odd, in particular for a knot, $V_L$ is a Laurent polynomial in $t$.

*Let $K$ be a knot. Then there is exactly one Laurent polynomial $W_K \in \mathbb{Z}[t, t^{-1}]$ with*
$$
  V_K(t) = 1 - (1 - t)(1 - t^3)\, W_K(t) .
$$

*For a link $L$ with $p$ components and total linking number $\mathrm{lk}$, the sum of the linking numbers of all pairs of components, the derivative in $t$ at $t = 1$, $s = 1$ is*
$$
  V_L'(1) = \tfrac{3}{2}\,(-2)^{p-1}\, \mathrm{lk} .
$$

So the Jones polynomial of a knot has no information at first order at $t = 1$: there $V_K(1) = 1$ and $V_K'(1) = 0$. For a link, the first order is the total linking number.

*Examples.* The trefoil that is the closure of $\sigma_1^3$ has $V = t + t^3 - t^4$ and $W = 1$. The figure-eight knot has $V = t^2 - t + 1 - t^{-1} + t^{-2}$ and $W = -t^{-2}$. The closure of $\sigma_1^2$ has $p = 2$ and $\mathrm{lk} = 1$, and $V'(1) = -3$.
