The comparison goes one value of $A$ at a time. Each step multiplies the left side by a larger factor than the right side, so only the first few cases need a computation. They use the Clebsch--Gordan rule $[m]_q[n]_q = \sum_{j=0}^{\min(m,n)-1}[m+n-1-2j]_q$, whose first case, $[2]_q^2 = [3]_q + 1$, is what makes the small cases fail.

**The first cases**

- $A = 2$: the inequality reads $1 > [2]_q$, false since $[2]_q = q + q^{-1} > 2$.
- $A = 3$: it reads $[2]_q > [2]_q^2$, false.
- $A = 4$: dividing by $[2]_q$, it reads $[3]_q > [2]_q^2 = [3]_q + 1$, false.
- $A = 5$: dividing by $[2]_q$, it reads $[3]_q[4]_q > [2]_q^3$. The rule gives $[3]_q[4]_q = [6]_q + [4]_q + [2]_q$ and $[2]_q^3 = [2]_q([3]_q + 1) = [4]_q + 2[2]_q$, so the inequality is $[6]_q > [2]_q$, true for $q > 1$ because $[k]_q$ increases with $k$.

**The step from $A$ to $A + 1$**

The left side gains the factor $[A]_q$ and the right side the factor $[2]_q$. Since $[A]_q > [2]_q$ for $A \geq 3$, the inequality, once true, stays true. Hence it holds for every $A \geq 5$ and for no smaller $A \geq 2$. The values at the physical $q$ are in [Table 4](#meqou-empirics:tbl:skein-finiteness-bound-table4-data). $\square$
