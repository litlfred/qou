*Single jet.* Strong induction on $n$. For $n = 0$ and $n = 1$ take $r = 0$. For $n = k + 2$, the recurrence gives $[k+2] = (s + 2)[k+1] - [k]$. Substituting the jets of $[k+1]$ and $[k]$, the constant and linear terms combine to $6(k+2) + (k+2)\bigl((k+2)^2 - 1\bigr)s$. The remaining terms are $s^2$ times an explicit element of $R$ (`six_qn_jet`).

*Product jet.* Multiply the jets of $6[a]$ and $6[b]$. The constant term is $36ab$, the linear term is $6ab\bigl((a^2-1) + (b^2-1)\bigr)s$, and every other term carries $s^2$ (`thirtysix_qn_mul_jet`).

*Casimir identities.* The factorisation is a polynomial identity in $\mathbb Z[a, b]$ (`casimir_sum_sub_gmor`). The left side of the equation vanishes exactly when one factor of $(a - b - 1)(a - b + 1)$ vanishes, since $\mathbb Z$ has no zero divisors (`casimir_sum_eq_gmor_iff`). The values at $(3, 4)$ are $8 + 15 = 23$ and $24 - 1 = 23$ (`kaon_pair_casimir_eq_gmor`). $\square$
