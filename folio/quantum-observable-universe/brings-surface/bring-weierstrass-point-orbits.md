1. *Let $R$ be a commutative ring and $a, b, c \in R$ with $2 + a^k + b^k + c^k = 0$ for $k = 1, 2, 3$. Then for every $t \in R$*

$$
  6\,(t - a)(t - b)(t - c) = 6\,(t^3 + 2t^2 + 3t + 4),
$$

   *and the integer polynomial $t^3 + 2t^2 + 3t + 4$ has discriminant $-200$.*
2. *Fix four distinct symbols, and let $W$ be the set of $5$-tuples in which the first symbol occurs twice and the other three occur once each. Then $|W| = 60$. The group $S_5$ permutes the coordinates transitively, and $A_5$ acts simply transitively. The orbits have sizes $12, 12, 12, 24$ under $S_4$, sizes $6, 6, 6, 6, 12, 12, 12$ under $S_3 \times S_2$, and size $5$, twelve times, under a $5$-cycle. The map from $W$ to the ten pairs of positions of the repeated symbol has six points over each pair.*
3. *Give each point of $W$ an integer weight at least $1$, and suppose these weights and a further number $w' \geq 0$ add up to $60$. Then $w' = 0$ and every weight is $1$.*

**Reading on the curve.** On [Bring's curve](#rem:brings-curve) $\sum x_i = \sum x_i^2 = \sum x_i^3 = 0$ in $\mathbb{P}^4$, a point fixed by the transposition of two coordinates has these coordinates equal or opposite. If they are opposite and not $0$, the point is $(1, -1, 0, 0, 0)$ up to order, which has $\sum x_i^2 = 2$. If they are both $0$, the first three power sums of the other coordinates vanish, so these are $0$ too. Hence the point can be scaled to $(1, 1, a, b, c)$ up to order. By item 1 the values $a, b, c$ are the three roots of the cubic; they are distinct because the discriminant is not $0$, and none is $1$ because the cubic takes the value $10$ there. So the fixed points of the ten transpositions are the set $W$ of item 2.

These are the Weierstrass points of the curve \cite{edge1978}. At a fixed point $P$ the transposition acts on a local coordinate by $z \mapsto -z$ and splits the four-dimensional space of holomorphic differentials into a part of dimension $3$ with even vanishing orders and a part of dimension $1$ with odd order. The orders at $P$ therefore add up to at least $0 + 2 + 4 + 1 = 7$, one more than the sum $0 + 1 + 2 + 3$ at an ordinary point, so $P$ has weight at least $1$. The total weight in genus $g$ is $(g - 1)g(g + 1) = 60$ for $g = 4$, and item 3 shows that every point has weight $1$ and that there are no others.

> **Scope.** Lean proves items 1–3. The two classical facts in the reading, the action on differentials and the total weight, are quoted and not formalised. A map from $W$ with fibres of equal size has a target whose size divides $60$, which excludes $16$, $45$ and $48$, three of the usual counts of fermion states in one or three generations; the count $15$ divides $60$ and is not excluded. No assignment of these points to particles is made. The Lean development only names the data of such a map with equal fibres, and declares no instance of it.
