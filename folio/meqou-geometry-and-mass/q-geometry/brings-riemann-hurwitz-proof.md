The Riemann--Hurwitz formula compares the Euler characteristic of a branched cover with that of its target. If $\pi\colon X\to Y$ is a non-constant map of compact Riemann surfaces of degree $d$, and $e_p$ is the local degree of $\pi$ at $p\in X$, then away from the finitely many points with $e_p>1$ the map is a $d$-sheeted covering, so Euler characteristics multiply by $d$; each ramification point is counted $e_p-1$ times too few, and correcting for it gives the [Riemann--Hurwitz formula](#meqou-foundations:lem:riemann-hurwitz)
$$
  2g(X)-2=d\,\bigl(2g(Y)-2\bigr)+R_{\mathrm{tot}},\qquad R_{\mathrm{tot}}=\sum_{p\in X}(e_p-1).
$$
The lemma takes this formula as a hypothesis; everything below is counting.

*Item 1.* Here $X=\Sigma_4$ has genus $4$, $Y=\mathbb{P}^1$ has genus $0$, and $d=4$. The left side is $2\cdot4-2=6$ and the first term on the right is $4\cdot(-2)=-8$, so $R_{\mathrm{tot}}=6+8=14$. The genus $4$ is itself the adjunction count for Bring's curve as a complete intersection of degrees $1, 2, 3$ in $\mathbb{P}^4$: $\deg K = (1+2+3-5)\cdot 6 = 6 = 2g-2$.

*Item 2.* Over a branch point the fibre has $m_k$ points with indices summing to $4$, so $R_k = \sum_i (e_{k,i} - 1) = 4 - m_k$. A branch point has $m_k < 4$ and $m_k \geq 1$, so $1 \leq R_k \leq 3$. Summing over the $b$ branch points, $b \leq R_{\mathrm{tot}} \leq 3b$, that is $b \leq 14 \leq 3b$, which gives $5 \leq b \leq 14$.

*Item 3.* Each $R_k$ is $1$, $2$ or $3$, so sorting the branch points by their local ramification gives $n_1 + n_2 + n_3 = b = 6$ and $n_1 + 2n_2 + 3n_3 = R_{\mathrm{tot}} = 14$. Subtracting, $n_2 + 2n_3 = 8$ with $n_2 + n_3 \leq 6$, so $n_3 \geq 2$, and $n_3 \leq 4$; the three values $n_3 = 2, 3, 4$ give exactly the three triples listed.

The formula fixes only the total $R_{\mathrm{tot}}$. How the $14$ units are distributed over branch points, and hence how many branch points there are, depends on the particular map: a general degree-$4$ map has $14$ simple branch points, while more special maps have fewer, down to $5$. The count of $6$ branch points, like the existence of the covering itself, is therefore a hypothesis, and item 3 only says what it would force. $\square$
