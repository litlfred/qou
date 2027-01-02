Let $R$ be a commutative ring with a unit $q$ in which the Jackson integers $[n]_q$, $n \ge 1$, are invertible, and let $i \in R$ with $i^2 = -1$; such a ring is $R[i, q^{\pm 1}]$ with the Jackson integers inverted. Let $\mathrm{tr} \colon \mathrm{End}_{\mathbf{C}}(A) \to R$ be an $R$-linear trace, and $X \in \mathrm{End}_{\mathbf{C}}(A)$ the generator through which $\exp_q$ acts. Then:

1. For every $f \in \mathrm{End}_{\mathbf{C}}(A)$ the :refterm[categorical Fourier transform]{#categorical-fourier} is a formal power series in $\xi$, and it is the Wick rotation of the :refterm[categorical Laplace transform]{#categorical-laplace}:
$$
  \mathcal{F}[f](\xi) = \mathrm{tr}\bigl(\exp_q(i\xi X)\, f\bigr) = \sum_{n \ge 0} \frac{i^n\,\mathrm{tr}(X^n f)}{[n]_q!}\,\xi^n = \mathcal{L}[f](-i\xi).
$$
2. On [sequences of moments](#prop:categorical-laplace-dual) $\mathcal{F}[m](\xi) = \mathcal{L}[m](-i\xi)$ is a bijection onto $R[\![\xi]\!]$, and it turns the product $\ast_q$ dual to $\Delta_q$ into the product of power series,
$$
  \mathcal{F}[m \ast_q m'] = \mathcal{F}[m] \cdot \mathcal{F}[m'].
$$

On endomorphisms of finite rank there is [no product](#prop:categorical-laplace-obstruction) with this property, as for $\mathcal{L}$.
