**Input:** $R$ a commutative ring with unity, $A$ an $R$-algebra which is free
as an $R$-module and without quasi-zeros, $(\mathcal{B},<)$ an
[admissible system](#def:admissible-system) on $A$, a subset $I \subseteq A$,
and $f \in A$.

**Output:** $\tilde{f} \in I$ and $r \in O(I)$ the *remainder of $f$ on
division by $I$* so that $f = r + \tilde{f}$.

1. $i := 0$
2. $f_0 := f$.
3. **while** $f_i \ne 0$:
   1. $i := i + 1$
   2. **if** there is no $h \in I$ such that $\LT(h) \mid f_{i-1}$:
      - $r_i := \LT(f_{i-1})$
      - $f_i := f_{i-1} - r_i$
   3. **else**:
      - Choose some $h_i \in I$ such that $0 \ne \LT(h_i) \mid f_{i-1}$
      - Choose some $\lambda_i \in R^{\ast}$, $u_i, v_i \in \mathcal{B}$ so
        that $\lambda_i \LT(u_i \cdot h_i \cdot v_i) = \LT(f_{i-1})$
      - $f_i := f_{i-1} - \lambda_i u_i \cdot h_i \cdot v_i$
      - $r_i := 0$
4. $r := \sum_i r_i$
5. $\tilde{f} := \sum_i \lambda_i u_i \cdot h_i \cdot v_i = f - r$

We note that, because we do not specify how to choose the $h_i$ (nor the $u_i$
and $v_i$) we do not in general have a unique output.

*Editorial note.* In the test of the **if** and in the assignment to $r_i$ the
source writes $\LT(h) \mid f$ and $r_i := \LT(f)$. Inside the loop the element
being divided is $f_{i-1}$, as in the **else** branch, so $f_{i-1}$ is written.
