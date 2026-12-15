**Proof sketch.** The argument is conditional on [graded Markov trace existence](#prop:gs-graded-markov-trace-existence), which is a conjecture, and it asserts without proof that each grade $d$ of $P_K(q)$ corresponds to a single filtration level through crystal-operator depth and that the filtration terminates at $J^{\ell(K,q_0)+1}(q) = 0$.

By [graded Markov trace existence](#prop:gs-graded-markov-trace-existence),
the trace $\mathrm{tr}_M$ descends to a functional
$\mathrm{tr}_{M, \ell} \colon J^\ell(q) / J^{\ell+1}(q) \to \mathbb{R}$
at each level $\ell$ of the GS :refterm[confinement filtration]{#confinement-level} $J^\bullet(q)$
at which $\mathrm{tr}_M$ vanishes on $J^{\ell+1}(q)$. By the
homological boundedness of $\mathfrak{M}_K$ under the jet/filtration
order — the defining content of the :refterm[confinement level]{#confinement-level} $\ell(K, q_0)$
— the filtration terminates at $J^{\ell(K, q_0) + 1}(q) = 0$.

Each grade $d \in \mathbb{Z}$ in $P_K(q)$ corresponds to one
filtration level $\ell \in \{0, 1, \ldots, \ell(K, q_0)\}$ via the
crystal-operator depth: the coefficient $c_d$ counts orthogonal
Hom-channels in the grade-$d$ slice of $\mathfrak{M}_K$, and the
slice is empty whenever $d > \ell(K, q_0)$. Hence at most
$\ell(K, q_0) + 1$ grades carry nonzero coefficients.
$\square$
