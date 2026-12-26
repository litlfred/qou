*Let $A$ be the adjacency matrix of the vertex graph $\Gamma$ of the regular map $\{5,4\}$ on Bring's surface ($30$ vertices, $4$-regular), and let $J$ be the $30 \times 30$ all-ones matrix. Then:*

1. *$(A - 2)\,A\,(A + 1)(A + 2)(A + 3) = 56\,J$.*
2. *If $v \in \mathbb{R}^{30}$ is a non-zero eigenvector of $A$ with eigenvalue $\mu$ and $\sum_i v_i = 0$, then $\mu \in \{2, 0, -1, -2, -3\}$. In particular $\mu^2 \le 9 < 12 = (2\sqrt{3})^2$.*
3. *Every eigenvector of $A$ with eigenvalue $4$ is constant.*
4. *For such a $\mu$ as in (2), every complex root $u$ of $1 - \mu u + 3u^2$ satisfies $|u|^2 = 1/3$.*

A connected $(q+1)$-regular graph is *Ramanujan* when every eigenvalue other than $\pm(q+1)$ has absolute value at most $2\sqrt{q}$ [@lubotzky-phillips-sarnak1988]. Here $q = 3$, so (2) and (3) say that $\Gamma$ is connected and Ramanujan, with room to spare: the bound $2\sqrt 3 \approx 3.46$ is met by $|\mu| \le 3$. By the Ihara–Bass formula [@ihara1966; @bass1992], the reciprocal of the Ihara zeta function of a $4$-regular graph is $(1 - u^2)^{|E| - |V|} \det(I - Au + 3u^2 I)$. So each eigenvalue $\mu$ contributes a factor $1 - \mu u + 3u^2$, and (4) is the graph analogue of the Riemann hypothesis: the zeros coming from the non-trivial spectrum lie on the circle $|u| = 3^{-1/2}$. The Ihara–Bass formula itself is cited here, not proved.
