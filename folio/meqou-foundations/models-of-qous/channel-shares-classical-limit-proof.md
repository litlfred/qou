The shares depend on one number, the average trace of a 3-cycle. That trace is small on every diagram whose rows and columns are short against $n$, and the other diagrams have almost no weight.

**Reduction to a 3-cycle.** Let $d$ be the dimension of $S^\lambda$ and $\theta$ the trace of a 3-cycle on it. Write $D = \sum_\lambda w_\lambda d$ and $\Theta = \sum_\lambda w_\lambda \theta$, where $w_\lambda = d_q(\lambda)^2$. Conjugate diagrams have the same hook lengths, so the same weight, and conjugation exchanges the channels $(3)$ and $(1,1,1)$; these two shares are equal. With $d = m_{(3)} + 2m_{(2,1)} + m_{(1^3)}$ and $\theta = m_{(3)} - m_{(2,1)} + m_{(1^3)}$ one gets
$$s_{(2,1)} = \frac{D - \Theta}{2D + \Theta}, \qquad s_{(3)} = s_{(1^3)} = \frac{D + 2\Theta}{2\,(2D + \Theta)}.$$
So it suffices to show $\Theta / D \to 0$. The [proof of the bound for the standard channel](#prf:standard-channel-share-upper-bound) gives $(n-2)\,\Theta \ge -D$, which is the lower half. It remains to bound $\Theta$ from above.

**Short diagrams.** Fix an integer $J \ge 1$, let $a = \lfloor n/J \rfloor$, and call $\lambda$ long if it has a row or a column of more than $a + 1$ cells. The trace of the square of the last Jucys–Murphy element is $(n-1)\,d + (n-1)(n-2)\,\theta$, and it is also the sum over all standard tableaux of the squared content of the last cell. If $\lambda$ is not long, every content is at most $a$ in absolute value, so $(n-1)(n-2)\,\theta \le a^2 d$. A long diagram satisfies at least $\theta \le d$. Together,
$$\Theta \;\le\; \frac{a^2}{(n-1)(n-2)}\, D \;+\; \sum_{\lambda \text{ long}} w_\lambda d .$$
The first term is at most $5D/J^2$. It remains to show that for fixed $J$ the long diagrams carry a part of $D$ that tends to $0$.

**Long diagrams, $q \ne 1$.** The hook lengths do not change under $q \mapsto q^{-1}$, and neither does $[k]_q$, so let $q > 1$. The leading power of $[h]_q$ is $q^{h-1}$, and $\sum_\square (h(\square) - 1) = E(\lambda)$, where $E(\lambda) = \sum_{(i,j) \in \lambda} (i + j)$. This gives
$$q^{E(\lambda)} \;\le\; \prod_\square [h(\square)]_q \;\le\; n^n q^{E(\lambda)} .$$
A long diagram contains a row or column of $a + 2$ cells, so $2E(\lambda) \ge (a+1)(a+2)$, which grows like $n^2/J^2$. A diagram that fits in a square of side $s = \lfloor \sqrt n \rfloor + 1$ has only $E(\lambda) \le 2sn$, which grows like $n^{3/2}$. Up to the common factor $[n]_q!^2$, the long diagrams therefore contribute at most $n!\,q^{-(a+1)(a+2)}$ to $D$, since $\sum_\lambda d \le n!$, and the square one contributes at least $n^{-2n} q^{-4sn}$. The factors $n!$ and $n^{2n}$ are only $q^{O(n \log n)}$, so the ratio tends to $0$.

**Long diagrams, $q = 1$.** Now $w_\lambda = d^2$ and $D = \sum_\lambda d^3$, and there is no exponential factor in $n^2$. Factorials take its place. Let $H(\lambda)$ be the product of the hook lengths, so $d\,H(\lambda) = n!$ and, as $\sum_\lambda d^2 = n!$, also $n! \le H(\lambda)^2$. A first row of $b$ cells contributes at least $b!$ to $H(\lambda)$, and the remaining rows form a diagram $\mu$ with $n - b$ cells and the same hooks. Hence
$$H(\lambda)^2 \;\ge\; b!^2\, H(\mu)^2 \;\ge\; b!^2\,(n-b)! \;\ge\; 2^{-n}\, b!\, n! .$$
Conjugation gives the same for the first column. So a long diagram has $(a+2)!\,d^2 \le 2^n n!$. On the other hand there are at most $2^n$ diagrams, so the largest dimension $M$ satisfies $n! \le 2^n M^2$. Therefore $(a+2)!\,d^2 \le 4^n M^2$ for long diagrams: they are smaller than the largest one by a factor $\sqrt{(a+2)!}/2^n$, which grows faster than any power $K^n$. With
$$\sum_{\lambda \text{ long}} d^3 \;\le\; \max_{\text{long}} d \cdot n! \;\le\; \max_{\text{long}} d \cdot 2^n M^2, \qquad \sum_\lambda d^3 \ge M^3,$$
the part of the long diagrams is at most $4^n / \sqrt{(a+2)!}$, which tends to $0$.

**Conclusion.** For every $J$ and all large $n$ one gets $\Theta/D \le 6/J^2$, and so $\Theta / D \to 0$.
