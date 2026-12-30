Let $R$ be a commutative ring with a unit $q$ in which the Jackson integers $[n]_q$, $n \ge 1$, are invertible. Give the sequences of moments $m = (m_n)_{n \ge 0}$ in $R$ the [product $\ast_q$](#prop:categorical-laplace-dual) dual to $\Delta_q$, and let $\delta$ be the sequence with $\delta_1 = 1$ and all other entries $0$. The :refterm[categorical Laplace transform]{#categorical-laplace} $\mathcal{L}$ is the only $R$-linear map $\Lambda$ from sequences to $R[\![s]\!]$ such that
$$
  \Lambda[m \ast_q m'] = \Lambda[m]\,\Lambda[m']
  \qquad\text{and}\qquad
  \Lambda[\delta] = -s .
$$

No continuity is assumed: a map with these two properties is continuous. On endomorphisms of finite rank there is [no such product](#prop:categorical-laplace-obstruction), so the characterisation is stated for sequences.
