**Markov locality.** The positive identity is the Markov property of the trace itself, and its existence is cited: Ocneanu's theorem \cite{jones1987} gives the unique $R$-linear trace
$\mathrm{tr}_M \colon \bigcup_n H_n(R, q) \to R\otimes\mathbb{Q}$ ([Jones–Markov trace](#thm:jones-markov-trace))
satisfying normalisation $\mathrm{tr}_M(1) = 1$, the trace property
$\mathrm{tr}_M(ab) = \mathrm{tr}_M(ba)$, compatibility with the inclusions $H_n(R, q) \subset H_{n+1}(R, q)$, and the Markov property
$\mathrm{tr}_M(x \sigma_n) = z\, \mathrm{tr}_M(x)$
for all $x \in H_n(R, q)$, $n \geq 1$, $z = q^3/(q^2+1)$ (see
[Primitive Markov-trace axioms](#rem:markov-axioms-primitive)).

The negative identity follows from the quadratic relation. Since $\sigma_n^2 = (q - q^{-1})\sigma_n + 1$, the inverse is $\sigma_n^{-1} = \sigma_n - (q - q^{-1})$. For $x \in H_n(R, q)$, linearity, the Markov property and compatibility with the inclusion give
$$
  \mathrm{tr}_M(x \sigma_n^{-1}) = \mathrm{tr}_M(x \sigma_n) - (q - q^{-1})\,\mathrm{tr}_M(x) = \bigl(z - (q - q^{-1})\bigr)\,\mathrm{tr}_M(x) = z_{-}\,\mathrm{tr}_M(x).
$$
In both identities the new crossing enters only through a scalar fixed by its sign, whatever $x$ is; that is the locality statement. $\square$
