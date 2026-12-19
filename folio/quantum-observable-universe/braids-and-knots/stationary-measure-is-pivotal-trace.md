Let $V$ be the two-dimensional carrier object of [the asymmetric-exclusion Markov-trace derivation](#rem:exclusion-forces-convention-d) in the ribbon category $\mathbf{C}$ of $U_q(\mathfrak{sl}_2)$-modules, with :refterm[categorical bra–ket]{#categorical-bra-ket} basis states $|0\rangle, |1\rangle \in \operatorname{Hom}_{\mathbf{C}}(\mathbf{1}, V)$ representing a hole and a particle. The pivotal element $K$ acts by $q^{-1}$ on a hole and by $q$ on a particle, and the quantum dimension of $V$ is $[2] = q + q^{-1}$.

**The measure is the trace.** Write $\mu_\rho$ for the product measure of density $\rho = q^{2}/(1 + q^{2})$ on configurations $c \in \{0,1\}^{n}$. For every operator $M$ on $V^{\otimes n}$,
$$
  \frac{\operatorname{Tr}\bigl(K^{\otimes n} M\bigr)}{[2]^{n}}
  \;=\; \sum_{c} \mu_\rho(c)\, M_{cc}.
$$
The proof is one site at a time: $q^{-1}/[2] = 1/(1+q^{2}) = 1 - \rho$ and $q/[2] = \rho$. The stationary measure of the preceding remark is therefore not extra data. It is the pivotal trace divided by the quantum dimension, and the total mass $1$ is the statement $\operatorname{Tr}(K^{\otimes n}) = [2]^{n}$.

The dictionary between the two descriptions is:

| Exclusion process | Ribbon category |
|---|---|
| configurations of $n$ sites | the tensor power $V^{\otimes n}$ |
| one update $\sigma/q$ | the braiding $c_{V,V}$, divided by $q$ |
| stationary measure $\mu_\rho$ | $K^{\otimes n}/[2]^{n}$ |
| expected diagonal entry | the normalised pivotal trace |
| two states per site | $\operatorname{End}(V^{\otimes n})$ is the Temperley–Lieb quotient |

**Why sampling estimates the trace.** Let $w$ be a word in the generators $\sigma_i$ alone. Each $\sigma_i/q$ is column-stochastic with entries $1$, $q^{-2}$ and $1 - q^{-2}$, all non-negative for $q > 1$. The diagonal entry $(\sigma_w/q^{|w|})_{cc}$ is then the probability that the exclusion process, started at $c$ and updated by the letters of $w$ in order, returns to $c$. By the identity above, $q^{-|w|}$ times the normalised trace of $w$ is the probability of return when $c$ is drawn from $\mu_\rho$. Drawing $c$, running the updates and recording whether the walk returns is therefore an unbiased estimate of the trace. The identity is the reason the estimate is correct: the sampling law is the pivotal structure, not a choice.

**Where sampling fails.** The inverse $\sigma_i^{-1} = \sigma_i - (q - q^{-1})$ has the diagonal entry $-(q - q^{-1}) < 0$ on the configuration $10$. A change of basis by a diagonal matrix leaves diagonal entries unchanged, so no rescaling of the basis makes $\sigma_i^{-1}$ non-negative. The same holds for the $\mathfrak{n}$–$\mathfrak{n}$ crossing of the transfer matrix. A sample average over such a word has terms of both signs, and its variance is not controlled by the trace.

**Scope**

- The identity holds for every $n$ and every operator $M$. It does not depend on $M$ being stochastic.
- A sample average converges at the rate $N^{-1/2}$ in the number of samples $N$. It is a check on the exact trace, never a substitute for it.
- The identity selects no new value. The production Markov parameter $q^{3}/(q^{2}+1)$ is fixed by the preceding remark.
