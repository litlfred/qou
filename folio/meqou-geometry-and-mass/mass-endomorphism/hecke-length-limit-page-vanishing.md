*Let $R$ be a commutative ring and $q \in R^{\times}$, with $[k]_q$ a unit for $1 \le k \le n$. Put $N = n(n-1)/2$. Let $E_r^{p,q'}$ be the spectral sequence of the Hochschild complex of $H_n(R, q)$ filtered by Coxeter length, in the bigrading $q' = k - p$ with $k$ the cochain degree ([length-filtration spectral sequence](#prop:gb-spectral-sequence)). Then*

$$
  E_\infty^{p, q'} = 0 \qquad \text{for all } p \ge -N \text{ and } p + q' \ge 1 ,
$$

*and already $E_r^{p, q'} = 0$ for $r > (p + q' + 2)N$. In particular $E_\infty^{p,q'} = 0$ for all $p \ge 0$ and $q' > 0$, for every $n$. Over the real numbers the hypothesis holds for every $q > 1$ and every $n$.*

*Proof.* The hypothesis on $[k]_q$ makes $H_n(R, q)$ separable over $R$ ([centre and separability](#meqou-foundations:prop:hecke-separable-quantum-integers)), so $HH^k(H_n, H_n) = 0$ for $k \ge 1$ ([limit page for separable $H_n$](#prop:spectral-sequence-collapse)). The spectral sequence converges with $E_\infty^{p,q'} \cong \mathrm{gr}^p HH^{p+q'}$, so $E_\infty^{p,q'} = 0$ when $p + q' \ge 1$. Lengths lie between $0$ and $N$, so the filtration degrees of the cochains of degree $k$ lie in an interval of length $(k+1)N$. The differentials $d_r$ that start or end in cochain degree $k = p + q'$ raise the filtration degree by $r$, so they vanish for $r > (k+2)N$, and those pages are already the limit page. For real $q > 1$, $[k]_q = (q^k - q^{-k})/(q - q^{-1}) > 0$. $\qquad\blacksquare$

*At $n = 3$ the exact computation gives $E_\infty$ in cochain degree $0$ only, at filtration degrees $0, -2, -3$; those classes have $q' = -p \ge 0$ and $p \le 0$, consistent with the corollary.*
