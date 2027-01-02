In the two-strand spectral decomposition of $E = \mathrm{End}(A \otimes A)$ into $e_+$ (symmetric channel) and $e_-$ (exclusion channel), the summand $V_-$, the image of $e_-$, has endomorphism ring $R$. It is a copy of the unit object, $V_- \cong \emptystrand$, and so $\mathrm{tr}_q(e_-) = 1$, once the self-duality pairing of $A$ is the volume pairing of axiom W2 of the [quantum observable universe](#meqou-foundations:def:quantum-observable-universe). The reason is that the neutral singlet idempotent is then the cup--cap divided by its loop value.

Write $P = \mathrm{coev}_A \circ \mathrm{ev}_A \in E$ for the cup--cap, and $\lambda_+$, $\lambda_-$ for the symmetric-channel and exclusion-channel eigenvalues of $c_{A,A}$, so that $(\lambda_+ - \lambda_-)\, e_- = \lambda_+\,\mathrm{id} - c_{A,A}$. Write $\delta = \mathrm{ev}_A \circ \mathrm{coev}_A$ for the loop value of this cup and cap; it is $[2]_q$ or $-[2]_q$ (see the end of this remark). One loop closes in $P^2$, so $P^2 = \delta P$, and $\mathrm{tr}_q(P) = \delta$ because the trace is cyclic. Axiom W2 says that the braiding acts on the exclusion quotient $\Lambda^2 V \cong \emptystrand$ by the exclusion eigenvalue; with $\mathrm{ev}_A$ that quotient map, the cap and the cup lie in the exclusion channel, $c_{A,A} P = P\, c_{A,A} = \lambda_- P$. Then $(\lambda_+ - \lambda_-)\, e_- P = (\lambda_+ - \lambda_-) P$, so $e_- P = P = P e_-$: the cup--cap sits in the corner $e_- E e_-$. That corner is $R\, e_-$, so $P = \rho\, e_-$ for some $\rho \in R$, and $P^2 = \delta P$ forces $\rho^2 = \delta \rho$. As $P \neq 0$, $\rho = \delta$:
$$
  e_- \;=\; \frac{\mathrm{coev}_A \circ \mathrm{ev}_A}{\delta} .
$$
So $V_-$ is the image of $\mathrm{coev}_A \colon \emptystrand \to A \otimes A$, a copy of $\emptystrand$, and $\mathrm{tr}_q(e_-) = \delta / \delta = 1$, giving $\mathrm{tr}_q(e_+) = [3]_q$, $w_+ = [3]_q/[2]_q^{\,2}$, and $w_- = 1/[2]_q^{\,2}$. The channel of the cup is the one input that decides this: a cup in the symmetric channel, $c_{A,A} P = \lambda_+ P$, would give $e_- P = 0$ and $V_+ \cong \emptystrand$ instead, and it is axiom W2 that names the volume quotient in the exclusion channel.

**Which multiples of the braiding occur.** [Two-strand spectral completeness](#meqou-standard-model:thm:em-spectral-completeness) assumes that $c = u\,c_{A,A}$ has the eigenvalues $q$ and $-q^{-1}$ for some unit $u$. If the cup and cap satisfy the snake identities and lie in the exclusion channel, then $u$ is nearly determined. Here we compute over the fraction field of $R$; the result $\delta = \pm[2]_q$ shows that $\delta$ is a unit of $R$. Write $c_{A,A} = a\,\mathrm{id} + b\,P$ with $a = u^{-1}q$, and let $P_1$, $P_2$ be the cup--cap on the first and on the last two of three strands, so that $P_1^2 = \delta P_1$ and $P_1 P_2 P_1 = P_1$. Naturality lets a strand slide past the cup, which reads
$$
  (a + bP_1)(a + bP_2)\,P_1 \;=\; P_2 P_1 .
$$
The left side is $(a^2 + ab\,\delta + b^2)\,P_1 + ab\,P_2P_1$, and $P_1$ and $P_2P_1$ are linearly independent: by the snake identities a relation $x P_1 + y P_2P_1 = 0$ gives $x P + y\,\mathrm{id} = 0$ in $E$, and $P = \delta e_-$ with $\delta \neq 0$. So $ab = 1$ and $\delta = -(a^2 + a^{-2})$. The eigenvalues of $c_{A,A}$ are then $a$ and $a + b\,\delta = -a^{-3}$, with ratio $-a^{4}$. This has to be $-q^2$, so $a^2 = \pm q$, that is $u^2 = \pm q$, with two cases:

- $u^2 = q$ and $\delta = -[2]_q$. This is the usual quantum $\mathrm{SL}(2)$. Its volume pairing is antisymmetric, and $\dim_q A = +[2]_q$ comes from the pivotal structure, not from this cup and cap.
- $u^2 = -q$ and $\delta = [2]_q$.

In particular the eigenvalues $s$ and $-s^{-1}$ with $s^2 = q$ do not belong to such a braiding unless $q = 1$: for $a = s$ the second eigenvalue is $-s^{-3}$.

The squared weights $(\dim_q V_\pm)^2 / [2]_q$ do not sum to $1$: with the values above their sum is $([3]_q^{\,2} + 1)/[2]_q$, which is $5$ at $q = 1$.
