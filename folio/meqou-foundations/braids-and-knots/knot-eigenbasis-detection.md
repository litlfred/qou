Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_q(2))$, $V$ the fundamental representation over a nonzero commutative ring $R$, and $q \in R$ a unit such that $q^k - 1$ is a unit for every $k \geq 1$. Over a field this says that $q$ is nonzero and not a root of unity. Let $V^{\otimes n} \cong \bigoplus_{\lambda} V_\lambda \otimes S_\lambda$ be the decomposition of [the tensor tower](#prop:knot-eigenbasis-complete), and write the Markov trace as $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi_\lambda$. *Let $n \ge 2$. Every summand $S_\lambda$ ($\ell(\lambda) \le 2$) is detected by braids whose closures are non-trivial knots, namely*

$$
  \beta \;=\; \sigma_1^{m_1}\,\sigma_2^{m_2} \cdots \sigma_{n-1}^{m_{n-1}} \in B_n, \qquad m_1, \dots, m_{n-1} \in \{3, 5\}.
$$

*The components $y_\lambda\,\chi_\lambda(\rho_n(\beta))$ of $S_\lambda$ in the traces of these braids generate an ideal of $R$ that contains the integer $\mathrm{rank}\, S_\lambda$. So if this integer is non-zero in $R$, for example if $R$ contains $\mathbb{Q}$, then $y_\lambda\,\chi_\lambda(\rho_n(\beta)) \neq 0$ for one of them. For every choice of exponents in $\{3, 5\}$ the closure $\hat\beta$ has one component and is not the unknot.*

The closure $\hat\beta$ is the connected sum of the torus knots $T(2, m_1), \dots, T(2, m_{n-1})$, each a trefoil or a cinquefoil, by [splitting along shared strands](#prop:closed-braid-connected-sum).

Detection by *some* braid would be empty, since the trivial braid already gives $y_\lambda\, \mathrm{rank}\, S_\lambda$, and $y_\lambda$ is a unit. The content here is that a knotted closure suffices, and that a short family of positive braids does it for every summand at once. Many knots still give the same summand, and one closure generally meets several summands.

The odd powers matter. The closure of $\sigma_1 \sigma_2 \cdots \sigma_{n-1}$ is the unknot, and its character vanishes on some summands. One example, for $R = \mathbb{C}$: $\chi_{(2,2)}(\sigma_1\sigma_2\sigma_3) = 0$ in the Temperley–Lieb quotient of $H_4$, while $\chi_{(2,2)}(\sigma_1^3\sigma_2^3\sigma_3^3) \ne 0$.
