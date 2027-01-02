Let $b$ be a braid on four strands with exponent sum $e$. Let $V(s)$ be the [Jones polynomial](#prop:jones-polynomial-of-a-knot-near-one) of its closure, with $t = s^2$, and $\nabla$ the [Conway polynomial](#prop:positive-braid-genus) of the closure at $z = s - s^{-1}$.

*Then*
$$
  t^{-e}\,V(s) - (-1)^e\, t^{e}\, V(s^{-1}) = (s^3 + s + s^{-1} + s^{-3})\bigl(s^e - (-s)^{-e}\bigr) - (t^2 + t + 2 + t^{-1} + t^{-2})\,\nabla .
$$

*If the closure is a knot $K$, let $\Delta_K$ be its Alexander polynomial with $\Delta_K(1) = 1$ and $\Delta_K(t^{-1}) = \Delta_K(t)$. Then $e$ is odd, and*
$$
  t^{-e}\,V_K(t) + t^{e}\,V_K(t^{-1}) = (s^3 + s + s^{-1} + s^{-3})(s^e + s^{-e}) - (t^2 + t + 2 + t^{-1} + t^{-2})\,\Delta_K(t) .
$$

This is Theorem 22 of \cite{jones1985}. For three strands the exponent sum and the Alexander polynomial give the Jones polynomial, by the second formula in step 1 of [that proof](#prop:alexander-values-of-closed-three-braids). For four strands this relation gives only the combination of $V(t)$ and $V(t^{-1})$ on the left.

*Use.* The left side and the last term depend only on the knot and on $e$. So a knot for which no odd $e$ satisfies the relation is not the closure of a braid on four strands.

*Example.* The closure of $\sigma_1\sigma_2\sigma_3$ is the unknot, with $e = 3$ and $V = \Delta = 1$. The relation says
$$
  t^3 + t^{-3} = (s^3 + s + s^{-1} + s^{-3})(s^3 + s^{-3}) - (t^2 + t + 2 + t^{-1} + t^{-2}),
$$
and expanding the product confirms it.
