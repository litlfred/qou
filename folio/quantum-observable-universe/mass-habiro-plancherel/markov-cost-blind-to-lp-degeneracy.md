Let $R$ be a commutative ring with no zero divisors, let $A$ be an $R$-algebra, and let $\mathrm{tr} : A \to R$ be additive and $R$-homogeneous, $\mathrm{tr}(x + y) = \mathrm{tr}(x) + \mathrm{tr}(y)$ and $\mathrm{tr}(r x) = r\, \mathrm{tr}(x)$. Let $b_1, \ldots, b_d \in A$ and $v \in R^d$, and put
$$
  V \;=\; \sum_{j=1}^d v_j\, b_j .
$$
Assume $\mathrm{tr}(aV) = 0$ for every $a \in A$. (The Lean phrases this through a set $S \subseteq A$ that contains every $aV$ and on which $\mathrm{tr}$ vanishes.) For $u \in A$ define the cost with $u$ inserted on the left, $t^u_j = \mathrm{tr}(u\, b_j)$.

1. For every $u \in A$, $\sum_j t^u_j\, v_j = 0$.
2. Let $G \in R^{d \times d}$ satisfy $\sum_j G_{ij} v_j = 0$ for every $i$, and suppose $\sum_j v_j \neq 0$. Let $u \in A$. If $y_0 \in R$ and $s \in R^d$ satisfy
$$
  t^u_j \;=\; y_0 + \sum_i s_i\, G_{ij} \qquad \text{for every } j,
$$
then $y_0 = 0$.

The same holds with $u$ inserted on the right, $t^u_j = \mathrm{tr}(b_j\, u)$, when $\mathrm{tr}(Va) = 0$ for every $a \in A$.

Nothing is assumed about where $G$ comes from, the $b_j$ need not be a basis, and the signs of the $s_i$ play no role. The displayed equation is the dual constraint of [the operator-selection program](#prop:operator-selection-lp) with no active box multiplier and with the cost $\mathrm{tr}_M(b_j)$ replaced by $\mathrm{tr}(u\,b_j)$, so, as an immediate consequence, whenever a radical direction $v$ of its Gram matrix with $\sum_j v_j \neq 0$ has $\mathrm{tr}(aV) = 0$ for every $a$, no cost of the form $\mathrm{tr}(u\, b_j)$ or $\mathrm{tr}(b_j\, u)$, for any $u$, gives the net constraint a non-zero shadow price. The intended setting is $H_n(q)$ with $V$ in the sum of the blocks of the partitions with at least three rows, on which the Markov trace at $z = q^3/(q^2+1)$ vanishes by the [Jones–Markov trace theorem](#thm:jones-markov-trace); that this $V$ meets the hypotheses is not part of the statement.

*Remark.* When $\mathrm{tr}$ is a trace, $\mathrm{tr}(xy) = \mathrm{tr}(yx)$, the $b_j$ span $A$ over $R$ and $G_{ij} = \mathrm{tr}(b_i b_j)$, the hypothesis is automatic once $Gv = 0$: $\mathrm{tr}(b_i V) = \sum_j G_{ij} v_j = 0$ for every $i$, so $\mathrm{tr}(aV) = 0$ for every $a = \sum_i c_i b_i$ by linearity, and $\mathrm{tr}(Va) = \mathrm{tr}(aV) = 0$ by the trace property. This is immediate and is not formalised.
