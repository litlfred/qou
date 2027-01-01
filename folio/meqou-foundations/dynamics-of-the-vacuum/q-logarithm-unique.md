Let the ground ring $R$ of the $q$-shuffle Hopf algebra $\mathcal{H}_q$ be one in which every Jackson integer $[n]_q$, $n \geq 1$, is a unit, and let $\widehat{\mathcal{H}}_q = \prod_{d \geq 0} (\mathcal{H}_q)_d$ be the completion of $\mathcal{H}_q$ in its grading, in which the [$q$-exponential](#def:q-exponential) $\exp_q$ lives. A primitive is an element $p$ with $\Delta_q(p) = p \otimes 1 + 1 \otimes p$ and $\epsilon(p) = 0$; such a $p$ has no component in degree $0$, so the series

$$
  \mathcal{E}_q(p) = \sum_{n \geq 0} \frac{p^n}{[n]_q!}
$$

converges in $\widehat{\mathcal{H}}_q$. Then there is at most one primitive $p \in \widehat{\mathcal{H}}_q$ with $\mathcal{E}_q(p) = \exp_q$: if $\ell_1$ and $\ell_2$ are primitives with $\mathcal{E}_q(\ell_1) = \mathcal{E}_q(\ell_2) = \exp_q$, then $\ell_1 = \ell_2$. More generally, $\mathcal{E}_q$ is injective on the elements of $\widehat{\mathcal{H}}_q$ with no component in degree $0$.

This is what makes the [$q$-logarithm](#def:q-logarithm), the primitive with $\mathcal{E}_q(\log_q) = \exp_q$, well defined whenever it exists. For its series reading, the compositional inverse $\log_q(1+y)$ of $\exp_q$ in $R[[y]]$, both existence and uniqueness are part of the [existence statement](#prop:q-logarithm-exists).
