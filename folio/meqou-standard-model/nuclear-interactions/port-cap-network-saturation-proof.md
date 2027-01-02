Everything comes from counting the ends of edges. Write $T = \sum_v \min(b, \deg_G v)$. For any placement $H$, the number of edges of $H$ at a vertex $v$ is at most $b$, by the budget, and at most $\deg_G v$, because $H$ uses only edges of $G$. So it is at most $\min(b, \deg_G v)$. Each edge of $H$ has two ends, so summing over the vertices gives $2|H| \le T$. Equality holds exactly when every vertex reaches its bound, that is, when $H$ is saturated.

For item 1, a saturated placement $H_0$ has $2|H_0| = T$. A placement $H$ with at least as many edges then has $2|H| \ge T$, so $2|H| = T$ and $H$ is saturated.

For item 2, a saturated placement would make $T = 2|H|$ even. When every vertex has degree at least three and $b = 3$, $T$ is three times the number of vertices, which is odd when that number is odd.

For item 3, vertices $2$, $3$, $4$ and $5$ have degree three. In a saturated placement each of them lies on three edges of $H$, and since it has only three edges in $G$, $H$ contains all of them. In particular $H$ contains the four edges from vertex $0$ to vertices $2$, $3$, $4$ and $5$, so vertex $0$ lies on at least four edges of $H$. That breaks the budget three.

For item 4, suppose a placement $H$ of weight at least that of $H_0$ is not saturated. Then $2|H| < T = 2N$, so $|H| \le N - 1$. Every edge weighs at most $M$ and at least $m$, so the weight of $H$ is at most $|H|\,M \le (N - 1)\,M$, using $M \ge 0$, while the weight of $H_0$ is at least $N\,m$. The hypothesis $(N - 1)\,M < N\,m$ then makes $H$ lighter than $H_0$, which is a contradiction.
