The representation comes for free from the axioms of a braided category, and the only question is whether it remembers the difference between a crossing and its inverse; that is decided by the square of the braiding on $\mathbf{V} \otimes \mathbf{V}$. Each $c_i$ is invertible because $c_{\mathbf{V},\mathbf{V}}$ is an isomorphism, so $\rho_n$ lands in automorphisms. Well-definedness of $\rho_n$ is the coherence theorem for braided
monoidal categories: the assignment $\sigma_i \mapsto c_i$ satisfies
the braid relations $\sigma_i \sigma_{i+1} \sigma_i =
\sigma_{i+1} \sigma_i \sigma_{i+1}$ by the hexagon axioms together with naturality of $c$ (the Yang–Baxter equation),
and $\sigma_i \sigma_j = \sigma_j \sigma_i$ for $|i - j| \geq 2$ by
the interchange law.

Non-factorisation through $S_n$: $S_n$ is $B_n$ modulo the relations $\sigma_i^{\,2} = e$, so $\rho_n$ factors through $S_n$ exactly when every $c_i^{\,2}$ is the identity. Suppose some $c_i^{\,2}$ is the identity of $\mathbf{V}^{\otimes n}$. It is $c_{\mathbf{V},\mathbf{V}}^{\,2}$ on the factors $i$ and $i+1$, tensored with the identity of $\mathbf{V}$ on both sides, so the point is that these outer factors can be cancelled.

Tensoring with $\mathbf{V}$ is faithful. The coevaluation $\emptystrand \to \mathbf{V} \otimes \mathbf{V}^*$ is not zero, because by the zig-zag identity it and the evaluation compose to the identity of $\mathbf{V} \neq 0$. The unit $\emptystrand$ is simple, so the coevaluation is a monomorphism, and it splits because the category is semisimple: there is a map $\mathbf{V} \otimes \mathbf{V}^* \to \emptystrand$ whose composite with the coevaluation is the identity of $\emptystrand$. A morphism $f$ is therefore recovered from $\mathrm{id}_{\mathbf{V}} \otimes f$: tensor with $\mathbf{V}^*$, then close the loop formed by $\mathbf{V}$ and $\mathbf{V}^*$ with these two maps. The braiding exchanges the two sides, so the same holds for $f \otimes \mathrm{id}_{\mathbf{V}}$.

Cancelling the outer factors one at a time gives $c_{\mathbf{V},\mathbf{V}}^{\,2} = \mathrm{id}_{\mathbf{V} \otimes \mathbf{V}}$, contradicting the hypothesis. Such $\mathbf{V}$ exist: [the generating object $\mathbf{V}_1$ is one](#prop:observable-mtc-modular).  Conversely, if
$c_{\mathbf{V},\mathbf{V}}^{\,2} = \mathrm{id}$, the operators $c_i$ satisfy the
braid relations and $c_i^{\,2} = \mathrm{id}$, which are the Coxeter relations
of $S_n$, so $\rho_n$ factors through $S_n$. This direction needs no hypothesis on $\mathbf{V}$.

**Corollary.**  The tensor powers $\mathbf{V}^{\otimes n}$ carry
*fractional statistics*: particle exchange acts by a $B_n$-representation
that distinguishes the braid $\sigma_i$ from its inverse
$\sigma_i^{-1}$, in contrast with the symmetric-group action seen by
$q = 1$ observables ([the $\mathrm{U}(1)$ phase-tube remark](#meqou-standard-model:rem:u1-phase-tube)). $\square$

**What the argument uses.** The category enters only through its braiding and through the splitting of the unit from $\mathbf{V} \otimes \mathbf{V}^*$. So in any braided monoidal category, and for any object $\mathbf{V}$ such that $\emptystrand$ is a retract of $\mathbf{V} \otimes \mathbf{W}$ for some $\mathbf{W}$, the representation $\rho_n$ with $n \geq 2$ factors through $S_n$ if and only if $c_{\mathbf{V},\mathbf{V}}^{\,2} = \mathrm{id}$.
