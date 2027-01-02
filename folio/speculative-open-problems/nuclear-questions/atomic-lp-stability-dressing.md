One could try to call an atom stable when no operator cancels its trace. Let $a$ be the element of the Hecke algebra $H_n(q)$ that belongs to the atom, for a real $q > 0$. One looks for an operator $X$ with $\mathrm{tr}_M(X) = 1$ and $\mathrm{tr}_M(Xa) = 0$, and calls $a$ stable if there is none. This test says nothing about binding.

The reason is linear algebra. Both $X \mapsto \mathrm{tr}_M(X)$ and $X \mapsto \mathrm{tr}_M(Xa)$ are linear functions. The operator exists unless the first is a multiple of the second, that is, unless $\mathrm{tr}_M(X) = c\,\mathrm{tr}_M(Xa)$ for some number $c$ and all $X$. Then $1 - ca$ has trace $0$ against every operator, so that the trace cannot tell $a$ from a number. Hence only elements that behave as numbers pass the test, whatever the number of strands.

*Example.* The bare [hydrogen atom](#meqou-standard-model:def:atomic-braid) on two strands is $a = \sigma_0^{-1}$, with $\sigma_0^2 = (q - q^{-1})\sigma_0 + 1$ and $\mathrm{tr}_M(\sigma_0) = q^3/(q^2+1)$. For every $q > 0$ it fails the test. The only operator $X = \alpha + \beta\sigma_0$ with trace $1$ that cancels its trace has

$$
  \alpha = \frac{(q^2+1)^2}{q^4+q^2+1},
  \qquad
  \beta = -\frac{q^2+1}{q\,(q^4+q^2+1)} .
$$

It does not help to allow only positive operators $X$. On two strands both eigenvalues of $\sigma_0$ have a positive weight in the trace. So a positive $X$ of trace $1$ that cancels the trace of $a$ exists exactly when the eigenvalues of $a$ have opposite signs or one of them is $0$. The bare pair $(q^{-1}, -q)$ has opposite signs, and so has the dressed pair $(q^5, -q^{-5})$ of the hydrogen atom. Dressing changes nothing.

The condition [LP-stable](#meqou-standard-model:def:lp-stable) of the monograph is a different one.
