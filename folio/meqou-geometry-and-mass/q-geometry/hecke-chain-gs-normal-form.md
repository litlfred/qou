*Let $q \in \mathbb{R}$ satisfy $q > 0$ and $q \neq 1$, and let $A \ge 2$ be an integer. For each $0 \le i \le A - 2$ and each $i + 1 \le j \le A - 1$, let $c_{ji}\,\sigma_i + d_{ji} \in H_A(q)$ be a linear element in the $i$-th Hecke generator with real coefficients $c_{ji}, d_{ji}$, and form the block-ordered product*
$$
  \Xi_A \;=\; \prod_{i=0}^{A-2} \;\prod_{j=A-1}^{i+1} \bigl(c_{ji}\,\sigma_i + d_{ji}\bigr) \;\in\; H_A(q)
$$
*(blocks ordered by increasing generator index $i$, inner factors ordered by decreasing $j$). Then in the completed confluent Gröbner--Shirshov rewriting system for $H_A(q)$ ([Hecke normal form](#meqou-foundations:def:hecke-normal-form); \cite{jones1987,bergman1978}):*

1. *Every reduction sequence from $\Xi_A$ uses only the quadratic Hecke rule $\sigma_i^2 \to (q - q^{-1})\sigma_i + 1$ -- zero Yang--Baxter, Bokut--Shiao, or far-commutativity steps along any reduction path -- and multiplying out the $A - 1 - i$ linear factors in each block $i$ requires exactly $\binom{A-1}{2}$ block multiplications.*
2. *The reduction terminates in the chain form*
   $$
     \bar\Xi_A \;=\; \prod_{i=0}^{A-2} \bigl(a_i\,\sigma_i + b_i\bigr),
   $$
   *whose coefficients $(a_i, b_i)$ are obtained inside each block by iterating the $2 \times 2$ linear recurrence $\bigl(\begin{smallmatrix} a_i' \\ b_i' \end{smallmatrix}\bigr) = T(c, d)\bigl(\begin{smallmatrix} a_i \\ b_i \end{smallmatrix}\bigr)$.*
3. *The expanded sum $\sum_{S \subseteq \{0, \dots, A-2\}} \bigl(\prod_{i \in S} a_i\bigr)\bigl(\prod_{i \notin S} b_i\bigr)\,\sigma_S$, where $\sigma_S$ is the strictly increasing product of $\sigma_i$ ($i \in S$), is the unique Gröbner--Shirshov normal form of $\Xi_A$.*

**Scope.** With Yang--Baxter in place of the whole Bokut--Shiao family the rewriting system is not confluent once $A \ge 4$. The completed system is a Gröbner--Shirshov basis and is confluent by the Diamond Lemma \cite{bergman1978}, so the normal form is unique and independent of the reduction order ([Hecke normal form](#meqou-foundations:def:hecke-normal-form)).
