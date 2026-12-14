The knot factor pairs the character of $\beta_\mathcal{K}$ with that of its
mirror, block by block. Characters cannot tell conjugate elements apart,
so for a Markov-amphicheiral knot the mirror contributes the same number
as $\beta_\mathcal{K}$ in every block, and each term of the pairing
becomes a square.

Since $\beta_\mathcal{K}^* = w\,\beta_\mathcal{K}\,w^{-1}$ with $w$
invertible, cyclicity of each character gives
$$
\chi_\lambda(\beta_\mathcal{K}^*)
= \chi_\lambda\bigl(w\,(\beta_\mathcal{K} w^{-1})\bigr)
= \chi_\lambda\bigl((\beta_\mathcal{K} w^{-1})\,w\bigr)
= \chi_\lambda(\beta_\mathcal{K})
\qquad \text{for every } \lambda \vdash n .
$$
The [spectral form of the knot factor](#prop:knot-factor-spectral-form)
writes
$a_\mathcal{K} = \sum_\lambda w_\lambda\,
\chi_\lambda(\beta_\mathcal{K})\,\chi_\lambda(\beta_\mathcal{K}^*)/\chi_\lambda(\mathbf{1})^2$;
substituting the equality above turns the $\lambda$-th summand into
$w_\lambda\,\chi_\lambda(\beta_\mathcal{K})^2/\chi_\lambda(\mathbf{1})^2$,
which is the displayed formula.

For the sign, use the further hypotheses of the corollary: $R = \mathbb{R}$,
$q > 0$ and $w_\lambda \ge 0$. Over $\mathbb{R}$ the character values are
real, so $\chi_\lambda(\beta_\mathcal{K})^2 \ge 0$, and the denominator
$\chi_\lambda(\mathbf{1})^2$ is the square of a non-zero real number.
Each summand is therefore the non-negative weight $w_\lambda$ times a
non-negative quotient, hence non-negative. $\square$
