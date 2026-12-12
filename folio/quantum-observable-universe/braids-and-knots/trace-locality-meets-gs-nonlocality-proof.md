**Markov locality.** The positive clause of the proposition is the
definition of the Markov trace. By
[Jones–Markov trace](#thm:jones-markov-trace), the unique
$R$-linear trace
$\mathrm{tr}_M \colon \bigcup_n H_n(R, q) \to R\otimes\mathbb{Q}$
satisfying normalisation $\mathrm{tr}_M(1) = 1$, the trace property
$\mathrm{tr}_M(ab) = \mathrm{tr}_M(ba)$, and the Markov property
$\mathrm{tr}_M(x \sigma_n) = z\, \mathrm{tr}_M(x)$
for all $x \in H_n(R, q)$, $n \geq 1$, $z = q^3/(q^2+1)$ (see
[Primitive Markov-trace axioms](#rem:markov-axioms-primitive));
the negative stabilisation
$\mathrm{tr}_M(x \sigma_n^{-1}) = z_{-}\, \mathrm{tr}_M(x)$,
$z_{-} = z - (q - q^{-1})$, follows from the Hecke quadratic
relation. Indeed $\sigma_n\bigl(\sigma_n - (q - q^{-1})\bigr) = 1$ by that relation,
so $\sigma_n^{-1} = \sigma_n - (q - q^{-1})$, and linearity gives
$\mathrm{tr}_M(x\sigma_n^{-1}) = \mathrm{tr}_M(x\sigma_n) - (q - q^{-1})\,\mathrm{tr}_M(x)
= \bigl(z - (q - q^{-1})\bigr)\mathrm{tr}_M(x)$.
The Markov property *is* the locality statement. $\square$
