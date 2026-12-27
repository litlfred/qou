**Exact-arithmetic lemma**: the leading $\varepsilon^6$ coefficient of $(F_3 - 1)$ at $q = 1 + \varepsilon$ equals $-2 \cdot b^3(q=1) = -3\sqrt{3}/4$.

**Statement**

Let $F_3 = 1 - 2 b^3 \hbar_q^6$ with $\hbar_q = 1 - q^{-1}$. The leading $\varepsilon^6$ contribution of $(F_3 - 1)$ at $q = 1+\varepsilon$ is the exact algebraic value:

$$
\boxed{
  -2 \cdot b^3(q=1) \;=\; -2 \cdot \frac{3\sqrt{3}}{8} \;=\; -\frac{3\sqrt{3}}{4}
   \;\approx\; -1.29904 .
}
$$

This value is checked by exact symbolic computation and proved below.

**Proof**

The Hoefsmit off-diagonal coupling is $b = \sqrt{q^4+q^2+1}/(q^2+1)$. At $q = 1$, $b^2 = 3/4$, hence $b = \sqrt{3}/2$. Thus $b^3 = 3\sqrt{3}/8$, and $-2 \cdot b^3 = -3\sqrt{3}/4$. Since $\hbar_q = \varepsilon/(1+\varepsilon)$ has leading term $\varepsilon$, the leading term of $F_3 - 1$ is $-2\,b(1)^3\,\varepsilon^6$.
