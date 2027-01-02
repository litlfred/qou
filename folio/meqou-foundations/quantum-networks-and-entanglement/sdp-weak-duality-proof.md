*Part 1.* The idea is to complete squares, and to do it without dividing. This removes the rows of $S$ one after the other. Two facts about a matrix $M \succeq 0$ and an index $a$ are needed. Write $d = M_{aa}$; it is the value of the form at the basis vector $e_a$, so $d \ge 0$.

*If $d = 0$, the row $a$ of $M$ is zero.* Fix $j$, put $s = M_{aj}$ and evaluate the form at $v = s\,e_j - (M_{jj} + 1)\,e_a$. With $M_{aa} = 0$ this gives
$$
  0 \;\le\; s^2 M_{jj} - 2 s^2 (M_{jj} + 1) \;=\; -s^2\,(M_{jj} + 2) .
$$
As $M_{jj} \ge 0$, this forces $s^2 = 0$, and hence $s = 0$.

*If $d > 0$, the matrix $M' = d\,M - r r^{\top}$, where $r$ is the row $a$ of $M$, is positive semidefinite, and its row $a$ is zero.* The row $a$ of $M'$ has the entries $d\,r_j - r_a r_j = 0$. For a vector $w$ let $\ell = \sum_j r_j w_j$. The value of $M$ at $d\,w - \ell\,e_a$ is
$$
  d^2\, w^{\top} M w - 2 d \ell^2 + d\,\ell^2 \;=\; d\,\bigl(d\, w^{\top} M w - \ell^2\bigr) \;=\; d\; w^{\top} M' w .
$$
The left side is $\ge 0$ and $d > 0$, so $w^{\top} M' w \ge 0$.

Now let $S, X \succeq 0$. We show $\langle S, X \rangle \ge 0$ by induction on the number of rows of $S$ that are not zero. If there is none, the pairing is $0$. Otherwise take a row $a$ that is not zero. By the first fact $d = S_{aa} > 0$. Put $S' = d\,S - r r^{\top}$. By the second fact $S' \succeq 0$ and its row $a$ is zero; a row of $S$ that is zero stays zero, because $S$ is symmetric. So the induction hypothesis applies to $S'$, and
$$
  d\,\langle S, X \rangle \;=\; \langle S', X \rangle + \langle r r^{\top}, X \rangle \;=\; \langle S', X \rangle + r^{\top} X r \;\ge\; 0 .
$$
Since $d > 0$, $\langle S, X \rangle \ge 0$. No eigenvalue and no square root is used, and this is why the result holds over every ordered commutative ring.

*Part 2.* The whole argument is one identity: the duality gap equals the slack pairing. Substitute the primal constraints into the dual objective and use that $\langle \cdot, X \rangle$ is linear in its first argument:
$$
  \sum_i b_i\, y_i = \sum_i y_i \langle A_i, X \rangle = \Bigl\langle \sum_i y_i A_i,\, X \Bigr\rangle = \langle C - S, X \rangle = \langle C, X \rangle - \langle S, X \rangle .
$$
The third equality is the dual constraint solved for $\sum_i y_i A_i$. By part 1, $\langle S, X \rangle \ge 0$, so subtracting it can only decrease $\langle C, X \rangle$, which is the claim.

*Part 3.* The same identity with $\langle S, X \rangle = 0$ gives $\sum_i b_i y_i = \langle C, X \rangle$. The bound of part 2 then shows that both points are optimal: any primal feasible $X'$ has $\langle C, X' \rangle \ge \sum_i b_i y_i = \langle C, X \rangle$, and any dual feasible $(y', S')$ has $\sum_i b_i y'_i \le \langle C, X \rangle = \sum_i b_i y_i$.
