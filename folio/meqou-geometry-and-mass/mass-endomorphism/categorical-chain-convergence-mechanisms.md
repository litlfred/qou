**Inter-knot locality: the Markov trace factorises over split pairs.**

Let $K_1 \sqcup K_2$ be a split pair, presented by braid words $\alpha$ and $\beta$ on disjoint blocks of strands separated by an unused generator. The split form of the [recursive reducer](#prop:markov-trace-recursive-reducer) gives the factorisation of the trace of $\alpha \otimes \beta$:

$$
  \mathrm{tr}_M(K_1 \sqcup K_2) \;=\; \mathrm{tr}_M(K_1) \cdot \mathrm{tr}_M(K_2) \quad (\text{split pair}).
$$

So $\log \lvert \mathrm{tr}_M \rvert$ is additive over split pairs wherever the two traces are non-zero, and a quantity built as a product of per-knot trace factors acquires cross terms only from pairs that are not split. Linking number zero is not enough: the Whitehead link has $\mathrm{lk} = 0$ and is not split, and its trace does not factorise.

**What this does not give.** It gives no statement about truncating a brane-tower product at finite depth. Such a statement needs a bound on the remainder of a depth-$N$ truncation, and no truncated object, no exact value and no remainder bound is defined in this paper. The ceiling $\hbar_q^{2(N+1)}/(1 - \hbar_q^{2})$, with $\hbar_q = (q-1)/q$, shrinks by the factor $\hbar_q^{2} \approx 9.8 \times 10^{-3}$ per step at $q_0$ ([values](#tbl:categorical-chain-convergence-mechanisms-table-data)), but it bounds no defined quantity, so locality over split pairs does not by itself make any infinite product finite.
