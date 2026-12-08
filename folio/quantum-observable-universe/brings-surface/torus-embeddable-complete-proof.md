Embedding $T_{m,n}$ in $\Sigma_4$ is governed by genus: the knot embeds exactly when its Seifert genus $g(T_{m,n}) = (m-1)(n-1)/2$ is at most $g(\Sigma_4) = 4$. This is the embedding criterion used for the generator set in [Finiteness of the $T_{m,n}$ generator set](#prop:torus-knot-generators). So the proposition is a statement about a product of two integers being small, and both directions come down to listing the pairs that keep it small.

*From embedding to the list.* For coprime $m, n$ the product $(m-1)(n-1)$ is even, because $m$ and $n$ are not both even, so the genus bound is the same as $(m-1)(n-1) \le 8$. A product of positive integers bounds each factor, so $m - 1 \le 8$ and $n - 1 \le 8$, and only finitely many pairs remain. Going through them by the smaller index:

- **$m = 2$:** the bound is $n - 1 \le 8$, so $n \le 9$, and coprimality with $2$ keeps the odd values $n \in \{3, 5, 7, 9\}$.
- **$m = 3$:** the bound is $2(n-1) \le 8$, so $n \le 5$, and coprimality with $3$ keeps $n \in \{4, 5\}$.
- **$m \ge 4$:** then $n \ge m + 1 \ge 5$, so $(m-1)(n-1) \ge 3 \cdot 4 = 12 > 8$, and nothing survives.

*From the list to embedding.* Each of the six pairs has genus $1, 2, 3, 4, 3, 4$ respectively, all at most $4$, so each of them embeds.

The two directions together give the equivalence. Adding the unknot $T_{1,0}$, which is not of the form $1 < m < n$, completes the list of localized torus knots. In Lean the equivalence is `torus_embeddable_iff`, with `torusKnotEmbeddable` defined as the genus bound. The forward direction is a finite case check (`interval_cases`) over the box the product bound gives, and the reverse direction is a direct evaluation of the genus on the six pairs. $\square$
