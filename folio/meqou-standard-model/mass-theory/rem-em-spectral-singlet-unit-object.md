> *General Volume 1 foundation:* The general categorical trace identity $\mathrm{tr}_q(e_-) = 1$ identifying the exclusion-channel singlet idempotent with the monoidal unit is stated in Volume 1 ([exclusion singlet unit trace](#meqou-geometry-and-mass:rem:two-strand-singlet-unit-trace)).

In [two-strand spectral completeness](#thm:em-spectral-completeness) the summand
$V_-$, the image of $e_-$, has endomorphism ring $R$. It is a copy of the unit object,
$V_- \cong \emptystrand$, and so $\mathrm{tr}_q(e_-) = 1$, once the self-duality pairing of
$A$ is the volume pairing of axiom W2 of the
[quantum observable universe](#meqou-foundations:def:quantum-observable-universe). The reason is that the
singlet idempotent is then the cup–cap divided by the loop.

Write $P = \mathrm{coev}_A \circ \mathrm{ev}_A \in E$ for the cup–cap, and $\lambda_+$,
$\lambda_-$ for the symmetric and antisymmetric eigenvalues of $c_{A,A}$ in item 3, so that
$(\lambda_+ - \lambda_-)\, e_- = \lambda_+\,\mathrm{id} - c_{A,A}$. One loop closes in
$P^2$, so $P^2 = [2]_q P$, and the categorical trace gives $\mathrm{tr}_q(P) =
\mathrm{ev}_A \circ \mathrm{coev}_A = [2]_q$. Axiom W2 says that the braiding acts on the
antisymmetric quotient $\Lambda^2 V \cong \emptystrand$ by the antisymmetric eigenvalue; with
$\mathrm{ev}_A$ that quotient map, the cap and the cup lie in the antisymmetric channel,
$c_{A,A} P = P\, c_{A,A} = \lambda_- P$. Then
$(\lambda_+ - \lambda_-)\, e_- P = (\lambda_+ - \lambda_-) P$, so $e_- P = P = P e_-$: the
cup–cap sits in the corner $e_- E e_-$. That corner is $R\, e_-$ (item 2 of the theorem), so
$P = \rho\, e_-$ for some $\rho \in R$, and $P^2 = [2]_q P$ forces $\rho^2 = [2]_q \rho$. As
$P \neq 0$, $\rho = [2]_q$:
$$
  e_- \;=\; \frac{\mathrm{coev}_A \circ \mathrm{ev}_A}{[2]_q} .
$$
So $V_-$ is the image of $\mathrm{coev}_A \colon \emptystrand \to A \otimes A$, a copy of
$\emptystrand$, and $\mathrm{tr}_q(e_-) = [2]_q / [2]_q = 1$. By item 4,
$\mathrm{tr}_q(e_+) = [3]_q$, $w_+ = [3]_q/[2]_q^{\,2}$ and $w_- = 1/[2]_q^{\,2}$. The channel
of the cup is the one input that decides this: a cup in the symmetric channel,
$c_{A,A} P = \lambda_+ P$, would give $e_- P = 0$ and $V_+ \cong \emptystrand$ instead, and it is
axiom W2 that names the volume quotient antisymmetric.

The integer-power Iwahori–Hecke relation $\sigma^2 = (q - q^{-1})\sigma + 1$ has
eigenvalues $q$ and $-q^{-1}$ and the same idempotents built from them. It comes from
the square-root relation of the theorem by the substitution $q^{1/2} \mapsto q$, not
by a rescaling of $c_{A,A}$: a rescaling keeps the ratio of the two eigenvalues,
which is $-q$ for the square-root relation and $-q^{2}$ for the integer-power one.

The squared weights $(\dim_q V_\pm)^2 / [2]_q$ do not sum to $1$: with the values
above their sum is $([3]_q^{\,2} + 1)/[2]_q$, which is $5$ at $q = 1$.
