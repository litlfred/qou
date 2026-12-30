The idea is that raising the body-order cutoff from $M$ to $M'$ never removes a term from the sum. It only appends the terms $n = M+1, \dots, M'$, and the hypotheses make each appended term non-negative. Monotonicity is therefore the statement that a sum over a larger index set of non-negative numbers is at least as large. Strictness comes from appending a single term that is positive. Nothing here depends on the size of the periods $a_D^{(n)}$ or of the weights $w_n$, only on their signs. This is why the conjectural inputs (the magnitude of the Seiberg–Witten period, the non-abelian-Stokes identity, the residue weight) enter only as the sign hypotheses.

**Step 1: each term is non-negative.** For every $n$, the term $t_n := \mathfrak{m}_e\, a_D^{(n)}\, w_n$ is a product of three non-negative reals, so $t_n \ge 0$, because the non-negative reals are closed under multiplication.

**Step 2: monotonicity.** Write $B(M) = \sum_{n \in I_M} t_n$ with index set $I_M = \{2, 3, \dots, M\}$. This set is empty when $M < 2$, and then $B(M) = 0$. If $M \le M'$, then $I_M \subseteq I_{M'}$, since both sets start at $2$ and the second stops later. Splitting the larger sum over the disjoint union $I_{M'} = I_M \sqcup (I_{M'} \setminus I_M)$ gives
$$
B(M') = B(M) + \sum_{n \in I_{M'} \setminus I_M} t_n \;\ge\; B(M),
$$
because the remainder is a sum of terms that are non-negative by Step 1. This is the standard fact that, for non-negative summands, a finite sum grows with its index set.

**Step 3: strict increase.** Suppose $M + 1 \ge 2$, so that the index $M+1$ really does lie in $I_{M+1}$. Then $I_{M+1} = I_M \sqcup \{M+1\}$: peeling off the top index of the interval gives
$$
B(M+1) = B(M) + t_{M+1}.
$$
If $t_{M+1} = \mathfrak{m}_e\, a_D^{(M+1)}\, w_{M+1} > 0$, then $B(M+1) > B(M)$. The condition $M + 1 \ge 2$ is needed. For $M = 0$ the interval $I_1$ is empty, so $B(1) = B(0) = 0$ whatever the value of $t_1$.

**What this shows and what it does not.** Steps 2 and 3 together say that $M \mapsto B(M)$ is a non-decreasing step function of the body-order cutoff $M$, which rises at every body order whose contribution is positive. If infinitely many contributions $t_n$ are at least some fixed $c > 0$, then $B(M) \to \infty$ as $M \to \infty$. The cutoff $M$ is not the nucleon number, so nothing here says how the binding grows with the number of nucleons; extensivity in that sense is not shown. How fast $B$ grows in $M$ is governed by the growth of $a_D^{(n)}$ and $w_n$, which the proposition takes as inputs and does not derive. ∎
