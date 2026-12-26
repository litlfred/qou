The argument is finite algebra. Each term of the sum is a norm, the terms pair up under the reflection $k \mapsto N - 1 - k$, and a pair is twice $N$ plus a further norm. Only one of those further norms is kept.

*Part 1: each factor is a norm.* Write $q^{-1}$ for $q^\star$, which is legitimate because $q^\star q = 1$. The Dickson recurrence $C_{j+2} = c\,C_{j+1} - C_j$ is the recurrence satisfied by $q^j + q^{-j}$ when $c = q + q^{-1}$, and the first two values agree. By induction, $C_j(q + q^\star) = q^j + (q^\star)^j$. Since $q^j (q^\star)^j = 1$,
$$
(1 - q^j)\bigl(1 - (q^\star)^j\bigr) \;=\; 2 - q^j - (q^\star)^j \;=\; 2 - C_j(q + q^\star).
$$
Taking the product over $j \le k$, and using that the involution is a ring homomorphism on a commutative ring, so that $(q;q)_k^\star = \prod_{j \le k}(1 - (q^\star)^j)$, the $k$-th term of $\mathcal{K}_N(q + q^\star)$ is $(q;q)_k^\star\,(q;q)_k$.

*Part 2.* Let $N = n + 1$ with $n \ge 1$ and write $P_k = (q;q)_k$.

*The end value.* In a domain, a primitive $N$-th root of unity gives $X^N - 1 = \prod_{i=0}^{n}(X - q^i)$. Dividing by $X - 1$ and setting $X = 1$ gives $P_n = \prod_{j=1}^{n}(1 - q^j) = N$.

*Reflection.* For $k \le n$, split $P_n$ after its first $k$ factors. The remaining factors are $\prod_{j=k+1}^{n}(1 - q^j)$. Substitute $j = N - i$: since $q^N = 1$, we get $q^{N-i} = q^{-i} = (q^\star)^i$, and $i$ runs over $1, \ldots, n - k$. So the tail is $P_{n-k}^\star$, and
$$
P_k\, P_{n-k}^\star \;=\; P_n \;=\; N .
$$
At $\zeta_N$ this is the algebraic form of the familiar reflection of the log-sine sums. Here it holds for every primitive root.

*Pairing.* If $P\,Q^\star = c$ with $c^\star = c$, then also $Q^\star P = c$ and $P^\star Q = (P Q^\star)^\star = c$. Expanding $(P - Q)^\star(P - Q)$ therefore gives
$$
P^\star P + Q^\star Q \;=\; 2c + (P - Q)^\star (P - Q).
$$
Apply this with $P = P_k$, $Q = P_{n-k}$ and $c = N$, which is fixed by the involution. Write $a_k = P_k^\star P_k$ and $h_k = (P_k - P_{n-k})^\star(P_k - P_{n-k})$. Then $a_k + a_{n-k} = 2N + h_k$.

*Summing.* The sum $S = \sum_{k=0}^{n} a_k$ is unchanged by $k \mapsto n - k$, so
$$
2S \;=\; \sum_{k=0}^{n} (a_k + a_{n-k}) \;=\; 2N^2 + \sum_{k=0}^{n} h_k .
$$
The certificates are symmetric, $h_{n-k} = h_k$, and the middle one (when $2k = n$) is $0$. So $\sum_k h_k = 2\sum_{2k < n} h_k$. Cancelling the factor $2$, which is allowed in a domain of characteristic $0$ and needs no division, gives
$$
S \;=\; N^2 + \sum_{2k < n} h_k .
$$
In a star-ordered ring every $h_k$ is $\ge 0$. Keep only $k = 0$, which is allowed because $n \ge 1$: $h_0 = (1 - N)^\star(1 - N) = n^2$. Hence $S \ge N^2 + n^2 = N^2 + (N-1)^2$.

*Part 3.* A primitive $N$-th root of unity $\zeta \in \mathbb{C}$ has $|\zeta| = 1$, so its complex conjugate is $\zeta^{-1}$ and $\bar\zeta\,\zeta = 1$. The complex numbers with conjugation and the partial order above form a star-ordered domain of characteristic $0$, so Part 2 applies with $q = \zeta$ and $q^\star = \zeta^{-1}$. An inequality $z \le w$ in this order forces $\operatorname{Im} w = \operatorname{Im} z$. Here $z = N^2 + (N-1)^2$ is real, so the value is real. $\square$

The proof never uses that $\zeta$ is the particular root $e^{2\pi i/N}$, and it never uses an order on $\mathbb{R}$ beyond the star order. That is why the bound holds at every Galois conjugate.
