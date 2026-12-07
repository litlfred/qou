**Scope.** This proof establishes the displayed identity $\mathrm{tr}_M(T_w) = \sum_{\lambda \vdash n} y_\lambda(q)\,\chi_\lambda(T_w; q)$ for every $w \in S_n$, with $y_\lambda$ given by the Wenzl-bridge closed form. It does not prove the running-time bound $O\bigl(p(n)(\max\text{hooks} + n^2)\bigr)$. That bound would need the cost of computing each $\chi_\lambda(T_w; q)$, and the $q$-Murnaghan–Nakayama rule \cite{ram1991} evaluates $\chi_\lambda$ on particular representatives of each conjugacy class, not on an arbitrary $T_w$. The two can differ: in $H_3$, $w = s_1$ and $w = s_1 s_2 s_1$ are both transpositions, yet the sign character takes the values $-q^{-1}$ and $-q^{-3}$ on $T_{s_1}$ and $T_{s_1 s_2 s_1}$. The reduction from an arbitrary $w$ to a class representative, and its cost, are not treated here.

**Idea.** The Markov trace is a trace: it vanishes on commutators. On a split semisimple algebra the traces form a vector space whose basis is the irreducible characters, one per Wedderburn block. So $\mathrm{tr}_M$ is a unique linear combination of the $\chi_\lambda$, and the coefficients are by definition the Markov weights $y_\lambda$. The Wenzl bridge then supplies those coefficients in closed form. The identity is the meeting point of two independent formulas, one for the weights and one for the characters.

**Step 1: the Hecke algebra is a product of matrix algebras.** Over the field $K = \mathbb{Q}(q)$ the Hecke algebra $H_n(K, q)$, with generators satisfying $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$, is split semisimple with blocks labelled by the partitions $\lambda \vdash n$:

$$
H_n(K, q) \;\cong\; \bigoplus_{\lambda \vdash n} M_{f^\lambda}(K),
$$

where $f^\lambda$ is the number of standard Young tableaux of shape $\lambda$. The seminormal form gives the isomorphism explicitly, with matrix entries rational functions of $q$. Write $\chi_\lambda$ for the trace of the $\lambda$ block, i.e. the irreducible character.

**Step 2: every trace is a combination of the $\chi_\lambda$.** Let $\tau$ be a linear functional with $\tau(ab) = \tau(ba)$. Restricted to one block $M_d(K)$, $\tau$ vanishes on every commutator $E_{ij}E_{jk} - E_{jk}E_{ij}$. For $i \ne k$ this commutator is $E_{ik}$, and for $i = k$ it is $E_{ii} - E_{jj}$. So $\tau$ kills the off-diagonal matrix units and takes the same value on all diagonal ones. Hence $\tau$ is a scalar multiple of the matrix trace on that block. Summing over blocks, $\tau = \sum_\lambda \tau_\lambda \chi_\lambda$ for unique scalars $\tau_\lambda \in K$.

**Step 3: apply this to the Markov trace.** The Markov trace $\mathrm{tr}_M$ on $H_n$ at $z = q^3/(q^2+1)$ satisfies $\mathrm{tr}_M(ab) = \mathrm{tr}_M(ba)$, so Step 2 applies to it. Its coefficients are the Markov weights $y_\lambda(q)$, which gives

$$
\mathrm{tr}_M(a) = \sum_{\lambda \vdash n} y_\lambda(q)\,\chi_\lambda(a) \qquad (a \in H_n).
$$

Taking $a = T_w$, the element of the reduced word of $w$, gives the displayed identity. Taking $a = 1$ recovers $\sum_\lambda f^\lambda y_\lambda = 1$, because $\mathrm{tr}_M(1) = 1$ and $\chi_\lambda(1) = f^\lambda$.

**Step 4: the weights in closed form.** By the [Wenzl-bridge closed form](#prop:y-lambda-closed-form-wenzl-bridge) \cite{wenzl1988}, each $y_\lambda$ is a principal specialisation of a Schur function divided by a normaliser. At $z = q^3/(q^2+1)$ the [partition recipe](#prop:y-lambda-recipe-from-partition) fixes the level $r = 2$, so that

$$
y_\lambda(q) = \frac{Q^{n(\lambda)}}{(1 + q^2)^n}\prod_{x \in \lambda}\frac{1 - q^4 Q^{c(x)}}{1 - Q^{h(x)}}, \qquad Q = q^2 .
$$

This is one product over the cells of $\lambda$, and it vanishes when $\lambda$ has more than two rows. Substituting it into Step 3 expresses $\mathrm{tr}_M(T_w)$ through the characters alone, which is the formula the proposition evaluates. ∎
