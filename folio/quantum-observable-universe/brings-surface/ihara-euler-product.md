*Let $R$ be a commutative ring, $I$ a finite set, and $b(i, j) \in R$ for $i, j \in I$. Let $K$ be the operator $(Kx)(i) = \sum_j b(i, j)\, x(j)$ on $R^I$. A closed walk of length $n \ge 1$ is a sequence $(i_0, \dots, i_{n-1})$ in $I$, continued with period $n$, and its weight is $b(i_0, i_1)\, b(i_1, i_2) \cdots b(i_{n-1}, i_0)$. It is primitive if $n$ is its least period. Let $\mathcal{P}$ be the set of primitive closed walks up to rotation. For $P \in \mathcal{P}$ let $\ell(P)$ be the length and $w(P)$ the weight.*

1. *In $R[[u]]$,*
$$\det(1 - uK) = \prod_{P \in \mathcal{P}} \bigl(1 - w(P)\, u^{\ell(P)}\bigr).$$
2. *Let $\Gamma$ be a finite graph with the Hashimoto operator $B$, as in [the Ihara–Bass formula](#prop:ihara-bass-formula). Then in $R[[u]]$*
$$\det(1 - uB) = \prod_{P} \bigl(1 - u^{\ell(P)}\bigr),$$
*the product over the primitive closed walks up to rotation in which each edge may follow the one before it, that is, the walks without backtracking and without a tail.*
3. *Let $R$ contain $\mathbb{Q}$, and let $N_k$ be the number of [closed non-backtracking walks](#prop:hashimoto-trace-walk-count) of length $k$. Then in $R[[u]]$*
$$\det(1 - uK) = \exp\Bigl(-\sum_{k \ge 1} \operatorname{tr}(K^k)\, \frac{u^k}{k}\Bigr), \qquad \det(1 - uB) = \exp\Bigl(-\sum_{k \ge 1} N_k\, \frac{u^k}{k}\Bigr).$$

*There are finitely many walks of each length. The infinite products mean that, for every $N$, the coefficients of $1, u, \dots, u^N$ are those of the product over any finite set of primitive walks that contains all those of length at most $N$.*

Item 2 is the theorem of Ihara and Bass that $\det(1 - uB)^{-1}$ is the Ihara zeta function $\prod_P (1 - u^{\ell(P)})^{-1}$ [@ihara1966; @bass1992]. Ihara proved it for regular graphs, and Hashimoto and Bass for all finite graphs. It explains the name: primitive walks play the part of prime numbers in Euler's product for the Riemann zeta function. If no edge is its own reverse, then a primitive walk and its reverse are always different, and both count. Loops, multiple edges and vertices with one edge are allowed. With other weights $b$, item 1 also covers the zeta functions that attach a variable to each pair of consecutive edges.
