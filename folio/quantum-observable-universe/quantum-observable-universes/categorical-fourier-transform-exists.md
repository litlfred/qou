Over the coordinate ring $R[i, q^{\pm 1}]$, the Wick rotation $\mathcal{F}[f](\xi) := \mathcal{L}[f](-i\xi)$ of the :refterm[categorical Laplace transform]{#categorical-laplace} is well defined and equals the :refterm[categorical Fourier transform]{#categorical-fourier} $\mathrm{tr}_M\bigl(\exp_q(i\xi\cdot)\cdot f\bigr)$. On [sequences of moments](#prop:categorical-laplace-dual), with the product $\ast_q$ dual to $\Delta_q$, the transform $\mathcal{F}$ turns $\ast_q$ into the pointwise product,
$$
  \mathcal{F}[m \ast_q m'] = \mathcal{F}[m] \cdot \mathcal{F}[m'].
$$

The expected mechanism is the substitution $s = -i\xi$: pairing against $\exp_q(i\xi\cdot)$ in place of $\exp_q(-s\cdot)$ evaluates $\mathcal{L}$ on the imaginary axis, which needs a square root of $-1$ in the coefficients. A substitution of the variable is compatible with products of power series, so the convolution property of $\mathcal{L}$ passes to $\mathcal{F}$. On endomorphisms of finite rank the property [fails](#prop:categorical-laplace-obstruction), as it does for $\mathcal{L}$. What remains open is the reading of $\xi$ as a point of the categorical spectrum, with values over the coordinate ring.
