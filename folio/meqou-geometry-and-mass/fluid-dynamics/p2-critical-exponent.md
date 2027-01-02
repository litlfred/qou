Let $q > 1$ and let $R \ge 2$ be a number that does not depend on $q$. Let $N$ be the largest integer with $q^N \le R$. Let
$$
  S = \sum_{k=1}^{N} [k]_q^2\, E_q(k), \qquad E_q(k) = [k]_q^{-5/3}\, \frac{k}{[k]_q},
$$
be the enstrophy of the [deformed Kolmogorov spectrum](#conj:q-turbulence-spectrum), with its constant factor left out and cut off at $N$ modes.

1. $N^4 \le 16\,R^2\,S^3$ and $S^3 \le N^4$.
2. $1 < 2(N+1)(q-1)$ and $N(q-1) \le R - 1$.
3. For neighbouring modes, $\dfrac{[k+1]_q^{2/3} - [k]_q^{2/3}}{[k+1]_q - [k]_q} \le [k+1]_q^{-1/3}$.
4. The spectrum falls from the first mode to the second: $[2]_q^{-5/3} < [1]_q^{-5/3}$.
5. At $q = 1$ one has $[k]_1 = k$, so $E_1(k) = k^{-5/3}$.

So as $q \to 1$ with $R$ fixed, $S$ lies between two positive multiples of $(q-1)^{-4/3}$, and no logarithm of $q - 1$ occurs. The statement is about the spectrum. That a flow has this spectrum is an assumption of the cascade model and is not proved here.

**Remark (not part of the statement).** For a flow that spans $n$ grains the cascade model takes $R = (2n)^{3/4}$, which does not depend on $q$. If instead one assumes that the mean dissipation $\nu_q\,\Omega$ stays bounded away from zero and from infinity, then $\Omega$ has order $\nu_q^{-1}$, that is $(q-1)^{-1}$. The two assumptions give different exponents, $4/3$ and $1$. Which exponent a $q$-Navier--Stokes flow has, and whether its enstrophy diverges at all, is [Part A of the regularity-breakdown conjecture](#conj:regularity-breakdown).
