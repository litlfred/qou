*Let $R$ be a commutative ring and $C \subset R$ a positive cone: a set closed under addition and multiplication that does not contain $0$. Let $P \subset R[q]$ be the set of polynomials whose leading coefficient lies in $C$. Then:*

1. *If $f, g \in P$, then $f + g \in P$ and $\deg(f + g) = \max(\deg f, \deg g)$.*
2. *If $f, g \in P$, then $fg \in P$ and $\deg(fg) = \deg f + \deg g$.*
3. *If $f_i \in P$ for every $i$ in a nonempty finite set $I$, then $\sum_{i \in I} f_i \in P$ and $\deg \sum_{i \in I} f_i = \max_{i \in I} \deg f_i$.*

*So on $P$ the degree carries $+$ to $\max$ and $\times$ to $+$: it is a map into the max-plus semiring $(\mathbb{N}, \max, +)$ preserving both operations.*

No order on $R$ is needed. Two cones cover the cases in use. In an ordered ring the positive elements form a cone; this is the case $R = \mathbb{Z}$. In any commutative ring of characteristic zero the positive integers form a cone, so the lemma also holds over $\mathbb{Q}_p$, over $\mathbb{C}$ and over the adeles of $\mathbb{Q}$ for polynomials whose leading coefficient is a positive integer. In characteristic $p$ the positive integers are not a cone, because $p \cdot 1 = 0$.
