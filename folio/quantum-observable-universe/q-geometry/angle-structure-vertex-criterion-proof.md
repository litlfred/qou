The whole proof turns on one identity. Weight the vertex equation at $v$ by $y_v$ and add. Each edge $e$ is counted once for every vertex whose star contains it, so it collects the coefficient $c_e(y)$:
$$
  \sum_{e \in E} c_e(y)\, A_e \;=\; \sum_{v \in V} y_v \sum_{e \in \mathrm{st}(v)} A_e . \tag{1}
$$
This holds for any $A$ with values in a commutative ring, by exchanging the two finite sums. Necessity bounds the left side of (1) using the angle bounds; sufficiency shows that when no such bound is violated, Farkas' lemma produces the angles.

*Part 1, necessity.* Let $A$ be an angle structure in $R$ with straight angle $\pi_R$. The vertex equations turn the right side of (1) into $2\pi_R \sum_v y_v$. On the left, compare each term with $\max(c_e(y), 0)\,\pi_R$. If $c_e(y) \le 0$, then $c_e(y) A_e \le 0$ because $A_e > 0$. If $c_e(y) \ge 0$, then $c_e(y) A_e \le c_e(y)\, \pi_R$ because $A_e < \pi_R$. Summing,
$$
  2\pi_R \sum_v y_v \;\le\; \pi_R \sum_e \max\bigl(c_e(y), 0\bigr),
$$
and since $\pi_R > 0$ it can be cancelled. Both sides are now images of integers under $\mathbb{Z} \to R$, and this map reflects order, since $R$ is a strictly ordered ring (a positive integer maps to a positive element); this gives the inequality in $(*)$ over $\mathbb{Z}$. If equality holds, every one of the termwise comparisons must be an equality, for a sum of non-negative gaps is zero only when each gap is. A term with $c_e(y) < 0$ would need $c_e(y) A_e = 0$, impossible because an ordered ring has no zero divisors and both factors are nonzero. A term with $c_e(y) > 0$ would need $c_e(y) A_e = c_e(y)\, \pi_R$, so $A_e = \pi_R$ after cancelling the positive factor, against $A_e < \pi_R$. So every $c_e(y) = 0$. Over $R = \mathbb{Z}$ this is the forward direction of part 1.

*Part 1, sufficiency.* The unknowns are the integers $N$ and $w_e$. They must satisfy the strict inequalities $N > 0$, $w_e > 0$ and $N - w_e > 0$ for each $e$, and the equations $\sum_{e \in \mathrm{st}(v)} w_e - 2N = 0$ for each $v$. Motzkin's form of Farkas' lemma (Proposition \ref{prop:ordered-ring-farkas}, part 2, which needs no division and so holds over $\mathbb{Z}$) says that such a solution exists unless some non-negative combination of the strict rows, not all coefficients zero, equals an integer combination of the equation rows. So suppose $u_0 \ge 0$ (for $N > 0$), $u_e^- \ge 0$ (for $w_e > 0$), $u_e^+ \ge 0$ (for $N - w_e > 0$) and integers $z_v$ (for the vertex rows) give such an equality. Comparing coefficients of $N$ and of each $w_e$:
$$
  u_0 + \sum_e u_e^+ \;=\; -2 \sum_v z_v,
  \qquad
  u_e^- - u_e^+ \;=\; c_e(z) .
$$
Put $y = -z$. Then $c_e(y) = u_e^+ - u_e^-$ is at most $u_e^+$, and $u_e^+ \ge 0$, so $\max(c_e(y), 0) \le u_e^+$. Hence
$$
  \sum_e \max\bigl(c_e(y), 0\bigr) \;\le\; \sum_e u_e^+ \;\le\; u_0 + \sum_e u_e^+ \;=\; 2 \sum_v y_v .
$$
The criterion $(*)$ at $y$ gives the reverse inequality, so all three quantities are equal, and the equality clause of $(*)$ gives $c_e(y) = 0$ for every $e$. Then the left side is $0$, so $u_0 + \sum_e u_e^+ = 0$, and as these are non-negative, $u_0 = 0$ and every $u_e^+ = 0$. Finally $u_e^- = u_e^+ - c_e(y) = 0$. All coefficients vanish, so there is no certificate, and Motzkin's lemma yields integers with $N > 0$, $0 < w_e < N$ and $\sum_{e \in \mathrm{st}(v)} w_e = 2N$.

*Part 2.* Multiply the integer solution by $a > 0$ in $R$. Positivity and strict inequalities are kept by multiplying with a positive element, so $0 < w_e a < N a$ and $N a > 0$. The vertex sums become $\bigl(\sum_{e \in \mathrm{st}(v)} w_e\bigr) a = 2 N a$.

*Part 3.* For a graph the edge $e$ lies in exactly two stars, those of $s(e)$ and $t(e)$, and these are different, so $c_e(y) = y_{s(e)} + y_{t(e)}$. The reduction to weights in $\{-1, 0, 1\}$ peels $y$ in layers. Write $y = \operatorname{sgn} y + (y - \operatorname{sgn} y)$, taking signs vertex by vertex. Both sides of $(*)$ split along this decomposition. The left side does because it is linear. The right side does because of the integer identity
$$
  \max(a + b, 0) \;=\; \max(\operatorname{sgn} a + \operatorname{sgn} b,\, 0) + \max\bigl((a - \operatorname{sgn} a) + (b - \operatorname{sgn} b),\, 0\bigr),
$$
which is checked case by case on the signs of $a$ and $b$. If $a, b \ge 0$, every expression inside a maximum is non-negative, and the identity reads $a + b = (\operatorname{sgn} a + \operatorname{sgn} b) + (a - \operatorname{sgn} a + b - \operatorname{sgn} b)$. If $a, b \le 0$, every expression inside a maximum is non-positive, and both sides are $0$. If $a > 0 > b$ (or the reverse), the sign term is $\max(1 - 1, 0) = 0$ and the remainders add up to $(a - 1) + (b + 1) = a + b$, so both sides are $\max(a + b, 0)$. Now induct on $\sum_v |y_v|$. If every $y_v \in \{-1, 0, 1\}$, the hypothesis applies to $y$ directly. Otherwise $\operatorname{sgn} y$ satisfies $(*)$ by hypothesis, and $y - \operatorname{sgn} y$ has smaller $\sum_v |\cdot|$, since no entry grows and an entry with $|y_v| \ge 2$ shrinks by one; so it satisfies $(*)$ by induction. Adding the two inequalities gives the inequality for $y$. If equality holds for $y$, it holds for both layers, since each layer's inequality points the same way. Then each layer has $c_e = 0$, and so does their sum. Combined with part 1 this gives the criterion for graphs.

For the complete graph on four vertices, each vertex meets three edges, and $2 + 2 + 2 = 6 = 2 \cdot 3$ with $0 < 2 < 3$. $\square$
