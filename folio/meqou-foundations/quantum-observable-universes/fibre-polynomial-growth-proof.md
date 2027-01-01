The recurrence compares each rank with the two before it. At $n = 2$ it says that the differences are constant, and the ranks grow linearly. At $n \ge 3$ it makes each rank at least twice the previous one. No growth rate lies between the two, and this gap is what the proposition uses.

*Rank two.* If $n = 2$, the recurrence reads $d_{k+2} - d_{k+1} = d_{k+1} - d_k$, and the first difference is $d_1 - d_0 = 1$. So $d_k = k + 1$, which is a polynomial bound.

*Rank three and above.* Let $n \ge 3$. We show $d_k > 0$ and $d_{k+1} \ge 2 d_k$ by induction. For $k = 0$ this is $n \ge 2$. If it holds for $k$, then $d_{k+1} > 0$ and $d_k \le d_{k+1}$, so
$$
  d_{k+2} = n\, d_{k+1} - d_k \ge 3 d_{k+1} - d_{k+1} = 2 d_{k+1} .
$$
Starting from $d_0 = 1$ this gives $d_k \ge 2^k$, which is item 2. Since $2^k$ exceeds $c(k+1)^m$ for some $k$, whatever $c$ and $m$ are, no polynomial bounds $d_k$. With the case $n = 2$ this proves item 1.

*The Catalan numbers.* They grow like $4^k$ up to a polynomial factor: $C_k \le 4^k \le 2(k+1)^2\, C_k$. Both bounds follow from $(k+1)\,C_k = \binom{2k}{k}$, because $\binom{2k}{k}$ is at most the sum $4^k$ of its row and at least $4^k/(2k+1)$, being the largest of $2k + 1$ terms. For $n = 2$ the upper estimate is the inequality of item 3, with $c = 2$ and $m = 2$. For $n \ge 3$ we have $n^{2k} \ge 8^k = 2^k \cdot 4^k \ge 2^k\, C_k$, and $2^k$ again outgrows $c(k+1)^m$. So the inequality fails, which proves item 3.
