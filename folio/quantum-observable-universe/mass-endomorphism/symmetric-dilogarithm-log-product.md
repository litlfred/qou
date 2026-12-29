The [two q-dilogarithms](#def:quantum-dilogarithm-disambiguation) $\Phi_q$ and $\mathrm{Li}_2^q$ are different functions, but each one determines the other: up to a factor, $\mathrm{Li}_2^q$ is the logarithm of $\Phi$ for the parameter $q^2$.

*Let $q, z \in \mathbb{C}$ with $|q| > 1$ and $|z| < |q|$. Write $[n]_q = (q^n - q^{-n})/(q - q^{-1})$, $\mathrm{Li}_2^q(z) = \sum_{n \geq 1} z^n / (n\,[n]_q)$ and $\Phi_q(z) = \prod_{k \geq 1} (1 - q^{-k} z)^{-1}$, and let $\log$ be the principal branch. Then:*

1. *The series $\mathrm{Li}_2^q(z)$ converges absolutely, and*
$$
\mathrm{Li}_2^q(z) = -(q - q^{-1}) \sum_{k \geq 0} \log\bigl(1 - q^{-(2k+1)} z\bigr) .
$$
2. *Therefore* $\exp\bigl(\mathrm{Li}_2^q(z) / (q - q^{-1})\bigr) = \prod_{k \geq 0} \bigl(1 - q^{-(2k+1)} z\bigr)^{-1} = \Phi_{q^2}(q z)$.
3. *In the same way, the series $\sum_{n \geq 1} z^n / (n (q^n - 1))$ converges absolutely, and* $\exp\bigl(\sum_{n \geq 1} z^n / (n (q^n - 1))\bigr) = \Phi_q(z)$.
4. *If $|z| < 1$, the mean of the series in part 3 and the same series with $q^{-1}$ in place of $q$ is*
$$
\frac12 \sum_{n \geq 1} \Bigl( \frac{z^n}{n (q^n - 1)} + \frac{z^n}{n (q^{-n} - 1)} \Bigr) = \tfrac12 \log(1 - z) .
$$

By part 4 the symmetric function $\mathrm{Li}_2^q$ is not the mean of the series of $\log \Phi_q$ in part 3 and its image under $q \mapsto q^{-1}$: that mean does not depend on $q$ at all. The symmetry of $\mathrm{Li}_2^q$ comes from $[n]_{q^{-1}} = [n]_q$.
