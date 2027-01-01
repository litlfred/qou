*Let $\lambda$ be a partition, written as a weakly decreasing list of non-negative integers, with $a$-function grade $n(\lambda) = \sum_{i \ge 1} (i - 1)\lambda_i$ and dimension $d = \dim V_\lambda$. Set $\Delta_\lambda = (-1)^{n(\lambda)}\,d$. Then for every $n$, with no size restriction:*

1. *(Graded Euler characteristic.) For the graded object concentrated in single degree $n(\lambda)$ with piece dimension $d$,*
   $$\sum_{k=0}^{n(\lambda)} (-1)^k \dim \mathrm{gr}_k = (-1)^{n(\lambda)}\,d = \Delta_\lambda.$$
2. *(Conjugate-partition sign identity.) The $a$-function sign equals the conjugate binomial-sum sign,*
   $$(-1)^{n(\lambda)} = (-1)^{\sum_i \binom{\lambda'_i}{2}},$$
   *where $\lambda'$ is the conjugate (transposed) partition of $\lambda$.*

Writing $\Delta_\lambda = (-1)^{n(\lambda)}\,d$ by itself names a product of a sign and a dimension; the content of the proposition is that the magnitude is the Euler characteristic of the graded object placing $V_\lambda$ in single degree $n(\lambda)$ (a placement that is an input, since a valuation and total dimension alone do not determine an Euler characteristic by [the degree-blindness remark](#rem:valuation-degree-blindness), and the coinvariant Euler characteristic differs from the concentrated one on every block with $\dim V_\lambda > 1$ except $(2,2)$ by [fake-degree Euler parity](#prop:fake-degree-euler-parity)), while the sign is forced as the longest-element sign of the conjugate Young subgroup $S_{\lambda'}$ via $n(\lambda) = \sum_i \binom{\lambda'_i}{2}$. Scope: this fixes the per-partition value $\Delta_\lambda$ only; it does not determine any separate additive extensive sum over composite objects.
