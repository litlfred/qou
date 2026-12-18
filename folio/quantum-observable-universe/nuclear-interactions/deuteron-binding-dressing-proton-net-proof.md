**Scope.** This proof assumes [the Borromean quark model](#def:borromean-quark), which supplies the single-wrap elements $p$ and $n$. Granted them, every step is an identity in $\mathbb{Z}[q, q^{-1}]$ and needs no order and no division except by $q^2 + 1$ in the Markov weights.

The idea is that characters are linear, so it suffices to evaluate each character on the difference $n - p = \tfrac{h^2}{2}\gamma - \tfrac h2\sigma_0 - \tfrac h2\sigma_1$, whose $L_+$ parts have cancelled.

**Step 1: the two-dimensional channel.** On $\gamma, \sigma_0, \sigma_1$ the character $\chi_{(2,1)}$ takes the values $2, h, h$, so $\chi_{(2,1)}(n - p) = h^2 - \tfrac h2 h - \tfrac h2 h = 0$. The two nucleons have the same two-dimensional character.

**Step 2: the trivial channel.** With $\chi_{(3)}(T_w) = q^{\ell(w)}$,
$$
\chi_{(3)}(n - p) = \tfrac{h^2}{2} - hq = -\frac hq\Bigl(q^2 - \tfrac{hq}{2}\Bigr) = -\frac hq\,\chi_{(3)}(p),
$$
using $\chi_{(3)}(p) = q^2 - \tfrac h2 q$ and $h^2/2 = (h/q)(hq/2)$.

**Step 3: the sign channel.** With $\chi_{(1,1,1)}(T_w) = (-q^{-1})^{\ell(w)}$,
$$
\chi_{(1,1,1)}(n - p) = \tfrac{h^2}{2} + \frac hq = hq\Bigl(q^{-2} + \frac{h}{2q}\Bigr) = hq\,\chi_{(1,1,1)}(p).
$$

**Step 4: the trace.** At $z = q^3/(q^2+1)$ the Markov trace is $\mathrm{tr}_M = y_{(3)}\chi_{(3)} + y_{(2,1)}\chi_{(2,1)}$ with $y_{(3)} = (q^4+1)/(q^2+1)^2$, $y_{(2,1)} = q^2/(q^2+1)^2$ and no sign term. This is checked on the six basis words: for example on $\sigma_0\sigma_1\sigma_0$ both sides give $hz^2 + z$, because $(q^2+1)^2(hz^2 + z) = q^7 + q^3 = (q^4+1)q^3$. Applying it to $n - p$ and using Steps 1 and 2 gives $\mathrm{tr}_M(n - p) = -\tfrac hq\,y_{(3)}\chi_{(3)}(p)$.

**Step 5: the $Q$-value.** For $q > 1$ we have $h > 0$ and $\chi_{(3)}(p) = q(q - \tfrac h2) = \tfrac{q^2 + 1}{2} > 0$, so $|\mathrm{tr}_M(n-p)| = \tfrac hq\,y_{(3)}\chi_{(3)}(p)$, and multiplying by $E_0$ gives the stated form of $\mathfrak{Q}_\beta$. ∎

The Lean proofs state the nucleons doubled, $2p$ and $2n$, so that no $\tfrac12$ appears, and work over any commutative ring with $q\,q^{-1} = 1$ and $w\,(q^2+1) = 1$ (`QOU.MassTheory.NucleonCharacterChannels`).
