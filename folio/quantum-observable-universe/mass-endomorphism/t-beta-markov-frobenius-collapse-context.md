**Where the hypotheses come from**

Hypothesis (I) is the statement $\mathrm{tr}_M(T_w) = \mathrm{tr}_M(T_{w^{-1}})$ on the standard basis, and (P) is positivity of the star pairing. For $n = 3$ at the Markov parameter $z = q^3/(q^2+1)$ both are proved: on the normal-form basis the star fixes four basis elements and exchanges $L_+ \leftrightarrow L_-$, which have the same trace $z^2$, so (I) holds, and (P) together with its null cone, the line of the $q$-antisymmetriser, is [the star-positivity proposition](#prop:markov-gram-star-positive). For general $n$, both are proved over an ordered field for $q > 1$ (Lean `wtrace_dag` and `wtrace_mul_dag_nonneg`, `BraidKnotOctonion/WtraceTwistedPositivity.lean`), by a different route from the orthogonal form, which needs square roots: Young's seminormal form is self-adjoint for a positive diagonal form $D$, so $\mathrm{tr}\,\rho_\lambda(X^\dagger) = \mathrm{tr}\,\rho_\lambda(X)$ and $\mathrm{tr}\bigl(\rho_\lambda(Y)\rho_\lambda(Y^\dagger)\bigr) = \sum_{T,T'} \rho_\lambda(Y)_{TT'}^2\, D_T/D_{T'} \ge 0$, and every Markov weight $y_\lambda$ is non-negative. At $z = q^3/(q^2+1)$ the weights vanish exactly on the shapes with three or more rows, so the null cone is the sum of those Wedderburn blocks and the minimiser is $S \cdot 1$ up to that radical \cite{wenzl1988}. This null-cone identification is not yet formalised; bean qou-ifuw tracks it.

**Why the twist $Y^\dagger$ is needed**

The untwisted form $\mathrm{tr}_M(X \cdot Y)$ is not positive on $H_n$ for $n \ge 3$. In $H_3$ take $X = \sigma_1\sigma_2 - \sigma_2\sigma_1$, the difference $L_+ - L_-$ of the two length-two normal-form words. Then $\mathrm{tr}_M(X) = 0$ and, at $z = q^3/(q^2+1)$,
$$
\mathrm{tr}_M(X \cdot X) \;=\; -\,\frac{2\,(q^4 + q^2 + 1)}{(q^2+1)^2} \;<\; 0
\qquad (q > 0),
$$
so $\mathrm{tr}_M\bigl((S\cdot 1 + tX)^2\bigr) = S^2 + t^2\,\mathrm{tr}_M(X^2)$ is unbounded below in $t$ and has no minimum. The value is read off [the Gram matrix](#prop:frobenius-gram-matrix): $\mathrm{tr}_M(X^2) = 2(g_{15} - g_{34})$.

**Observable $c_k$ invariance**

The $\mathfrak{Q}_\beta$ production rule extracts the Taylor coefficients $c_k$ from $\mathrm{tr}_M(T_\beta)(q)$. The constraint $\mathrm{tr}_M(T_\beta) = S = \mathfrak{Q}_\beta / E_0$ is satisfied identically under both the Euclidean $L^2$ coordinate norm and the canonical Markov–Frobenius norm. Then $\mathrm{tr}_M(T_\beta)(q) \equiv S(q)$. The coefficients $c_k$ are invariant:
$$
c_k^{\,L^2} = c_k^{\,\mathrm{Markov}} = c_k\!\!\left(S(q)\right)
\quad\text{for all } k.
$$
The observables are extracted from the constraint, not from the operator expansion. The norms only differ in selecting the primal-feasible operator $T_\beta \in H_n(R, q)$.

**Categorical reading**

Under the Markov–Frobenius norm, $T_\beta = S \cdot 1_H$ is a scalar multiple of the identity. The $q$-dependence flows entirely through $S(q)$. There is no multi-channel SHAPE distributed across the normal-form basis. The Euclidean norm's six-channel spread is an artifact of the coordinate basis. The Markov–Frobenius minimum-norm solution is the canonical choice.
