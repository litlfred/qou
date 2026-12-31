Split a five-strand bundle into a **split strand bundle** $(p, r)$ of two blocks with $p + r = 5$. In a block of size $p \ge 1$, the complement of a single-strand subset in $\{1,\dots,p\}$ is a $(p-1)$-strand subset, so the fundamental $1$-strand layer is self-conjugate if and only if $p = 2$. Assume:

- *(A)* the first block has rank at least $2$ and its fundamental layer is not self-conjugate ($p \ge 2$ and $p \ne 2$);
- *(B)* the second block has rank at least $2$ ($r \ge 2$).

Then $(p, r) = (3, 2)$ is the unique solution. The $(3, 2)$ split satisfies both conditions and its rank-$2$ block has a self-conjugate fundamental layer. Every other partition of $5$ violates one condition: $(4, 1)$ and $(5, 0)$ fail $r \ge 2$, $(2, 3)$ has a self-conjugate first block, and $(1, 4)$ fails $p \ge 2$.

**Proof.** The complement bijection sends $1$-subsets of a $p$-element set to $(p-1)$-subsets, which coincides with the $1$-subsets if and only if $p - 1 = 1$, i.e. $p = 2$. With $p \ge 3$, $r \ge 2$, and $p + r = 5$, the unique non-negative integer solution is $p = 3$, $r = 2$. $\square$
