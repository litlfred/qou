The level is a maximum over a finite set of indices, so it exists, and every index is at most $m$, so it is at most $m$. The rest says that the maximum of the indices of the nonzero terms is the first index above which all terms vanish.

*The least index with nothing above it.* If $\ell \ge \ell(K, q)$ and $\mathrm{lev}(\lambda) > \ell$, then $\lambda$ cannot carry a nonzero term, since its index would then be at most the maximum $\ell(K, q)$. Conversely, if every term above $\ell$ vanishes, then every block with a nonzero term has index at most $\ell$, so their maximum is at most $\ell$. So $\ell(K, q) \le \ell$ exactly when no nonzero term lies above $\ell$.

*The trace.* Split $\mathrm{tr}_M(T_w) = \sum_\lambda y_\lambda \chi^\lambda(T_w)$ into the blocks with $\mathrm{lev}(\lambda) \le \ell(K, q)$ and the rest. The terms of the rest are $0$ by the previous step, which leaves the stated sum. $\square$
