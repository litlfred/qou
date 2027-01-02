Conjugation can be moved around the trace of the word alone, but not around the trace of the word times a fixed braid $T_v$, and stability tests the second kind.

*Same trace.* The trace is cyclic, so $\mathrm{tr}_M(T_{\sigma_0^3}\, T_\beta\, T_{\sigma_0^3}^{-1}) = \mathrm{tr}_M(T_\beta)$.

*The word $\beta$ is stable.* By the [proton proposition](#prop:categorical-proton-exists), $\beta$ is LP-stable at $q > 1$ exactly when $q^{14} - 3q^{12} + 3q^{10} - 5q^8 + 4q^6 - 4q^4 + 3q^2 - 1 \leq 0$, and this holds at $q = 13/10$.

*The word $\beta'$ is not.* Take for $v$ the permutation braid $\sigma_1\sigma_0$. Multiply out $\beta'$ with $\sigma_i^2 = h\sigma_i + 1$ and $\sigma_i^{-1} = \sigma_i - h$, where $h = q - q^{-1} = 69/130$, and use the traces $1, z, z, z^2, z^2, hz^2 + z$ of $1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0$. This gives

$$
  \mathrm{tr}_M(T_v\, T_{\beta'}) = -\frac{27080041797655474633444661}{99755783286854890000000000} < 0 . \qquad \square
$$
