An ideal that contains an invertible element contains $1$, so it is the whole algebra. The least $\ell$ with $x \in J^\ell(q)$ is therefore the same for every invertible $x$: it is the first index at which the filtration has become everything. It remains to see that the words in question are invertible, and a product of invertible elements is invertible, so only the letters need checking.

The quadratic relation $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ says that $\sigma_i\,(\sigma_i - (q - q^{-1})) = 1$, which gives $\sigma_i^{-1}$. For the average, write $a_i = \tfrac12(\sigma_i + \sigma_i^{-1}) = \sigma_i - \tfrac12(q - q^{-1})$. Completing the square in the same relation gives

$$
  a_i^2 \;=\; 1 + \tfrac14 (q - q^{-1})^2 \;=\; \Bigl(\tfrac{q + q^{-1}}{2}\Bigr)^2 ,
$$

a scalar, which is invertible when $2$ and $q + q^{-1}$ are. So $a_i$ is invertible as well, although it is not a braid.

For the confinement filtration, $J^\ell(q)$ is the sum of the blocks of energy at most $E_\ell(q)$, and this is all of $H_n(R, q)$ exactly when $E_\ell(q)$ is at least the energy of every block $\lambda \vdash n$. $\square$
