*Let $K$ be a knot and $n \ge 0$. Let $J_K(n)$ be its Jones polynomial coloured by the irreducible representation of dimension $n + 1$, as in [the recurrence for coloured Jones polynomials](#prop:coloured-jones-q-holonomic). Then*
$$
  \frac{J_K(n)}{[n+1]} = 1 \quad\text{at } q = 1, \qquad [n+1] = \frac{q^{n+1} - q^{-n-1}}{q - q^{-1}} .
$$

So all knots and all colours have the same value at $q = 1$, the value of the unknot. If these polynomials distinguish two knots, they do so in the higher terms of the expansion in $\hbar$ with $q = e^{\hbar}$.

For a link with $c$ components, all with the same colour $n$, the same argument gives $(n+1)^c$ for the value of the state sum at $q = 1$. So the value counts the components and sees nothing else.

The Lean statement is for knots that are given as closures of braids. By a theorem of Alexander every knot is such a closure. That theorem is not proved in the Lean files.
