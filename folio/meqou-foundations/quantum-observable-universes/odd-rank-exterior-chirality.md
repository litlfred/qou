Label a basis state of the exterior algebra $\Lambda^{\bullet} R^n$ of an $n$-strand bundle by the subset $S \subseteq \{0,\dots,n-1\}$ it carries, let the **even exterior part** $\Lambda^{\mathrm{even}} R^n$ consist of subsets with $|S|$ even, and let the conjugate of $S$ be its complement $S^c$, so that $y_{S^c} = -y_S$ for every trace-zero diagonal grading $y : \{0,\dots,n-1\} \to K$ in a commutative ring $K$ ($\sum_i y_i = 0$). Then:

1. $|S^c|$ is even if and only if $|S|$ and $n$ have the same parity;
2. if $n$ is even, every state in $\Lambda^{\mathrm{even}} R^n$ has its conjugate in $\Lambda^{\mathrm{even}} R^n$; if $n$ is odd, no state in $\Lambda^{\mathrm{even}} R^n$ has its conjugate in $\Lambda^{\mathrm{even}} R^n$;
3. the complement image of $\Lambda^{\mathrm{even}} R^n$ equals $\Lambda^{\mathrm{even}} R^n$ if and only if $n$ is even;
4. if $n$ is even, $\sum_{|S| \text{ even}} f(y_S) = \sum_{|S| \text{ even}} f(-y_S)$ for every map $f : K \to M$ into a commutative monoid $M$; hence, whenever $K$ has no additive torsion ($m x = 0 \implies m = 0 \lor x = 0$), every odd power sum $\sum_{|S| \text{ even}} y_S^k$ ($k$ odd) vanishes identically.

Equivalently, the even exterior part is **chiral** (disjoint from its complement image) if and only if the strand count $n$ is odd.

**Proof.** Since $|S^c| = n - |S|$, item 1 is immediate. Item 2 follows from item 1, and item 3 follows from item 2 together with the empty subset $S = \varnothing$, whose complement has cardinality $n$. For item 4, reindex the sum along the bijection $S \mapsto S^c$ of $\Lambda^{\mathrm{even}} R^n$ using item 3 and $y_{S^c} = -y_S$. When $k$ is odd, $y_{S^c}^k = -y_S^k$, giving $2 \sum_{|S| \text{ even}} y_S^k = 0$, which forces the sum to vanish whenever $K$ has no additive torsion. $\square$
