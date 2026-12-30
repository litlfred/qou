Embedding $T_{m,n}$ in $\Sigma_4$ is governed by genus: the knot embeds exactly when its Seifert genus $g(T_{m,n}) = (m-1)(n-1)/2$ is at most $g(\Sigma_4) = 4$. This is the embedding criterion used for the generator set in [Finiteness of the $T_{m,n}$ generator set](#prop:torus-knot-generators). So the proposition is a statement about a product of two integers being small, and both directions come down to listing the pairs that keep it small.

*From embedding to the list.* For coprime $m, n$ the product $(m-1)(n-1)$ is even, because $m$ and $n$ are not both even, so the genus bound is the same as $(m-1)(n-1) \le 8$. A product of positive integers bounds each factor, so $m - 1 \le 8$ and $n - 1 \le 8$, and only finitely many pairs remain. Going through them by the smaller index:

- **$m = 2$:** the bound is $n - 1 \le 8$, so $n \le 9$, and coprimality with $2$ keeps the odd values $n \in \{3, 5, 7, 9\}$.
- **$m = 3$:** the bound is $2(n-1) \le 8$, so $n \le 5$, and coprimality with $3$ keeps $n \in \{4, 5\}$.
- **$m \ge 4$:** then $n \ge m + 1 \ge 5$, so $(m-1)(n-1) \ge 3 \cdot 4 = 12 > 8$, and nothing survives.

*From the list to embedding.* Each of the six pairs has genus $1, 2, 3, 4, 3, 4$ respectively, all at most $4$, so each of them embeds.

The two directions together give the equivalence. Since $T_{m,n} = T_{n,m}$, and since $T_{m,1}$ and $T_{1,n}$ are the unknot, adding $T_{1,0}$ completes the list of localized torus knots.

*The knots are different.* A torus knot $T_{m,n}$ with $m, n \geq 2$ determines the pair $\{m, n\}$, because its [Jones polynomial](#meqou-standard-model:rem:torus-knot-prime-powers) does. The unknot has genus $0$ and the six others have positive genus. The same argument counts the torus knots of genus at most $N$ for every $N$: there is one more than the number of coprime pairs $2 \leq m < n$ with $(m-1)(n-1) \leq 2N$. $\square$
