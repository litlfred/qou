The primal and the dual program together form one system with a skew-symmetric matrix. Tucker's theorem solves every such system in the best possible way, and duality is read off from the solution. Tucker's theorem itself is one application of Farkas' lemma per coordinate.

**Item 1, one coordinate.** Fix an index $i \notin F$. We look for a vector $z$ that satisfies all weak conditions, $z_j \ge 0$ and $(Kz)_j \ge 0$ for $j \notin F$ and $(Kz)_j = 0$ for $j \in F$, and in addition $z_i + (Kz)_i > 0$. If some vector $z$ with the weak conditions has $z_i > 0$, we are done. Otherwise every $z$ with the weak conditions has $-z_i \ge 0$. These conditions are linear inequalities, so [Farkas' lemma](#prop:ordered-ring-farkas) gives $\gamma > 0$, multipliers $u_j, v_j \ge 0$ for $j \notin F$ and multipliers $v_j$ of any sign for $j \in F$ with
$$
  -\gamma\, e_i = \sum_{j \notin F} u_j e_j + \sum_j v_j K_j ,
$$
where $e_j$ are the unit vectors and $K_j$ is the $j$-th row of $K$. Since $K$ is skew, $\sum_j v_j K_j = -Kv$. Hence
$$
  Kv = \sum_{j \notin F} u_j e_j + \gamma\, e_i .
$$
So $v$ satisfies the weak conditions, and $(Kv)_i = u_i + \gamma > 0$. The vector of multipliers is itself the solution.

**Item 1, all coordinates.** Add the vectors $z$ found for the different indices $i \notin F$. The weak conditions are kept by sums, and at each $i$ one summand of $z_i + (Kz)_i$ is positive and the others are not negative.

**The system of a program.** Take the vector $z = (x, \lambda, s)$ and the matrix $K$ for which
$$
  (Kz)_j = s c_j - (\lambda^{\top} A)_j, \qquad (Kz)_i = (Ax)_i - s a_i, \qquad (Kz)_s = a^{\top}\lambda - c^{\top} x .
$$
The coefficient of $\lambda_i$ in row $j$ is $-A_{ij}$ and that of $x_j$ in row $i$ is $A_{ij}$. The pairs $c_j, -c_j$ and $-a_i, a_i$ occur in the same way, so $K$ is skew. Apply item 1 with the free indices $F$ and $E$. This gives, for every program, a number $s \ge 0$, a primal point $x$ and a dual point $\lambda$ with denominator $s$, such that $c^{\top}x \le a^{\top}\lambda$, all sums of paired slacks are positive, and $s + (a^{\top}\lambda - c^{\top}x) > 0$.

**Weak duality.** Let $x$ be a primal point with denominator $s$ and $\lambda$ a dual point with denominator $t$. Exchanging two finite sums gives
$$
  t\, c^{\top}x - s\, a^{\top}\lambda = \sum_j x_j \bigl(t c_j - (\lambda^{\top}A)_j\bigr) + \sum_i \lambda_i \bigl((Ax)_i - s a_i\bigr) .
$$
Every term on the right is $\ge 0$: it is a product of two non-negative elements, or its second factor is $0$. So $s\, a^{\top}\lambda \le t\, c^{\top}x$.

**Item 2.** Let $x_0$ and $\lambda_0$ be points with positive denominators $s_0$ and $t_0$, and take $s, x, \lambda$ as above. Suppose $s = 0$. Weak duality for $x_0$ and $\lambda$ gives $s_0\, a^{\top}\lambda \le 0$, so $a^{\top}\lambda \le 0$. Weak duality for $x$ and $\lambda_0$ gives $0 \le t_0\, c^{\top}x$, so $c^{\top}x \ge 0$. Then $s + (a^{\top}\lambda - c^{\top}x) \le 0$, a contradiction. So $s > 0$. Weak duality for $x$ and $\lambda$, both with denominator $s$, now gives $a^{\top}\lambda \le c^{\top}x$, and the two objectives are equal.

With equal objectives the left side of the identity is $0$. A sum of non-negative terms is $0$ only if every term is. So in each pair of slacks the product is $0$ while the sum is positive, which means that exactly one of them is positive.

**Item 3.** If $s$ has an inverse, it is positive, and multiplying $x$ and $\lambda$ by it gives points of the programs themselves with the same properties. By weak duality with denominators $1$, equal objectives make both points optimal.

Now let $x_0$ be feasible, and let $w$ be a lower bound for the objective on the feasible set. Take $s, x, \lambda$ as above. If $s > 0$, then $s^{-1}\lambda$ is dual feasible. Suppose $s = 0$. Weak duality for $x_0$ and $\lambda$ gives $a^{\top}\lambda \le 0$, and $a^{\top}\lambda - c^{\top}x > 0$, so $c^{\top}x < 0$. Since $x$ is a primal point with denominator $0$, the vector $x_0 + kx$ is feasible for every $k \ge 0$. For $k = (c^{\top}x_0 - w + 1)/(-c^{\top}x)$ its objective is $w - 1$, against the lower bound. So the dual program is feasible, and item 2 applies. $\square$
