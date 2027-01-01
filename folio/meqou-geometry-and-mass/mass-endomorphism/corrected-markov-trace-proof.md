The idea is to rewrite the word so that the Markov property can be
applied to the one generator that is entitled to it, $\sigma_1$, and to
let the Hecke relation absorb the repeated $\sigma_0$ that is left behind.

Recall the properties of the Markov trace
([Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace)): it is linear, satisfies
$\mathrm{tr}_M(ab) = \mathrm{tr}_M(ba)$ and $\mathrm{tr}_M(1) = 1$, and
satisfies $\mathrm{tr}_M(x\sigma_n) = z\,\mathrm{tr}_M(x)$ only when
$x \in H_n(q)$, that is, when $\sigma_n$ is the largest generator in the
word and does not occur in $x$.

1. In $\sigma_0\sigma_1\sigma_0$ the largest generator $\sigma_1$ sits
   between two copies of $\sigma_0$, so the Markov property does not yet
   apply. Cyclicity moves the final $\sigma_0$ to the front:
   $\mathrm{tr}_M(\sigma_0 \sigma_1 \sigma_0)
   = \mathrm{tr}_M(\sigma_0^2 \sigma_1)$.

2. Now $\sigma_1$ stands alone at the right and $x = \sigma_0^2$ lies in
   $H_2(q)$, which is exactly the hypothesis of the Markov property:
   $\mathrm{tr}_M(\sigma_0^2 \sigma_1) = z\,\mathrm{tr}_M(\sigma_0^2)$.

3. The square $\sigma_0^2$ is not a basis word, but the Hecke relation
   $\sigma_0^2 = h\sigma_0 + 1$ reduces it to one, and linearity with
   $\mathrm{tr}_M(\sigma_0) = z$, $\mathrm{tr}_M(1) = 1$ gives
   $\mathrm{tr}_M(\sigma_0^2) = hz + 1$.

Combining the three steps,
$\mathrm{tr}_M(\sigma_0 \sigma_1 \sigma_0) = z(hz + 1) = hz^2 + z$.

The value $z^3$ arises if one instead peels the outer $\sigma_0$ with the
Markov property. That step is invalid, because $\sigma_0$ is not the
largest generator of $\sigma_0\sigma_1\sigma_0$; the extra term $hz^2$
is the contribution of the Hecke relation, which the invalid step
never meets. $\square$
