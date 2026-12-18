A primitive of $\mathcal{H}_q$ satisfies $\Delta_q(p) = p \otimes 1 + 1 \otimes p$ and $\epsilon(p) = 0$, so it has no component in degree $0$. Let every Jackson integer $[n]_q$, $n \geq 1$, be a unit in the ground ring $R$, and let $\widehat{\mathcal{H}}_q = \prod_{d \geq 0} (\mathcal{H}_q)_d$ be the completion of $\mathcal{H}_q$ in its grading, in which the [$q$-exponential](#def:q-exponential) $\exp_q$ lives. For an element $p$ with no component in degree $0$ the series $\mathcal{E}_q(p) = \sum_{n \geq 0} p^n/[n]_q!$ converges in $\widehat{\mathcal{H}}_q$. A **:defterm[$q$-logarithm]{#q-logarithm}** is a primitive $\log_q \in \widehat{\mathcal{H}}_q$ with

$$
  \mathcal{E}_q(\log_q) \;=\; \exp_q .
$$

There is at most one such primitive ([uniqueness of the $q$-logarithm](#prop:q-logarithm-unique)), so $\log_q$, when it exists, names it. Its series reading inverts $\exp_q$ under composition: in $R[[y]]$ there is exactly one series $\log_q(1 + y) \in y\,R[[y]]$ with $\exp_q\bigl(\log_q(1 + y)\bigr) = 1 + y$ ([existence of $\log_q$](#prop:q-logarithm-exists)).
