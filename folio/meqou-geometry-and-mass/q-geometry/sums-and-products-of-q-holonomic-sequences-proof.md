The idea is that all shifts of a $q$-holonomic sequence are combinations of finitely many of them, and that the same is then true for sums and products.

*Notation.* For $a \in R[Q]$ and a sequence $J$ write $a \cdot J$ for the sequence $a(q^n)\,J(n)$, and $J^{[k]}$ for the shifted sequence $J(n + k)$. So sequences form a module over $R[Q]$. If $a \ne 0$, then $a(q^sQ) \ne 0$ for every $s \ge 0$, because $q^s \ne 0$ and $R$ is a domain.

*Step 1: all shifts from finitely many.* Let $J$ be $q$-holonomic of order at most $d$, and let $a_m$ be the last of the polynomials $a_0, \dots, a_d$ that is not zero. Then $m \le d$ and $\sum_{j \le m} a_j \cdot J^{[j]} = 0$. We claim that for every $k \ge 0$ there is $E_k \in R[Q]$, $E_k \ne 0$, such that
$$
  E_k \cdot J^{[k]} \in \langle J^{[0]}, \dots, J^{[m-1]}\rangle ,
$$
where the brackets are the set of all combinations with coefficients in $R[Q]$. For $k < m$ take $E_k = 1$. For $k = s + m$ with $s \ge 0$, shift the relation by $s$:
$$
  a_m(q^sQ) \cdot J^{[k]} = -\sum_{j < m} a_j(q^sQ) \cdot J^{[s + j]} .
$$
By induction $E_{s+j} \cdot J^{[s+j]}$ is a combination of the first $m$ shifts for each $j < m$. So $E_k = a_m(q^sQ)\prod_{j<m}E_{s+j}$ has the property, and it is not zero.

*Step 2: products.* Let $m_1$ and $m_2$ be the numbers of step 1 for $J_1$ and $J_2$, and $E_k$, $E'_k$ the polynomials. Put $P^{[k]} = J_1^{[k]}J_2^{[k]}$. The product of the two combinations shows that $E_kE'_k \cdot P^{[k]}$ is a combination of the $m_1m_2$ sequences $J_1^{[i]}J_2^{[i']}$ with $i < m_1$ and $i' < m_2$. Let $G$ be the product of all $E_kE'_k$ for $0 \le k \le m_1m_2$. Then $G \ne 0$, and for each of these $k$
$$
  G \cdot P^{[k]} = \sum_{i, i'} c_{k,i,i'} \cdot J_1^{[i]}J_2^{[i']}, \qquad c_{k,i,i'} \in R[Q] .
$$
These are $m_1m_2 + 1$ vectors $c_k$ in $R[Q]^{m_1m_2}$. Since $R[Q]$ is a domain, they are linearly dependent: there are $g_k \in R[Q]$, not all zero, with $\sum_k g_kc_k = 0$. So
$$
  \sum_{k=0}^{m_1m_2} (g_kG) \cdot P^{[k]} = 0 ,
$$
and the coefficients $g_kG$ are not all zero. This is a relation of order at most $d_1d_2$, since $m_1m_2 \le d_1d_2$; the coefficients that are missing are put equal to zero. This proves (b).

*Step 3: sums.* Put $T^{[k]} = J_1^{[k]} + J_2^{[k]}$. Now $E_kE'_k \cdot T^{[k]}$ is a combination of the $m_1 + m_2$ sequences $J_1^{[i]}$ and $J_2^{[i']}$. The argument of step 2 with $m_1 + m_2 + 1$ shifts gives a relation of order at most $m_1 + m_2 \le d_1 + d_2$. This proves (a). $\square$
