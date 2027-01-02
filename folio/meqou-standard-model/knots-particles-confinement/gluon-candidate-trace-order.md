*Let $R$ be a commutative ring with $qq^{-1} = 1$, and let $T = [2]_q^2\,\mathrm{tr}_M$ be the cleared Markov trace on $H_3(q)$ with $\mathrm{tr}_M(1) = 1$ and $[2]_q\,\mathrm{tr}_M(\sigma_i) = q^2$. Then*

| word | crossings | writhe | uses both generators | $T$ |
|---|---|---|---|---|
| $1$ | $0$ | $0$ | no | $(q + q^{-1})^2$ |
| $\sigma_1$ | $1$ | $1$ | no | $q^3 + q$ |
| $\sigma_0^2$ | $2$ | $2$ | no | $q^4 + q^2 + 1 + q^{-2}$ |
| $\sigma_1\sigma_0$ | $2$ | $2$ | yes | $q^4$ |
| $\sigma_0\sigma_1^{-1}$ | $2$ | $0$ | yes | $1$ |

*If $R$ is strictly ordered, $q > 1$ and $q^3 < q^2 + 1$, then*

$$
  0 < T(\sigma_0\sigma_1^{-1}) < T(\sigma_1\sigma_0) < T(\sigma_1) < T(1) < T(\sigma_0^2).
$$

So the rules one might use to single out a stabiliser word disagree on these five candidates. The fewest crossings selects $1$, or $\sigma_1$ if a crossing is required. The fewest crossings among positive words that connect all three strands selects $\sigma_1\sigma_0$. The smallest trace selects $\sigma_0\sigma_1^{-1}$, whose cleared trace is the constant $1$. [The stabiliser catalogue](#rem:gluon-stabiliser-ledger) describes a different and larger search: words of length at most three in the four positive letters $\sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0$, with the trace taken of the product with a nucleon word. The word $\sigma_0\sigma_1^{-1}$ is not in that search.

> **Scope.** The proposition compares five words; it does not search all words up to a crossing bound. It shows that the choice of rule is a real input. Which rule is the physical one is left open: the Lean development records it as a premise with no selected value.
