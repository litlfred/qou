**Proposition 6.2.5.** Adopt the assumptions and notations of [Proposition 6.2.2](#prop:commutative-model) and (Def. 2). Denote the multiplication of $C_x$ by $\cdot$. We define for multi-indices $I = (I_1,\dots,I_n)$ and $J = (J_1,\dots,J_n)$ the following $k$-linear map on $C$:

$$
\pi_<(\delta^I_<, \delta^J_<) := \sum_{(i,r)>(j,s)} I_i^r J_j^s\,\delta_<^{I-p^r\epsilon_i}\cdot\delta_<^{J-p^s\epsilon_j}\cdot\pi_<(\delta_{x_i^{p^r}}, \delta_{x_j^{p^s}}).
$$

Here $\pi_<(\delta_{x_i^{p^r}}, \delta_{x_j^{p^s}}) := q\circ\pi_<(\delta_{x_i^{p^r}}, \delta_{x_j^{p^s}})$ if $(i,r) > (j,s)$ and $0$ if $(i,r)\le(j,s)$, where $(i,r) > (j,s)$ if $i > j$ or if $i = j$ and $r > s$. Then:

1. $\pi_<(\delta_{x_i^{p^r}}, \delta_{x_i^{p^s}}) = 0$.
2. $\pi_<$ is skewed, filtered, strictly non-commutative and has internal symmetry with respect to the sub-algebras $C_{x_i} := TX_i/(F_\eta := \eta^p - R_<(\eta),\ \eta\zeta - \zeta\eta \mid \eta,\zeta\in X_i) = SX_i/(F_\eta \mid \eta\in X_i)$ where $X_i := \{\delta_{x_i^{p^r}} \mid r\ge 0\}$.
3. $\pi_<$ is skew Poisson with respect to $x$.

> **Erratum E6.12.** "a $k$-linear map on $C$" is on $C_x$; "(Def. 2)" is [Definition 6.2.4](#def:skew-poisson), 6.2.4.2. In the sum, $\delta_<^{I-p^r\epsilon_i}$ means the multiplicative basis element whose $r$-th $p$-adic digit in slot $i$ is lowered by one.
