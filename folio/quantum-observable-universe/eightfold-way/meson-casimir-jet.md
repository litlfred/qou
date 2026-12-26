*Let $R$ be a commutative ring and $s \in R$. Write $[n]$ for the Chebyshev value of $[n]_q$ at $t = s + 2$, so that $s = t - 2$ (for $t = q + q^{-1}$ this is $s = (q-1)^2/q$). For all $n, a, b \in \mathbb N$ there are $r, r' \in R$ with*
$$
  6\,[n] = 6n + n(n^2 - 1)\,s + s^2 r,
  \qquad
  36\,[a][b] = 36ab + 6ab\bigl((a^2 - 1) + (b^2 - 1)\bigr)\,s + s^2 r'
$$
*(`six_qn_jet`, `thirtysix_qn_mul_jet`). For all integers $a, b$,*
$$
  \bigl((a^2 - 1) + (b^2 - 1)\bigr) - (2ab - 1) = (a - b - 1)(a - b + 1)
$$
*(`casimir_sum_sub_gmor`), so $(a^2 - 1) + (b^2 - 1) = 2ab - 1$ if and only if $a - b = 1$ or $a - b = -1$ (`casimir_sum_eq_gmor_iff`). At $(a, b) = (3, 4)$ both sides equal $23$ (`kaon_pair_casimir_eq_gmor`).*

When $6$ is invertible in $R$, the coefficient of $s$ in $[n]$ is $n(n^2-1)/6$, which is $2n/3$ times the $\mathfrak{sl}_2$ Casimir value $(n^2 - 1)/4$. The coefficient of $s$ in $[a][b]$ is $ab/6$ times the summed bracket $(a^2 - 1) + (b^2 - 1)$. The integer $2ab - 1$ is the $q = 1$ value of the expression $2[a]_q[b]_q - 1$, which at $(a, b) = (3, 4)$ is the leading-order GMOR strange ratio of [the kaon–pion core proposition](#prop:strange-ratio-from-kaon-pion-core). The match of the two numbers at $(3, 4)$ is the case $a - b = -1$ of the factorisation. It holds for every adjacent pair, so it adds no selection information beyond the adjacency of the pair in [the strange-fusion theorem](#thm:strange-fusion-pair-selection-and-dashen-shift).

> **Scope.** The jets are congruences modulo $s^2$ with an unspecified remainder. They make no claim about convergence or about $q = e^{\varepsilon}$. The word "Casimir" names the integer $(n^2 - 1)/4$; the Lean does not mention Casimir operators. The reading of $2ab - 1$ as a strange-quark mass ratio is conditional on the selected fit :refterm[N40]{#named-choice-n40} and on leading-order GMOR, as in the kaon–pion core proposition; the Lean proves only the integer identities. No measured value enters.
