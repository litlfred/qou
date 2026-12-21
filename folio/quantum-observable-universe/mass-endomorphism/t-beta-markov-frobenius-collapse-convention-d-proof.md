Everything reduces to one block at a time, because the trace is the weighted sum $\sum_\lambda y_\lambda\, \mathrm{tr}\,\rho_\lambda$ over the seminormal representations.

**The anti-involution.** The defining relations of $H_n(q)$ read the same backwards: the quadratic relation involves one generator, the braid relation is a palindrome, and far commutation is symmetric. So $\sigma_i \mapsto \sigma_i$ extends to an algebra map into the opposite algebra, which is $\dagger$.

**Each block is self-adjoint for a positive diagonal form.** Young's seminormal matrices are not symmetric: on a pair of tableaux exchanged by $s_k$, the two off-diagonal entries are $1$ and $1 + a(d)a(-d)$, with $a$ the seminormal parameter and $d$ the axial distance. Weight each standard tableau $T$ by a product $D_T$ over pairs of its entries, taking the factor $1 + a(d)a(-d)$ when the content difference $d$ of the pair is at most $-2$ and $1$ otherwise. Applying $s_k$ permutes the pairs and reverses only the pair $(k, k+1)$, which is exactly the asymmetry of the two off-diagonal entries; hence $D\,\rho_\lambda(\sigma_k) = \rho_\lambda(\sigma_k)^{\mathsf T} D$. Since $\dagger$ reverses products and transposition reverses products, the same identity $D\,\rho_\lambda(X^\dagger) = \rho_\lambda(X)^{\mathsf T} D$ holds for every $X$.

**The weights are positive.** For $d \le -2$ put $x = q^{-d}$, so $x \ge q^2 > q$ and $x^{-1} < q^{-1}$. The two poles of $a(d)$ and $a(-d)$ are $1 - x^2$ and $1 - x^{-2}$, whose product is $-(x - x^{-1})^2$, so
$$
(x - x^{-1})^2 \bigl(1 + a(d)a(-d)\bigr) \;=\; (x - x^{-1})^2 - (q - q^{-1})^2 \;>\; 0,
$$
because $x - x^{-1} > q - q^{-1} > 0$. Hence every factor of $D_T$ is positive, and $D_T > 0$. Nothing here divides by anything but $q$ and the poles $1 - q^m$, so this and the intertwining above hold over any ordered commutative ring in which those are units; the field enters only through the trace $\mathrm{tr}_M$ itself.

**(I) and (P).** Taking the diagonal of $D\,\rho(X^\dagger) = \rho(X)^{\mathsf T} D$ and cancelling $D_T > 0$ gives $\rho(X^\dagger)_{TT} = \rho(X)_{TT}$, so $\mathrm{tr}\,\rho_\lambda(X^\dagger) = \mathrm{tr}\,\rho_\lambda(X)$ and (I) follows block by block. For (P), the entrywise identity turns each term of the trace of a product into a weighted square,
$$
\mathrm{tr}\bigl(\rho_\lambda(Y)\rho_\lambda(Y^\dagger)\bigr) \;=\; \sum_{T, T'} \rho_\lambda(Y)_{T T'}^{\,2}\; \frac{D_T}{D_{T'}} \;\ge\; 0,
$$
and the Ocneanu weights at this $z$ are positive on shapes with at most two rows and zero on the others (the cell factor vanishes at the cell $(2,0)$ of content $-2$, as in [the Markov-trace proposition](#prop:categorical-mass-markov)), so the weighted sum is non-negative.

**The null cone.** A sum of non-negative terms vanishes only when each term does. If $\mathrm{tr}_M(YY^\dagger) = 0$, then for each two-row shape the weight is positive, so the block trace above is zero, so every weighted square $\rho_\lambda(Y)_{TT'}^2 D_T/D_{T'}$ is zero, and $\rho_\lambda(Y) = 0$. Conversely, if $\rho_\lambda(Y) = 0$ on every two-row block, the two-row terms vanish and the three-row terms carry weight zero.

**The collapse.** With (I), (P) and $\mathrm{tr}_M(1) = 1$, completing the square gives $\mathrm{tr}_M\bigl((X - S)(X - S)^\dagger\bigr) = \mathrm{tr}_M(XX^\dagger) - S^2$ whenever $\mathrm{tr}_M(X) = S$, which is the argument of [the collapse](#prop:t-beta-markov-frobenius-collapse). The left side is non-negative, so $S^2 \le \mathrm{tr}_M(XX^\dagger)$, and it is zero exactly when $X - S\cdot 1$ is in the null cone, that is, acts by zero on every block of at most two rows.

In Lean (`BraidKnotOctonion/WtraceTwistedPositivity.lean`) the anti-involution is `Hecke.dag`. Over an ordered commutative ring, for `seminormalRepOf`: the intertwining is `diag_mul_repOf_dag`, the positivity of the weights `pairW_pos_of_isUnit` (from `offDiag_pos_of_isUnit`), and the block null cone `trace_repOf_mul_dag_eq_zero_iff`, with its weighted-sum form `weighted_trace_repOf_mul_dag_eq_zero_iff`. Over an ordered field, for `wtrace`: (I) and (P) are `wtrace_dag` and `wtrace_mul_dag_nonneg`, the null cone `wtrace_mul_dag_eq_zero_iff`, and the whole statement `t_beta_collapse_conventionD`.
