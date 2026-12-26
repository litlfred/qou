The idea is that raising the body-order cutoff from $A$ to $A'$ never removes a term from the sum. It only appends the terms $n = A+1, \dots, A'$, and the hypotheses make each appended term non-negative. Monotonicity is therefore the statement that a sum over a larger index set of non-negative numbers is at least as large. Strictness comes from appending a single term that is positive. Nothing here depends on the size of the periods $a_D^{(n)}$ or of the weights $w_n$, only on their signs. This is why the conjectural inputs (the magnitude of the Seiberg–Witten period, the non-abelian-Stokes identity, the residue weight) enter only as the sign hypotheses.

**Step 1: each term is non-negative.** For every $n$, the term $t_n := \mathfrak{m}_e\, a_D^{(n)}\, w_n$ is a product of three non-negative reals, so $t_n \ge 0$, because the non-negative reals are closed under multiplication.

**Step 2: monotonicity.** Write $B(A) = \sum_{n \in I_A} t_n$ with index set $I_A = \{2, 3, \dots, A\}$. This set is empty when $A < 2$, and then $B(A) = 0$. If $A \le A'$, then $I_A \subseteq I_{A'}$, since both sets start at $2$ and the second stops later. Splitting the larger sum over the disjoint union $I_{A'} = I_A \sqcup (I_{A'} \setminus I_A)$ gives
$$
B(A') = B(A) + \sum_{n \in I_{A'} \setminus I_A} t_n \;\ge\; B(A),
$$
because the remainder is a sum of terms that are non-negative by Step 1. This is the standard fact that, for non-negative summands, a finite sum grows with its index set.

**Step 3: strict increase.** Suppose $A + 1 \ge 2$, so that the index $A+1$ really does lie in $I_{A+1}$. Then $I_{A+1} = I_A \sqcup \{A+1\}$: peeling off the top index of the interval gives
$$
B(A+1) = B(A) + t_{A+1}.
$$
If $t_{A+1} = \mathfrak{m}_e\, a_D^{(A+1)}\, w_{A+1} > 0$, then $B(A+1) > B(A)$. The condition $A + 1 \ge 2$ is needed. For $A = 0$ the interval $I_1$ is empty, so $B(1) = B(0) = 0$ whatever the value of $t_1$.

**What this shows and what it does not.** Steps 2 and 3 together say that $A \mapsto B(A)$ is a non-decreasing step function of the nucleon body-order cutoff, which rises at every body order whose contribution is positive. This is the qualitative sense in which the binding is extensive. If infinitely many contributions $t_n$ are at least some fixed $c > 0$, then $B(A) \to \infty$. A bounded intensive quantity, such as a per-block rotation phase, cannot do that. How fast $B$ grows is a separate matter. It is governed by the growth of $a_D^{(n)}$ and $w_n$, which the proposition takes as inputs and does not derive. ∎
