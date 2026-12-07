**Scope.** The three identities are proved for an arbitrary nonzero $v$ in any field, so in particular at $v = \sqrt{q_0}$. The proof also derives the identities that relate the two deformations $5g$ and $(1 + [2]_v^2)\,g$. The phrase "marginal-stability point $\det(1 + g\,M) = 0$" in item 3 is not proved. The statement does not specify the matrix $M$, so what is proved is the scalar identity $g^2(1 + [2]_v^2) = 1$, which that reading is meant to express.

The idea is that all three facts are consequences of a single computation: $[2]_v^2 = v^2 + 2 + v^{-2}$. The constant term $2$ is what produces both the fusion rule and the integer $5$. Criticality follows because $g$ is defined from $z = 1/[2]_v$ in exactly the way that turns $g^2$ into $1/(1 + [2]_v^2)$.

**Item 1: fusion.** Expanding the square,
$$
[2]_v^2 = (v + v^{-1})^2 = v^2 + 2 + v^{-2} = (v^2 + 1 + v^{-2}) + 1 = [3]_v + 1 .
$$
This is the quantum-dimension shadow of $\tfrac12 \otimes \tfrac12 = 1 \oplus 0$. The spin-$\tfrac12$ module has quantum dimension $[2]_v$, the spin-$1$ module has quantum dimension $[3]_v$, the trivial module has quantum dimension $1$, and quantum dimension is multiplicative on tensor products and additive on direct sums.

**Item 2: the classical $5$.** Adding $1$ to item 1 gives $1 + [2]_v^2 = v^2 + 3 + v^{-2}$. Also $(v - v^{-1})^2 = v^2 - 2 + v^{-2}$, so
$$
5 + (v - v^{-1})^2 = v^2 + 3 + v^{-2} = 1 + [2]_v^2 .
$$
At $v = 1$ the square vanishes and the total quantum dimension $1 + [2]_1^2 = 1 + 4$ is exactly $5$. For general $v$ the integer $5$ is the bar-invariant constant part, and all the dependence on $v$ sits in $x := (v - v^{-1})^2$, which is of second order at $v = 1$. Writing $1 + [2]_v^2 = 2 + [3]_v$ by item 1 identifies the same quantity as the sum of the dimensions of the direct channel $V_0$ and the fused channel $V_0 \oplus V_1$.

**Item 3: criticality.** Put $t = [2]_v$, which is nonzero whenever $v^2 \neq -1$, and $z = 1/t$. The defining relation $g^2(1 + z^2) = z^2$ becomes $g^2(t^2 + 1)/t^2 = 1/t^2$ after the denominators are written out. Multiplying by $t^2$ gives
$$
g^2\,(1 + [2]_v^2) = 1 .
$$
So $1/g^2$ is the total quantum dimension of item 2, and by item 2 $g^2(5 + x) = 1$.

**The two deformations.** Two natural deformations of the classical count $5g$ are available. The first keeps the integer weight and gives $5g$. The second deforms the weight as well and gives $(1 + [2]_v^2)\,g$. Item 3 says $g^2 (1 + [2]_v^2) = 1$, so for $g \neq 0$ dividing by $g$ gives $(1 + [2]_v^2)\,g = 1/g$: the fully deformed candidate is the reciprocal rate. Squaring and using $g^2(5+x) = 1$ gives $(5g)^2(5 + x) = 25$, the radical-free form of $5g = 5/\sqrt{5 + x}$. The ratio of the two candidates is
$$
\frac{1/g}{5g} = \frac{1}{5g^2} = \frac{5 + x}{5} = 1 + \frac{(v - v^{-1})^2}{5}.
$$
The two candidates therefore agree at $v = 1$ and separate only at the order of $x$, which is the exact splitting factor stated in the proposition. ∎
