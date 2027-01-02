Below the cut-off the deformed integers differ from the ordinary ones by at most the factor $R$. So the deformed sum has the same order as the classical sum $\sum_k k^{1/3}$, which is of order $N^{4/3}$.

*Comparison of $[k]_q$ with $k$.* Write $[k]_q = \sum_{j=0}^{k-1} q^{k-1-j} q^{-j}$. Pairing the term $j$ with the term $k-1-j$ gives two positive numbers with product $1$, whose sum is at least $2$. Hence $[k]_q \ge k$. For $k \le N$ each term is at most $q^N \le R$, so $[k]_q \le R\,k$.

*Item 1.* The summand is $t_k = k\,[k]_q^{-2/3}$, so $t_k^3 = k^3/[k]_q^2$. The comparison gives $k/R^2 \le t_k^3 \le k$. For the upper bound, every $t_k$ is at most $N^{1/3}$, so $S \le N \cdot N^{1/3}$. For the lower bound, keep only the modes with $2k \ge N$. There are at least $N/2$ of them, and each has $t_k^3 \ge N/2R^2$. So $S^3 \ge (N/2)^3 \cdot N/2R^2 = N^4/16R^2$.

*Item 2.* Bernoulli's inequality gives $1 + N(q-1) \le q^N \le R$. For the other bound suppose $2(N+1)(q-1) \le 1$. Induction on $m \le N+1$ shows $q^m\,(1 - m(q-1)) \le 1$, so $q^{N+1} \le 2 \le R$. This contradicts the choice of $N$.

*Item 3.* Put $x^3 = [k+1]_q$ and $y^3 = [k]_q$, so $0 \le y \le x$. The claim is $x\,(x^2 - y^2) \le x^3 - y^3$, that is $y^2 (x - y) \ge 0$.

*Item 4.* Here $[1]_q = 1$ and $[2]_q = q + q^{-1} \ge 2$, so $[2]_q^{-5/3} < 1$. The other factor of $E_q(2)$ is $2/[2]_q \le 1$, and $E_q(1) = 1$.

*Item 5.* At $q = 1$ every one of the $k$ terms of $[k]_q$ is $1$.

By item 2, $N$ lies between two positive multiples of $(q-1)^{-1}$ once $q$ is close to $1$, and item 1 then gives the order of $S$. $\square$
