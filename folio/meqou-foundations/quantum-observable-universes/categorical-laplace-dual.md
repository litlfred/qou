Let $R$ be a commutative ring with a unit $q$ in which the Jackson integers $[n]_q$, $n \ge 1$, are invertible. On sequences $m = (m_n)_{n \ge 0}$ in $R$ put
$$
  (m \ast_q m')_n = \sum_{i+j=n} \binom{n}{i}_{\!q} m_i\, m'_j,
  \qquad
  \mathcal{L}[m](s) = \sum_{n \ge 0} \frac{(-1)^n\, m_n}{[n]_q!}\, s^n .
$$
Then $\mathcal{L}$ is a bijection from sequences onto $R[\![s]\!]$, and
$$
  \mathcal{L}[m \ast_q m'](s) = \mathcal{L}[m](s)\,\mathcal{L}[m'](s).
$$

The product $\ast_q$ is the one dual to the coproduct $x^n \mapsto \sum_{i+j=n} \binom{n}{i}_q x^i \otimes x^j$. The :refterm[categorical Laplace transform]{#categorical-laplace} of an endomorphism $f$ of $A$, with generator $X$, is $\mathcal{L}$ of its sequence of moments $m_n = \mathrm{tr}(X^n f)$.
