Let $R$ be a non-zero commutative ring and let $I$ be a finite, non-empty, totally ordered set. For each $i \in I$ let $A_i$ be a commutative $R$-bialgebra with a basis $b_i(n)$, $n \in \mathbb{N}$, such that $b_i(0) = 1$ and $\Delta b_i(n) = \sum_{p + q = n} b_i(p) \otimes b_i(q)$. For example, $A_i$ could be the distribution algebra of a one-dimensional commutative formal group. Give each basis element $b_i(n)$ with $n \ge 1$, a *letter*, a weight, and assume that a product of two letters of $A_i$ involves only letters of weight at most the sum of their weights.

Let $T$ be the free product of the $A_i$, and let $\{\,,\}$ be a Poisson structure on $T$ that vanishes on pairs from the same $A_i$. Assume that:

- *strong filtration*: for letters $a$ of $A_i$ and $c$ of $A_j$ with $j < i$, the bracket $\{a, c\}$ is the image of a combination of words in letters, each of weight less than $\mathrm{wt}(a) + \mathrm{wt}(c)$;
- *strong multiplicativity*: the coproduct of $T$ induced from the $A_i$ is compatible with $\{\,,\}$ in the sense of Leitner, Def. 1.11;
- the counit of $T$ kills every bracket.

Let $U$ be the quotient of $T$ by the relations $ac - ca = \{a, c\}$ for letters $a, c$ of different blocks. Then:

1. The ordered monomials $\delta^J = \prod_{i \text{ increasing}} b_i(J_i)$, $J \in \mathbb{N}^I$, form an $R$-basis of $U$.
2. $U$ is a bialgebra, with the coproduct descended from $T$.
3. There is a formal group law $G$ in the coordinates $I$ such that the isomorphism $U \cong \mathrm{Dist}(G)$, $\delta^J \mapsto \delta_J$, carries the product of $U$ to convolution. Its series are the Cartier series of the basis $(\delta^J)$ from [Cartier duality](#prop:cartier-divided-power-bialgebra).

This is the PBW and formal-group part of [the integration of skewed-Poisson structures](#prop:skew-poisson-integration), over any commutative ring rather than in characteristic $p$, for one-dimensional blocks.
