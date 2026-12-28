*Let $A$ be the adjacency matrix of the vertex graph $\Gamma$ of the regular map $\{5,4\}$ on Bring's surface ($30$ vertices, $4$-regular), and let $J$ be the $30 \times 30$ all-ones matrix. Then:*

1. *$(A - 2)\,A\,(A + 1)(A + 2)(A + 3) = 56\,J$.*
2. *If $v \in \mathbb{R}^{30}$ is a non-zero eigenvector of $A$ with eigenvalue $\mu$ and $\sum_i v_i = 0$, then $\mu \in \{2, 0, -1, -2, -3\}$. In particular $\mu^2 \le 9 < 12 = (2\sqrt{3})^2$.*
3. *Every eigenvector of $A$ with eigenvalue $4$ is constant.*
4. *For such a $\mu$ as in (2), every complex root $u$ of $1 - \mu u + 3u^2$ satisfies $|u|^2 = 1/3$.*

A connected $(k+1)$-regular graph is *Ramanujan* when every eigenvalue other than $\pm(k+1)$ has absolute value at most $2r$, where $r > 0$ and $r^2 = k$ [@lubotzky-phillips-sarnak1988]. Here $k = 3$, so (2) and (3) say that $\Gamma$ is connected and Ramanujan, with room to spare: the bound $2r$, with $(2r)^2 = 12$ and $2r \approx 3.46$, is met by $|\mu| \le 3$. By [the Ihara–Bass formula](#prop:ihara-bass-formula) [@ihara1966; @bass1992], the reciprocal Ihara zeta function $\det(1 - uB)$ of a $4$-regular graph is $(1 - u^2)^{|E|/2 - |V|} \det(I - Au + 3u^2 I)$, where $|E|$ counts directed edges; for $\Gamma$ the exponent is $60 - 30 = 30$. Its inverse is [the Euler product over primitive closed walks](#prop:ihara-euler-product). Each eigenvalue $\mu$ contributes a factor $1 - \mu u + 3u^2$, and (4) is the graph analogue of the Riemann hypothesis: the zeros coming from the non-trivial spectrum lie on the circle $|u| = r^{-1}$.
