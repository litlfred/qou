Shifting $X$ by the scalar $S \cdot 1$ splits its norm into the norm of the shift plus $S^2$, and positivity of the form does the rest.

**Completing the square.**

Let $X \in H$ satisfy the constraint $\mathrm{tr}_M(X) = S$.  Write the
decomposition $X = (X - S \cdot 1) + S \cdot 1$ and expand the
Frobenius norm-squared:

$$
\| X \|^2_\tau = \mathrm{tr}_M(X X^\dagger)
              = \mathrm{tr}_M\big((X - S \cdot 1)(X - S \cdot 1)^\dagger\big)
                + S \, \mathrm{tr}_M(X + X^\dagger) - S^2 \, \mathrm{tr}_M(1).
$$

(The scalar $S \cdot 1$ is central and fixed by $\dagger$, so
$(X - S \cdot 1)(X - S \cdot 1)^\dagger = X X^\dagger - S(X + X^\dagger) + S^2 \cdot 1$.
By hypothesis (I), $\mathrm{tr}_M(X^\dagger) = \mathrm{tr}_M(X) = S$;
applying linearity term by term gives the identity above.)

Substituting the Markov normalisation $\mathrm{tr}_M(1) = 1$ and the
constraint $\mathrm{tr}_M(X) = S$:

$$
\| X \|^2_\tau = \| X - S \cdot 1 \|^2_\tau + 2 S^2 - S^2
             = \| X - S \cdot 1 \|^2_\tau + S^2.
$$

By hypothesis (P) the first term is nonnegative, so

$$
\| X \|^2_\tau \;\ge\; S^2,
$$

and equality holds exactly when $\| X - S \cdot 1 \|^2_\tau = 0$, that is, when $X - S \cdot 1$ lies in the null cone of the form. For $X = S \cdot 1$ that term is $\| 0 \|^2_\tau = 0$, so $\| S \cdot 1 \|^2_\tau = S^2$, and $\mathrm{tr}_M(S \cdot 1) = S\,\mathrm{tr}_M(1) = S$, so $S \cdot 1$ is feasible. Therefore $T_\beta = S \cdot 1$ is a minimum-norm feasible element, unique up to the null cone. Nothing in the argument uses that $\dagger$ is multiplicative or that $\mathrm{tr}_M$ is a trace: only linearity, $1^\dagger = 1$, the normalisation $\mathrm{tr}_M(1) = 1$, (I) and (P). $\quad\blacksquare$
