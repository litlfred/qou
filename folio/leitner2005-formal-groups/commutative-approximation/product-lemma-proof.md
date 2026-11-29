By assumption, we may write $m(x_i) = x_i\otimes 1 + 1\otimes x_i + \sum_{a,b} c^i_{a,b}\, x_i^a\otimes x_i^b$. We compute

$$
\delta_I\cdot\delta_J = \sum_K\langle\delta_I\cdot\delta_J, x^K\rangle\,\delta_K = \sum_K\Bigl\langle\delta_I\otimes\delta_J,\ \prod_{i=1}^n\Bigl(x_i\otimes 1 + 1\otimes x_i + \sum_{a,b} c^i_{a,b}\, x_i^a\otimes x_i^b\Bigr)^{K_i}\Bigr\rangle\,\delta_K.
$$

Consider the term

$$
\Bigl(x_i\otimes 1 + 1\otimes x_i + \sum_{a,b} c^i_{a,b}\, x_i^a\otimes x_i^b\Bigr)^{K_i} = \sum_{d_i+e_i=K_i} x_i^{d_i}\otimes x_i^{e_i} + \sum_{f_i=1}^{K_i}\binom{K_i}{f_i}\Bigl(\sum_{a,b} c^i_{a,b}\, x_i^a\otimes x_i^b\Bigr)^{f_i}(x_i\otimes 1 + 1\otimes x_i)^{K_i - f_i}.
$$

If $i\le i_0$, in order that the pairing $\langle\ ,\ \rangle\ne 0$, we cannot have any terms in the above expression of the form $x_i^m\otimes x_i^{m'}$ for $m'\ge 1$. Recalling $c^i_{a,b} = 0$ if $a = 0$ or $b = 0$, this implies that none of the terms of the form $(\sum_{a,b} c^i_{a,b}\, x_i^a\otimes x_i^b)^{f_i}$ can contribute as $f_i\ge 1$. Thus we only need to check the contribution of terms of the form $\sum_{d_i+e_i=K_i} x_i^{d_i}\otimes x_i^{e_i}$. Here we must have $e_i = 0$, and so $d_i = K_i$. Then, as $m(x_j)$ does not contribute any terms of the form $x_i^m\otimes 1$ for $j\ne i$ we conclude that $K_i = I_i$. When $i > i_0$, we cannot have any terms in the above expression of the form $x_i^m\otimes x_i^{m'}$ for $m\ge 1$. A similar argument shows that $d_i = 0$ and $e_i = K_i = J_i$. $\square$

> **Erratum E6.20.** The expansion is missing binomial coefficients: the first sum is $\sum_{d_i+e_i=K_i}\binom{K_i}{d_i}x_i^{d_i}\otimes x_i^{e_i}$. Harmless: the only term used, $d_i = K_i$, $e_i = 0$ (or $d_i = 0$), has coefficient $1$, so the conclusion stands.
