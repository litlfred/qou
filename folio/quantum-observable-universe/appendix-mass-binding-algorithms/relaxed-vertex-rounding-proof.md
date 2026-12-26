*Parts 1 and 2* are polynomial identities, checked by expanding. For part 1, $c_a (x_b - x_a) - x_a (c_b - c_a) = c_a x_b - c_a x_a - x_a c_b + x_a c_a = c_a x_b - c_b x_a$. For part 2, $d - x_b = -x_a$, so the weighted value is $x_b x_a - x_a x_b = 0$ and the weighted cost is $x_b c_a - x_a c_b = \chi(a,b)$. The inequalities $0 < x_b$ and $x_b < x_b - x_a = d$ restate $x_b > 0$ and $x_a < 0$.

*Part 3.* The point is that, with $a$ fixed, the cleared mixture cost and the cleared slope differ by a term that is the same for $b$ and for $j$, up to the positive factor $-x_a$. By part 1, $\chi(a, j) = c_a (x_j - x_a) - x_a\, \sigma(a, j)$ and $\chi(a, b) = c_a (x_b - x_a) - x_a\, \sigma(a, b)$. Multiplying the first by $x_b - x_a$ and the second by $x_j - x_a$, the terms $c_a (x_j - x_a)(x_b - x_a)$ coincide and cancel in the difference:
$$
  \chi(a, j)\,(x_b - x_a) - \chi(a, b)\,(x_j - x_a) = (-x_a)\,\bigl( \sigma(a, j)\,(x_b - x_a) - \sigma(a, b)\,(x_j - x_a) \bigr) .
$$
Since $x_a < 0$, the factor $-x_a$ is positive. In an ordered ring a product with a positive factor is non-negative exactly when the other factor is, so the left side is $\ge 0$ if and only if the bracket is $\ge 0$; these are the two inequalities of part 3. Only $x_a < 0$ enters this argument.

*Part 4.* The cleared slope of $b$ is bounded above by enlarging $x_j$ to $X$, and the cleared slope of $j$ is bounded below by shrinking $c_j$ to $c_b + \delta$; the margin condition is exactly what makes the two bounds meet. Since $c_b - c_a > 0$ and $x_j \le X$,
$$
  \sigma(a,b)\,(x_j - x_a) = (c_b - c_a)(x_j - x_a) \le (c_b - c_a)(X - x_a) = (c_b - c_a)(x_b - x_a) + (c_b - c_a)(X - x_b) .
$$
The margin condition bounds the last term by $\delta (x_b - x_a)$, so the whole is at most $(c_b - c_a + \delta)(x_b - x_a)$. Finally $x_b - x_a > 0$ and $c_b + \delta \le c_j$ give $(c_b - c_a + \delta)(x_b - x_a) \le (c_j - c_a)(x_b - x_a) = \sigma(a, j)\,(x_b - x_a)$.

*Part 5.* Part 4 gives the slope inequality, and the hypotheses $x_a < 0$, $x_b > 0$, $x_j > 0$ of part 3 hold, so part 3 turns it into the mixture-cost inequality.
