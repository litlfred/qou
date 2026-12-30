**(i)** Direct computation from $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$.
Since $\sigma_i$ satisfies a quadratic with distinct roots $q$ and
$-q^{-1}$, the spectral projectors are
$e_\pm = (\sigma_i - \lambda_\mp)/(\lambda_\pm - \lambda_\mp)$.
Substituting $\lambda_+ = q$, $\lambda_- = -q^{-1}$ gives the
stated formulas.

**(ii)** Over an ordered ring the numbers $p_+ = q^2/(q^2+1)$ and
$p_- = 1/(q^2+1)$ are non-negative with $p_+ + p_- = 1$, and they are
the weights $q/(q+q^{-1})$ and $q^{-1}/(q+q^{-1})$ of the eigenvalues
$q$ and $q^{-1}$ (in absolute value) of $\sigma_i$ normalised by
$q + q^{-1}$.  Since $s_i$ acts by a permutation matrix, the convex
combination $K_i = p_+ \cdot \mathrm{id} + p_- \cdot s_i$ has
non-negative entries and rows summing to $1$, so it is row-stochastic.

Since $s_i$ acts by a permutation matrix, $K_i$ is symmetric, so its
columns also sum to $1$: $K_i$ is doubly stochastic. A measure is
stationary for $K_i$ exactly when it is invariant under $s_i$, because
$p_- \neq 0$. So the uniform measure on $S_n$ is stationary for every
$K_i$, and a Mallows measure
$\pi(\sigma) \propto Q^{\mathrm{inv}(\sigma)}$ with $Q \neq 1$ is
stationary for none, since $s_i$ changes the number of inversions by one. (In the
normalisation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ used here, the
Hecke parameter of $(T - Q)(T + 1) = 0$ is $Q = q^2$, with $T = q\,\sigma_i$.) The Diaconis--Ram
systematic-scan Metropolis chain \cite{diaconis-ram2000}, which does
target the Mallows measure, accepts the transposition with a
probability that depends on whether it creates an inversion; it is a
different operator from $K_i$.

The braid relation fails for $K_i$. Write $a = p_+$, $b = p_-$ and use
$s_i^2 = 1$. Expanding,
$K_1K_2K_1 = a^3 + a^2b\,(2s_1 + s_2) + ab^2\,(s_1s_2 + s_2s_1 + 1) + b^3\,s_1s_2s_1$,
and $K_2K_1K_2$ is the same with $s_1 \leftrightarrow s_2$. Since
$s_1s_2s_1 = s_2s_1s_2$, the difference is $a^2b\,(s_1 - s_2)$, which is
non-zero because $a^2 b = q^4/(q^2+1)^3$ is a unit and $s_1 \neq s_2$.

**(iii)** This is the defining Markov property of the Jones--Markov
trace with parameter $z$: $\mathrm{tr}_M(x \sigma_n) = z \cdot
\mathrm{tr}_M(x)$ for $x \in H_{n-1}(R, q)$. Read probabilistically, the
contribution of the rightmost generator separates as a scalar
independent of the preceding element, which is the memorylessness of a
Markov chain.

**(iv)** Induction on $\ell$ when each generator occurs at most once.
Let $\sigma_m$ be the letter of highest index, so the word is
$u\,\sigma_m\,v$ with $u, v$ words in $\sigma_1, \ldots, \sigma_{m-1}$.
By cyclicity of the trace, $\mathrm{tr}_M(u\,\sigma_m\,v) =
\mathrm{tr}_M(v u\,\sigma_m)$, and $vu \in H_{m}(q)$ does not involve
$\sigma_m$, so the Markov property gives
$\mathrm{tr}_M(vu\,\sigma_m) = z\,\mathrm{tr}_M(vu)$. The word $vu$ has
$\ell - 1$ letters, each generator still at most once, so by induction
$\mathrm{tr}_M(\sigma_{i_1}\cdots\sigma_{i_\ell}) = z^{\ell}$, the base
case being $\mathrm{tr}_M(1) = 1$.
If a generator repeats, the remaining word is no longer in
$H_{m-1}(q)$ and the Markov property does not apply; the step fails
(for $\sigma_1\sigma_2\sigma_1$ one gets $h z^2 + z \neq z^3$).

**Limiting behaviour**

At $q = 1$ (classical limit), $p_+ = p_- = 1/2$ and the chain is
a fair random walk on $S_n$.  As $q \to \infty$ (deep-quantum
limit), $p_+ \to 1$ and $K_i \to \mathrm{id}$: the chain becomes
constant, with no transpositions.  The per-step Shannon entropy
$H = -p_+\ln p_+ - p_-\ln p_-$ tends to $\ln 2$ as $q \to 1$. $\square$
