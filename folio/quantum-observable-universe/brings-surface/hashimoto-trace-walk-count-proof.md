The operator $B$ takes one step along the graph, and taking its $n$-th power takes $n$ steps; the diagonal entries of $B^n$ then count the walks that come back to where they started.

*One step.* By definition, $(Bx)(e) = \sum_{f} [f \text{ may follow } e]\, x(f)$, where $[P]$ is $1$ if $P$ holds and $0$ otherwise. So $B$ moves the value of $x$ from each edge $f$ back to every edge $e$ that $f$ may follow.

*$n$ steps.* The claim is that for every $x \in R^E$ and every edge $e$,
$$(B^n x)(e) = \sum_{(e_1, \dots, e_n)} [(e, e_1, \dots, e_n) \text{ is non-backtracking}]\; x(e_n),$$
the sum running over all $n$-tuples of edges. For $n = 0$ both sides are $x(e)$. For the step from $n$ to $n + 1$, write $B^{n+1} x = B(B^n x)$. By the one-step formula and the claim for $n$, $(B^{n+1}x)(e)$ is the sum over $f$ and over $(e_1, \dots, e_n)$ of $[f \text{ may follow } e]\,[(f, e_1, \dots, e_n) \text{ is non-backtracking}]\, x(e_n)$. A walk $(e, f, e_1, \dots, e_n)$ is non-backtracking exactly when $f$ may follow $e$ and $(f, e_1, \dots, e_n)$ is non-backtracking, and its last edge is $e_n$. Renaming $(f, e_1, \dots, e_n)$ as an $(n+1)$-tuple gives the claim for $n + 1$.

*The trace.* The trace of an endomorphism of $R^E$ is the sum of its diagonal entries, $\operatorname{tr}(T) = \sum_e (T\delta_e)(e)$, where $\delta_e$ is the indicator of $e$. Applying the claim to $x = \delta_e$, the factor $\delta_e(e_n)$ keeps exactly the walks that end on $e$. Summing over $e$ gives
$$\operatorname{tr}(B^n) = \sum_{(e_0, e_1, \dots, e_n)} [\text{non-backtracking}]\,[e_n = e_0],$$
a sum of $1$'s, one for each closed non-backtracking walk of length $n$. This is $N_n$. $\square$
