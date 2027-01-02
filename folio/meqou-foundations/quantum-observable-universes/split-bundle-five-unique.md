Split a five-strand bundle into a **split strand bundle** $(k, m)$ of a first block of size $k$ and a second block of size $m$, with $k + m = 5$. In a block of size $k \ge 1$, the conjugate of a single strand is its complement in $\{1,\dots,k\}$, a $(k-1)$-strand state, so the fundamental $1$-strand layer is self-conjugate if and only if $k = 2$. Suppose:

- *(C)* the first block is non-abelian and its fundamental layer is not self-conjugate: $k \ge 2$ and $k \neq 2$;
- *(W)* the second block is non-abelian: $m \ge 2$.

Then $k = 3$ and $m = 2$. The split $3 + 2$ satisfies both conditions, and its rank-$2$ fundamental layer is self-conjugate. Every other split of $5$ fails one condition: $4 + 1$ and $5 + 0$ have an abelian second block ($m < 2$), $2 + 3$ has a self-conjugate first fundamental ($k = 2$), and $1 + 4$ has an abelian first block ($k < 2$).

**Proof.** The complement of a $1$-subset of $\{1,\dots,k\}$ is a $(k-1)$-subset, and the two layers coincide if and only if $k - 1 = 1$, checked for $k = 1,\dots,5$. With $k \ge 3$, $m \ge 2$, and $k + m = 5$, the unique non-negative integer solution is $(k, m) = (3, 2)$. $\square$

> **Scope.** This is the strand form of "the fundamental representation of $\mathrm{SU}(k)$ is self-conjugate only for $k = 2$". Conditions (C) and (W) are inputs, not derived from the braid or Bring structure: (C) is the complex-type requirement on the first block, and (W) asks for a rank-$2$ doublet in the second block. Given them and five strands, the $3 + 2$ split follows. In the Standard Model the strand of degree two and the strand of degree three are the first axiom (S0 of [the Standard Model](#meqou-standard-model:def:standard-model)), and this proposition is a remark on that choice.
