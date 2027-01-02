A prefactor is fixed by a single argument with a nonzero logarithm, so it can be read off and compared with $8G$.

**Item 1, $n = 4$.** The only partition of $4$ with $a(\lambda) \geq 4$ is $(4)$. Let $w$ be its Molien weight and $P$ its block value. The deep trace is $P$, so the defining equation is $\log|P| = \alpha\, w \log|P|$. Every nonzero $P$ occurs, and for $\log|P| \neq 0$ the equation says $\alpha w = 1$. Conversely $\alpha = 1/w$ satisfies it for every $P$. For the partition $(4)$ one has $f^\lambda = 1$ and $\kappa_\lambda = 0 + 1 + 2 + 3 = 6$, and the hook lengths are $4, 3, 2, 1$. So $w = q^{-6}/([4]_q[3]_q[2]_q)$ and

$$
  \frac1w = q^6\,[2]_q[3]_q[4]_q = (1 + q^2)(1 + q^2 + q^4)(1 + q^2 + q^4 + q^6).
$$

For $q > 1$ the three factors are larger than $2$, $3$ and $4$, so $1/w > 24$.

**Item 1, $n \geq 5$.** The partitions $(n)$ and $(n-1,1)$ are both deep. By [the rescaling proposition](#prop:plancherel-term-7-rescaling) no constant satisfies the identity at every rescaling of an argument whose deep block values have one sign.

**Item 2.** Here the equation is $s = \alpha s$ with $s = \sum_{k \geq 4} \Phi_k$. For an argument with $s \neq 0$ it gives $\alpha = 1$. Such an argument exists: take one deep block value different from $1$ in absolute value, and all others equal to $1$.

**Item 3.** The series for $G$ alternates with decreasing terms, so $1 - \tfrac19 < G < 1$ and $7 < 8G < 8$. The two prefactors are larger than $24$ and equal to $1$. The equality $8G = \mathrm{Vol}(\mathcal{B}_3)$ comes from the decomposition of [the Borromean complement](#thm:borromean-complement) into two regular ideal octahedra of volume $4G$. $\square$
