Traces of powers count all closed walks, and the product knows only the primitive ones. Every closed walk is a primitive walk run through several times. This one remark connects the two sides, and Newton's recursion turns it into the product formula.

*Closed walks and the shift.* A closed walk of length $n$ is a sequence $x \colon \mathbb{N} \to I$ with $x(i + n) = x(i)$. So it is a point $x$ with $T^n x = x$ for the shift $(Tx)(i) = x(i + 1)$. Rotating the walk is applying $T$. Hence a primitive closed walk up to rotation is a periodic orbit of $T$, and its length is the number of points of the orbit. As in [the count for the Hashimoto operator](#prop:hashimoto-trace-walk-count), $\operatorname{tr}(K^n)$ is the sum $Z_n$ of the weights of the closed walks of length $n$ (`trace_kerEnd_pow`).

*Sorting by orbits.* Let $T^n x = x$, and let $P$ be the orbit of $x$. Then $\ell(P)$ divides $n$, and the weight of $x$ over $n$ steps is $w(P)^{n / \ell(P)}$, because the steps run $n / \ell(P)$ times through the orbit. The orbit has $\ell(P)$ points. So (`periodic_sum_eq`)
$$Z_n = \sum_{\ell(P) \mid n} \ell(P)\, w(P)^{n / \ell(P)}.$$

*The recursion for the product.* Let $Q = \prod_{P \in S} (1 - w(P) u^{\ell(P)})$ for a finite set $S$ that contains all $P$ with $\ell(P) \le N$. For one factor $F = 1 - a u^\ell$ one has $u F' = -\ell a u^\ell = -F \cdot \ell \sum_{k \ge 1} a^k u^{k \ell}$. By the Leibniz rule the series add up over the factors, so
$$u\, Q' + Q \sum_{P \in S} \ell(P) \sum_{k \ge 1} w(P)^k u^{k \ell(P)} = 0.$$
For $1 \le n \le N$ the coefficient of $u^n$ in the double sum is $Z_n$. So the coefficients $q_m$ of $Q$ satisfy (`euler_newton`)
$$m\, q_m + \sum_{k = 1}^{m} q_{m - k}\, Z_k = 0 \qquad (m \le N).$$

*The recursion for the determinant.* The coefficients $c_m$ of $\det(1 - uK)$ satisfy the same recursion. This is [Newton's identity](#prop:ihara-newton-identities), and its proof works for every operator $K$, not only for $B$ (`kernel_newton`).

*Comparison.* Both polynomials have the constant term $1$. If $m r = 0$ implies $r = 0$ in $R$ for all $m \ge 1$, then the recursion determines $q_m$ from the coefficients before it, so $q_m = c_m$ for $m \le N$. This need not hold in $R$. For example, over a field with $p$ elements the recursion says nothing about $c_p$. So one first takes the most general weights: the ring $\mathbb{Z}[X_{ij}]$, with $b(i, j) = X_{ij}$. It has no zero divisors and characteristic $0$, so item 1 holds there. The ring homomorphism $\mathbb{Z}[X_{ij}] \to R$ with $X_{ij} \mapsto b(i, j)$ carries both sides to the two sides over $R$. This proves item 1 (`det_kernel_eq_prod`). In particular the coefficients $q_m$ with $m \le N$ do not depend on the choice of $S$, so the infinite product makes sense.

*Item 2.* Let $b(e, f) = 1$ if $f$ may follow $e$, and $b(e, f) = 0$ otherwise. Then $K = B$. A primitive walk has the weight $1$ if each of its edges may follow the one before it. Otherwise it has the weight $0$ and its factor is $1$. So the product runs over the non-backtracking walks (`ihara_euler_product`).

*Item 3.* Let $L = \sum_{k \ge 1} \operatorname{tr}(K^k) u^k / k$. By the chain rule, $E = \exp(-L)$ satisfies $u E' + E \cdot u L' = 0$, and $u L' = \sum_{k \ge 1} \operatorname{tr}(K^k) u^k$. So the coefficients of $E$ satisfy the same recursion, with the constant term $1$. In a ring that contains $\mathbb{Q}$ the recursion determines them, so $E = \det(1 - uK)$ (`detPoly_eq_exp`). For $K = B$ the traces are the numbers $N_k$ (`ihara_exp`). $\square$
