**Definition 5.1.2.**

**5.1.2.1** We define for $a\in\mathbb{Z}_{\ge 0}$ the *$p$-factorial* as the (finite) product $a!_p := \prod_{r\ge 0} a_r!$, where again the $a_r$'s are defined by $a$'s $p$-adic expansion. For a multi-index, $I!_p := \prod_i (I_i)!_p$.

**5.1.2.2** Let $G$ be a formal group over $k$ a commutative $\mathbb{F}_p$-algebra. Let $x_< = \{x_1 < \dots < x_n\}$ be the choice of an ordered coordinate system for $G$. For a multi-index $I$, we define $\delta^I_{x_<} := \delta^I_<$ to be the ordered product

$$
\delta^I_< := \prod_{1\le i\le n}\Bigl(\prod_{r\ge 0}\underbrace{\delta_{x_i^{p^r}}\cdots\delta_{x_i^{p^r}}}_{I_i^r\text{-times}}\Bigr)
$$

where for the multi-index $I = (I_1,\dots,I_n)$ we obtain the $I_i^r$'s from the $p$-adic expansion of $I_i$: $I_i = I_i^0 p^0 + I_i^1 p^1 + I_i^2 p^2 + \dots + I_i^k p^k$, $0\le I_i^r < p$. The $\delta^I_<$ form the *multiplicative basis* of $\mathrm{Dist}(G)$ with respect to $x_< = \{x_1 < \dots < x_n\}$.

> **Erratum E5.4.** The extension of $!_p$ to multi-indices, used in [Proposition 5.1.3](#prop:change-of-basis), is not stated in the thesis; it is added above in the evident way. "again" refers to no earlier $p$-adic expansion. Typographical: a "$+$" is missing before $I_i^kp^k$.
