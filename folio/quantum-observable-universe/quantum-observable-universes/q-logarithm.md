A primitive of $\mathcal{H}_q$ satisfies $\Delta_q(p) = p \otimes 1 + 1 \otimes p$ and $\epsilon(p) = 0$, so it has no component in degree $0$. Let every Jackson integer $[n]_q$, $n \geq 1$, be a unit in the ground ring $R$, and let $\widehat{\mathcal{H}}_q = \prod_{d \geq 0} (\mathcal{H}_q)_d$ be the completion of $\mathcal{H}_q$ in its grading, in which the [$q$-exponential](#def:q-exponential) $\exp_q$ lives. For an element $p$ with no component in degree $0$ the series $\mathcal{E}_q(p) = \sum_{n \geq 0} p^n/[n]_q!$ converges in $\widehat{\mathcal{H}}_q$. A **:defterm[$q$-logarithm]{#q-logarithm}** is a primitive $\log_q \in \widehat{\mathcal{H}}_q$ with

$$
  \mathcal{E}_q(\log_q) \;=\; \exp_q .
$$

There is at most one such primitive ([uniqueness of the $q$-logarithm](#prop:q-logarithm-unique)), so $\log_q$ names it. In the power-series ring $R[[x]]$ the relation reads $\exp_q\bigl(\log_q(1 + y)\bigr) = 1 + y$: there $\log_q(1 + y)$ is the compositional inverse of $\exp_q(x) - 1$, which exists and is unique ([existence of $\log_q$](#prop:q-logarithm-exists)).
