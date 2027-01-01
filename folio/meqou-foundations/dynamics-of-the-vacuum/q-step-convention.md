The physical scales use two different [$q$-steps](#def:q-step): the [speed](#def:information-speed-of-light) $c_q = 1/\Delta_+$ uses the forward step, while the [quantum Planck constant](#def:quantum-planck-constant) $\hbar_q = \Delta_-$ and the tick $t_P = 1/\Delta_-$ use the backward step. This pairing is a convention, not a consequence of the algebra.

Over a commutative ring $R$ with $q$ a unit, call a step $a\,q + b + c\,q^{-1}$ *normalised* when it vanishes at $q = 1$ and has slope $1$ there, that is $a + b + c = 0$ and $a - c = 1$. Every normalised step has the form

$$
  \Delta_+ + c\,\Delta_+\Delta_-, \qquad c \in R,
$$

so the forward step is $c = 0$ and the backward step is $c = -1$; the choice is one free coefficient. The two-sided step $h$ is normalised only after dividing by $2$, since no bar-odd Laurent polynomial over $\mathbb{Z}$ has slope $1$ at $q = 1$ (its slope is even). The logarithmic step $\ln q$ is not a Laurent polynomial in $q$ at all. None of these facts selects one step, so the assignment of a step to each physical scale is fixed by convention: forward for $c_q$, backward for $\hbar_q$ and $t_P$.
