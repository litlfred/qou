Fix a connection $\nabla$, an antipode $S$ and $q$ as in the [canonical action](#prop:qou-canonical-action), read through the fibre functor, so that $A$ is a finite free algebra over a commutative ring $R$. Regard the action as a function of the state $\psi \in A$,

$$
  \mathfrak{S}_q[\textstyle\int_A, R_{\int}](\psi) = \underbrace{q\,\mathrm{tr}(R_{\int}) + \mathrm{tr}(\mathcal{D}_\nabla^{2})}_{=:\, V(R_{\int})} + \int_A S(\psi)\cdot\mathcal{D}_\nabla\psi .
$$

Let $\lambda \in R$, and replace $\int_A$ by $\lambda\int_A$ and its curvature $R_{\int}$ by any endomorphism $R'$ of $A$. Suppose that the coupling $\int_A S(\psi)\cdot\mathcal{D}_\nabla\psi$ is not a zero divisor for at least one state $\psi$. Then for $\mu \in R$

$$
  \mathfrak{S}_q[\lambda\textstyle\int_A, R'] = \mu\,\mathfrak{S}_q[\textstyle\int_A, R_{\int}] \text{ for all } \psi
  \quad\Longleftrightarrow\quad
  \mu = \lambda \ \text{ and } \ V(R') = \lambda\, V(R_{\int}) .
$$

In particular the action is not unique up to a scalar. If the curvature is unchanged, $R' = R_{\int}$, and $(\lambda - 1)\,V(R_{\int}) \neq 0$, then the rescaled action is not a multiple of the original one. This already happens for $A = R = \mathbb{Z}$, $\mathcal{D}_\nabla = S = \int_A = \mathrm{id}$, $R_{\int} = 0$ and $\lambda = 2$, where the two actions are $1 + 2\psi^2$ and $1 + \psi^2$.
