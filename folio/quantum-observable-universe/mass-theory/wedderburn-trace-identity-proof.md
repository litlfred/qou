The identity is the normalisation $\mathrm{tr}_M(\mathbf{1}) = 1$ read block by block. Under the semisimplicity hypothesis $[k]_q \neq 0$ for $2 \le k \le n$, Wenzl's theorem \cite{wenzl1988} (Thm. 3.4) decomposes the Markov trace over the Wedderburn blocks as
$\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda(q)\, \chi^\lambda$,
where $\chi^\lambda$ is the irreducible character of the block indexed
by $\lambda$ and $y_\lambda(q)$ is its Markov weight. Evaluating at the
identity, where each character counts the dimension of its block, $\chi^\lambda(\mathbf{1}) = d_\lambda = f^\lambda$
(the ordinary block dimension, the number of standard Young tableaux of
shape $\lambda$), gives
$$
  \mathrm{tr}_M(\mathbf{1})
    = \sum_{\lambda \vdash n} y_\lambda(q)\, d_\lambda .
$$
The Markov trace is normalized so that $\mathrm{tr}_M(\mathbf{1}) = 1$
(the defining trace condition), whence
$\sum_{\lambda \vdash n} d_\lambda\, y_\lambda(q) = 1$.

The same identity can be seen from Wenzl's closed form for the weights, which is how it is checked in this paper. Wenzl computes $y_\lambda(q) = s_\lambda(q)/Z_n(q)$, where $s_\lambda$ is the principal specialisation of the Schur function at the level fixed by $z = q^3/(q^2+1)$ and $Z_n = \sum_{\mu \vdash n} d_\mu\, s_\mu$. Substituting this closed form, the left side becomes $\sum_\lambda d_\lambda s_\lambda / Z_n = Z_n / Z_n = 1$: the denominator of the closed form is by construction the $d$-weighted sum of its numerators, which is the block-by-block form of $\mathrm{tr}_M(\mathbf{1}) = 1$. This route rests on two inputs: Wenzl's identification of the Markov weights with the closed form, which is cited, and $Z_n(q) \neq 0$, the condition for the closed form to be defined.

The weights $y_\lambda$ are *not* the Plancherel weights
$d_\lambda / n!$ at $q = 1$. At $z = q^3/(q^2+1)$, setting $q = 1$ gives
$z = 1/2$; at $n = 2$ the conditions
$y_{(2)} + y_{(1,1)} = 1$ and $y_{(2)} - y_{(1,1)} = \mathrm{tr}_M(\sigma) = 1/2$
give $y_{(2)} = 3/4$, $y_{(1,1)} = 1/4$. The Plancherel weights belong to
the normalised regular trace of $\mathbb{C}[S_n]$, which is the Markov
trace at $z = 0$; for it the identity is the Wedderburn–Artin count
$\sum_\lambda d_\lambda^2 = n!$.
$\square$
