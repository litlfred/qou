Let the ground ring $R$ of the $q$-shuffle Hopf algebra $\mathcal{H}_q$ be one in which every Jackson integer $[n]_q$, $n \geq 1$, is a unit, and let $\widehat{\mathcal{H}}_q$ be the completion of $\mathcal{H}_q$ in its grading, in which the [$q$-exponential](#def:q-exponential) $\exp_q$ lives. A primitive is an element $p$ with $\Delta_q(p) = p \otimes 1 + 1 \otimes p$ and $\epsilon(p) = 0$; such a $p$ lies in positive degree, so the series

$$
  \mathcal{E}_q(p) = \sum_{n \geq 0} \frac{p^n}{[n]_q!}
$$

converges in $\widehat{\mathcal{H}}_q$. Then there is at most one primitive $p \in \widehat{\mathcal{H}}_q$ with $\mathcal{E}_q(p) = \exp_q$: if $\ell_1$ and $\ell_2$ are primitives with $\mathcal{E}_q(\ell_1) = \mathcal{E}_q(\ell_2) = \exp_q$, then $\ell_1 = \ell_2$. This is the sense in which the [$q$-logarithm](#def:q-logarithm), the primitive with $\log_q \circ \exp_q = \mathrm{id}$, is well defined: the composite $\log_q \circ \exp_q$ of a primitive with a grouplike has no meaning in $\mathcal{H}_q$, and $\mathcal{E}_q(\log_q) = \exp_q$ is the relation it stands for.

The difference $\ell_1 - \ell_2$ is again primitive with vanishing counit, but that alone gives nothing: $\log_q$ is itself a non-zero primitive with vanishing counit, so "every primitive with vanishing counit is zero" is false here, and the conjecture rests on the normalisation $\mathcal{E}_q(p) = \exp_q$ and on the grading of $\mathcal{H}_q$. In the reading of $\log_q$ as the compositional inverse series of $\exp_q$ in $R[[x]]$, a different object, uniqueness is part of the [existence statement](#conj:q-logarithm-exists).
