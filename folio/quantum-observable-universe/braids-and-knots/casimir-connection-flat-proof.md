Write $C_\alpha = x_\alpha x_{-\alpha} + x_{-\alpha} x_\alpha$ and $\nabla_i = \partial_i - h A_i$ with $A_i = \sum_{\alpha \in P} L^i_\alpha C_\alpha$, $L^i_\alpha = \partial_i \alpha / \alpha$. The $C_\alpha$ act on $M$ alone, so they commute with functions and with every $\partial_i$; the $L^i_\alpha$ are functions and commute with each other. Then
$$
  [\nabla_i, \nabla_j] = [\partial_i, \partial_j] - h\bigl([\partial_i, A_j] - [\partial_j, A_i]\bigr) + h^2 [A_i, A_j],
$$
and each of the three terms vanishes.

*Derivatives.* The $\partial_i$ commute on polynomials, and a derivation of a localisation is determined by its values on the polynomials, so $[\partial_i, \partial_j] = 0$.

*First order.* $[\partial_i, A_j] = \sum_\alpha \partial_i(L^j_\alpha)\, C_\alpha$. Since $\alpha$ is linear, $\partial_i \partial_j \alpha = 0$ and $\partial_i (L^j_\alpha) = -\partial_i\alpha\, \partial_j \alpha / \alpha^2$, which is symmetric in $i$ and $j$: the forms $d\alpha / \alpha$ are closed.

*Second order*, the computation behind Kohno's flatness criterion
\cite[Lemma 2.1]{toledano-laredo2000}. By Cartan's criterion $\kappa$ is nondegenerate, so the root vectors exist. In every representation they satisfy $[x_\alpha, x_\beta] = N_{\alpha\beta}\, x_{\alpha+\beta}$, with $N_{\alpha, -\alpha-\beta} = -N_{\alpha\beta}$ by invariance of $\kappa$. From this, $C_\alpha$ commutes with $C_\Pi = \sum_{\beta \in \Pi \cap P} C_\beta$ for every plane $\Pi \ni \alpha$ of roots. In $[x_\alpha, C_\Pi]$ the term of $\beta$ cancels the term of $\alpha + \beta$, and what remains cancels between $\alpha$ and $-\alpha$. Two distinct positive roots are independent, so they lie in exactly one plane, and $[A_i, A_j]$ is the sum over the planes $\Pi$ of $[A^\Pi_i, A^\Pi_j]$, where $A^\Pi_i$ sums over $\Pi \cap P$ only. Fix $\gamma \in \Pi \cap P$ and $\delta$ with $\gamma, \delta$ spanning $\Pi$. For $\alpha = a\gamma + b\delta$,
$$
  L^i_\alpha - L^i_\gamma = \frac{b}{\alpha \gamma}\, \omega_i, \qquad \omega_i = \gamma\, \partial_i \delta - \delta\, \partial_i \gamma .
$$
Hence $A^\Pi_i = L^i_\gamma C_\Pi + \omega_i X$ with $X = \sum_\alpha \frac{b}{\alpha\gamma} C_\alpha$, the same $X$ for every $i$. Since $C_\Pi$ commutes with each $C_\alpha$, it commutes with $X$, and so $[A^\Pi_i, A^\Pi_j] = 0$.
