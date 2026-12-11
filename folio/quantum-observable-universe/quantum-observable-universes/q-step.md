Let $R$ be a commutative ring and let the :refterm[aether deformation parameter]{#aether-parameter} $q$ be a unit of $R$. The **:defterm[$q$-steps]{#q-step}** are the forward step, the backward step and the two-sided step

$$
  \Delta_+ = q - 1, \qquad \Delta_- = 1 - q^{-1}, \qquad h = q - q^{-1}.
$$

The **:defterm[symmetric $q$-integer]{#symmetric-q-integer}** is $[n]_q = \sum_{i=0}^{n-1} q^{i}\, q^{-(n-1-i)}$, so that $[2]_q = q + q^{-1}$. The steps satisfy

$$
  h = \Delta_+ + \Delta_- = (q+1)\,\Delta_-, \qquad \Delta_+ = q\,\Delta_-, \qquad q^{-1} + \Delta_- = 1, \qquad [n]_q\, h = q^n - q^{-n}.
$$

On the archimedean side, with $q = e^{\lambda}$ for real $q > 0$, the logarithmic step is $\lambda = \ln q$, and $\Delta_+ = e^{\lambda} - 1$, $\Delta_- = 1 - e^{-\lambda}$ and $h = 2\sinh\lambda$.

A block that uses a step names it from this list. In the notation used later, $\hbar_q = \Delta_-$, $c_q = 1/\Delta_+$ and $t_P = 1/\Delta_-$. The Jackson derivative divides by $\Delta_+ x$ and the symmetric $q$-derivative by $h x$.
