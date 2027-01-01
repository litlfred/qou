Let $R$ be a linearly ordered commutative ring, such as $\mathbb{Z}$, $\mathbb{Q}$, $\mathbb{R}$ or any subring of $\mathbb{R}$. A linear program over $R$ is given by a finite matrix $A = (A_{ij})$, vectors $a = (a_i)$ and $c = (c_j)$, a set $E$ of rows and a set $F$ of columns:
$$
  \min\, c^{\top} x \quad\text{subject to}\quad (Ax)_i = a_i \ (i \in E), \quad (Ax)_i \ge a_i \ (i \notin E), \quad x_j \ge 0 \ (j \notin F).
$$
So the rows in $E$ are equations and the variables in $F$ are free. The dual program is
$$
  \max\, a^{\top} \lambda \quad\text{subject to}\quad (\lambda^{\top} A)_j = c_j \ (j \in F), \quad (\lambda^{\top} A)_j \le c_j \ (j \notin F), \quad \lambda_i \ge 0 \ (i \notin E).
$$
For $s \in R$, a primal or dual point *with denominator $s$* is a vector that satisfies these constraints with $s a$ in place of $a$, or with $s c$ in place of $c$. If $s$ is positive and invertible, dividing by $s$ gives a point of the program itself.

1. **Tucker's theorem.** Let $K$ be a finite matrix over $R$ with $K^{\top} = -K$, and let $F$ be a set of indices. There is a vector $z$ with $z_j \ge 0$, $(Kz)_j \ge 0$ and $z_j + (Kz)_j > 0$ for $j \notin F$, and with $(Kz)_j = 0$ for $j \in F$.
2. **Strong duality and strict complementarity.** Suppose that the primal and the dual program both have points with positive denominators. Then there are $s > 0$, a primal point $x$ and a dual point $\lambda$ with denominator $s$ such that
$$
  c^{\top} x = a^{\top} \lambda .
$$
Moreover, for every $j \notin F$ exactly one of $x_j$ and $s c_j - (\lambda^{\top} A)_j$ is positive and the other is $0$, and for every $i \notin E$ exactly one of $\lambda_i$ and $(Ax)_i - s a_i$ is positive and the other is $0$.
3. **When positive elements are invertible,** for example over an ordered field, item 2 holds with all denominators equal to $1$, and then $x$ and $\lambda$ are optimal. If moreover the primal program is feasible and its objective is bounded below on the feasible set, the dual program is feasible. So both optima are attained and are equal.

Items 2 and 3 are the duality theorem of linear programming and the theorem of Goldman and Tucker \cite{goldman-tucker1956}. The denominator is needed over $\mathbb{Z}$: the program $\min x$ subject to $2x \ge 1$, $x \ge 0$ has its rational optimum at $x = \tfrac12$, which appears over $\mathbb{Z}$ as the point $x = 1$ with denominator $s = 2$. The case of real numbers with equations and $x \ge 0$ is [strong duality in standard form](#prop:lp-strong-duality).
