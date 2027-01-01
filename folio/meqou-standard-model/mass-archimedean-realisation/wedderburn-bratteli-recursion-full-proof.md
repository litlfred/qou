The trace gives the weights, and they are Schur polynomials in the two letters $q$ and $q^{-1}$. A diagram with three rows cannot be filled with two letters, so its weight is $0$. On two rows there is one free choice, how many letters $q$ stand in the part of the first row that extends beyond the second, so the weight is a single $q$-integer. The restriction rule is then the three-term identity $[d+1]_q + [d-1]_q = [2]_q[d]_q$, and the single-edge rule is a quotient of two closed forms. All the divisions are allowed because $q$ is not a root of unity.

**Step 1: the weights are those of the trace.** By [the Jones–Markov theorem](#meqou-foundations:thm:jones-markov-trace) there is exactly one Markov trace at $z = q^3/(q^2+1)$, and
$$
  \mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda \chi_\lambda, \qquad y_\lambda = \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}},
$$
where $s_\lambda(q, q^{-1})$ is the sum, over the semistandard fillings of $\lambda$ with the letters $q$ and $q^{-1}$, of the product of the letters.

**Step 2: three rows give weight $0$.** The first column of a diagram with at least three rows has three cells, and its letters must increase strictly. Two letters are not enough, so there is no filling and $y_\lambda = 0$. The trace therefore only sees the blocks with at most two rows, which are those of the Temperley–Lieb quotient.

**Step 3: the two-row closed form.** Let $\lambda = (a,b)$ with $a \ge b$. The first $b$ columns have two cells, so each contains both letters and contributes $q \cdot q^{-1} = 1$. The remaining $a - b$ cells of the first row are filled in weakly increasing order, so a filling is fixed by the number $i$ of letters $q^{-1}$ in them, $0 \le i \le a-b$. Hence
$$
  s_{(a,b)}(q, q^{-1}) = \sum_{i=0}^{a-b} q^{a-b-2i} = [a-b+1]_q, \qquad y_{(a,b)} = \frac{[a-b+1]_q}{[2]_q^{\,a+b}} .
$$

**Step 4: the restriction rule.** With $d = a-b+1$, the shapes $(a+1,b)$ and $(a,b+1)$ have $d+1$ and $d-1$ in place of $d$ and one more cell. The $q$-integers satisfy
$$
  [d+1]_q + [d-1]_q = [2]_q\,[d]_q ,
$$
because $(q^{d+1} - q^{-d-1}) + (q^{d-1} - q^{1-d}) = (q + q^{-1})(q^d - q^{-d})$. Hence
$$
  y_{(a+1,b)} + y_{(a,b+1)} = \frac{[d+1]_q + [d-1]_q}{[2]_q^{a+b+1}} = \frac{[2]_q[d]_q}{[2]_q^{a+b+1}} = y_{(a,b)} .
$$
When $a = b$, $d = 1$ and $(a, a+1)$ is not a partition; the formula gives it $[0]_q = 0$, so the rule reads $y_{(a,a)} = y_{(a+1,a)}$, the correct one-edge statement. Representation-theoretically this is the trace on $H_{n+1}$ restricted to $H_n$: each irreducible of $H_n$ receives weight from the shapes one cell larger, and no three-row shape contributes by Step 2.

**Step 5: the single-edge rule.** Dividing the closed form for $(a+1,b)$ by that for $(a,b)$ gives $y_{(a+1,b)}/y_{(a,b)} = [d+1]_q/([2]_q[d]_q)$, and for $(a,b+1)$ the ratio is $[d-1]_q/([2]_q[d]_q)$. The divisions are by $[2]_q$ and $[d]_q$, nonzero at generic $q$. For each parent, the factor times the weight of the parent is already the whole weight of the child, so summing over the two parents of a shape $(a,b)$ with $a > b \ge 1$ gives $2 y_{(a,b)}$. The two factors out of one parent sum to $1$, by the identity of Step 4; so the single-edge rule implies the restriction rule. At $n = 3$ the closed form gives $y_{(3)} = [4]_q/[2]_q^3$, $y_{(2,1)} = [2]_q/[2]_q^3 = 1/[2]_q^2$ and $y_{(1,1,1)} = 0$. ∎
