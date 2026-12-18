The representation comes for free from the axioms of a braided category, and the only question is whether it remembers the difference between a crossing and its inverse; that is decided by the square of the braiding on $\mathbf{V} \otimes \mathbf{V}$. Each $c_i$ is invertible because $c_{\mathbf{V},\mathbf{V}}$ is an isomorphism, so $\rho_n$ lands in automorphisms. Well-definedness of $\rho_n$ is the coherence theorem for braided
monoidal categories: the assignment $\sigma_i \mapsto c_i$ satisfies
the braid relations $\sigma_i \sigma_{i+1} \sigma_i =
\sigma_{i+1} \sigma_i \sigma_{i+1}$ by the hexagon axioms together with naturality of $c$ (the Yang–Baxter equation),
and $\sigma_i \sigma_j = \sigma_j \sigma_i$ for $|i - j| \geq 2$ by
the interchange law.

Non-factorisation through $S_n$: $S_n$ is $B_n$ modulo the relations $\sigma_i^{\,2} = e$, so $\rho_n$ factors through $S_n$ exactly when every $\rho_n(\sigma_i^{\,2})$ is the identity. The relation $\sigma_i^{\,2} = e$ would force
$\rho_n(\sigma_i^{\,2}) = c_{\mathbf{V}, \mathbf{V}}^{\,2}
= \mathrm{id}_{\mathbf{V} \otimes \mathbf{V}}$
on the $i$-th factor, contradicting the hypothesis
$c_{\mathbf{V},\mathbf{V}}^{\,2} \neq \mathrm{id}$.  Such $\mathbf{V}$ exist by the
non-symmetric braiding clause of
[the observable modular tensor category](#def:observable-mtc).  Conversely, if
$c_{\mathbf{V},\mathbf{V}}^{\,2} = \mathrm{id}$, the operators $c_i$ satisfy the
braid relations and $c_i^{\,2} = \mathrm{id}$, which are the Coxeter relations
of $S_n$, so $\rho_n$ factors through $S_n$.

**Corollary.**  The tensor powers $\mathbf{V}^{\otimes n}$ carry
*fractional statistics*: particle exchange acts by a $B_n$-representation
that distinguishes the braid $\sigma_i$ from its inverse
$\sigma_i^{-1}$, in contrast with the symmetric-group action seen by
$q = 1$ observables ([the $\mathrm{U}(1)$ phase-tube remark](#rem:u1-phase-tube)). $\square$

**The group-theoretic core.** If a quotient $\pi$ sends $\sigma$ to an involution and a representation $\rho$ sends $\sigma$ to the braiding $c_{\mathbf{V},\mathbf{V}}$ with $c_{\mathbf{V},\mathbf{V}}^{\,2} \neq \mathrm{id}$, then $\rho$ does not factor through $\pi$; this lemma holds for arbitrary groups. For $n = 2$, $\rho_2(\sigma_1)$ is the bare braiding and the lemma applies directly. For general $n$ it applies once $\rho_n(\sigma_i)^2 \neq 1$ is known for the identity-tensored braiding on the $i$-th pair of factors, and that tensor-power step rests on the argument on the $i$-th factor above.
