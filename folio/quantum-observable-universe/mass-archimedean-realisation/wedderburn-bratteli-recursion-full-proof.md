**Scope.** The closed form, the vanishing on three-row shapes, the restriction rule and the single-edge rule are proved here, at generic $q$ (meaning $q$, $q^2+1$ and every $q^{2i}-1$ with $i \ge 1$ are nonzero). The input is the per-cell product formula for the weights at a parameter $z$, due to Ocneanu and Jones \cite{jones1987} and Wenzl \cite{wenzl1988}. It holds for every $z$. At the parameters $z_r = q^{2r-1}(q^2-1)/(q^{2r}-1)$, $r \ge 1$, the weights are the principal specialisations $s_\lambda(1, q^2, \dots, q^{2(r-1)})$, normalised to total weight $1$, and there the branching rule and the Markov property are identities between hook products. Each of these identities is polynomial in $z$, and the $z_r$ are infinitely many distinct values, so it holds at every $z$. The closing remark of the statement about $\alpha_k$ is a consequence for computation, not part of what is proved.

The idea is that at the [Markov parameter](#thm:jones-markov-trace) $z = q^3/(q^2+1)$ the cell factors of the weight formula become very simple: each cell contributes a factor depending only on its content, and the cell of content $-2$ contributes $0$. That kills every shape with a third row. On two-row shapes almost everything in the product of cell factors cancels against the hook product, leaving a single $q$-integer, and the two recursions are then the three-term identity $[d+1]_q + [d-1]_q = [2]_q[d]_q$ read in two ways.

**Step 1: the cell factors at $z = q^3/(q^2+1)$.** Write the Markov trace as $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi_\lambda$. The weight of a Young diagram $\lambda$ at parameter $z$ is
$$
  y_\lambda = \frac{\prod_{(i,j)\in\lambda} \bigl(q^{2i}(q^2 - 1 - qz) + q^{2j+1}z\bigr)}{\prod_{(i,j)\in\lambda} \bigl(q^{2h(i,j)} - 1\bigr)},
$$
with $(i,j)$ the row and column of a cell, counted from $0$, and $h$ its hook length. Substituting $qz = q^4/(q^2+1)$ gives $q^2 - 1 - qz = -1/(q^2+1)$, so the factor of the cell $(i,j)$ becomes
$$
  \frac{q^{2j+4} - q^{2i}}{q^2+1} = \frac{q^{2i}\bigl(q^{2(c+2)} - 1\bigr)}{q^2+1}, \qquad c = j - i .
$$
It depends on the cell only through its row and its content $c$.

**Step 2: three rows give weight $0$.** A diagram with at least three rows contains the cell $(2,0)$, of content $-2$, whose factor is $q^4(q^0 - 1)/(q^2+1) = 0$. The numerator vanishes and the denominator does not, so $y_\lambda = 0$. This is the vanishing of all weights outside two rows, which is why the trace factors through the Temperley–Lieb quotient.

**Step 3: the two-row closed form.** Let $\lambda = (a,b)$ with $a \ge b$, and write $\{m\} = q^{2m} - 1$. Row $0$ has cells of content $0, \dots, a-1$, row $1$ has contents $-1, \dots, b-2$, so by Step 1 the numerator is
$$
  \frac{q^{2b}}{(q^2+1)^{a+b}} \;\prod_{m=2}^{a+1}\{m\} \;\prod_{m=1}^{b}\{m\}.
$$
The hook lengths in row $1$ are $b, b-1, \dots, 1$. In row $0$ they are $a+1, a, \dots, a-b+2$ over the first $b$ columns and $a-b, \dots, 1$ over the rest: every value from $1$ to $a+1$ except $a-b+1$. So the denominator is $\prod_{m=1}^{a+1}\{m\} \cdot \prod_{m=1}^{b}\{m\} / \{a-b+1\}$. The row-$1$ products cancel, and $\prod_{m=2}^{a+1}\{m\} / \prod_{m=1}^{a+1}\{m\} = 1/\{1\}$, so
$$
  y_{(a,b)} = \frac{q^{2b}}{(q^2+1)^{a+b}} \cdot \frac{q^{2(a-b+1)} - 1}{q^2 - 1} = \frac{q^{2b}\,(1 + q^2 + \cdots + q^{2(a-b)})}{(q^2+1)^{a+b}} .
$$
Finally $[d]_q = (q^d - q^{-d})/(q - q^{-1}) = q^{-(d-1)}(1 + q^2 + \cdots + q^{2(d-1)})$ and $[2]_q^{a+b} = (q^2+1)^{a+b}/q^{a+b}$. With $d = a-b+1$ the powers of $q$ combine as $-(a-b) + (a+b) = 2b$, which gives $y_{(a,b)} = [a-b+1]_q / [2]_q^{a+b}$.

**Step 4: the restriction rule.** With $d = a-b+1$, the shapes $(a+1,b)$ and $(a,b+1)$ have $d+1$ and $d-1$ in place of $d$ and one more cell. The $q$-integers satisfy
$$
  [d+1]_q + [d-1]_q = [2]_q\,[d]_q ,
$$
because $(q^{d+1} - q^{-d-1}) + (q^{d-1} - q^{1-d}) = (q + q^{-1})(q^d - q^{-d})$. Hence
$$
  y_{(a+1,b)} + y_{(a,b+1)} = \frac{[d+1]_q + [d-1]_q}{[2]_q^{a+b+1}} = \frac{[2]_q[d]_q}{[2]_q^{a+b+1}} = y_{(a,b)} .
$$
When $a = b$, $d = 1$ and $(a, a+1)$ is not a partition; the formula gives it $[0]_q = 0$, so the rule reads $y_{(a,a)} = y_{(a+1,a)}$, the correct one-edge statement. Representation-theoretically this is the trace on $H_{n+1}$ restricted to $H_n$: each irreducible of $H_n$ receives weight from the shapes one cell larger, and no three-row shape contributes by Step 2.

**Step 5: the single-edge rule.** Dividing the closed form for $(a+1,b)$ by that for $(a,b)$ gives $y_{(a+1,b)}/y_{(a,b)} = [d+1]_q/([2]_q[d]_q)$, and for $(a,b+1)$ the ratio is $[d-1]_q/([2]_q[d]_q)$. The divisions are by $[2]_q$ and $[d]_q$, nonzero at generic $q$. Each factor determines the child from one parent; the two factors sum to $1$ by Step 4, which is why summing them over all parents of a shape would count it twice. At $n = 3$ the closed form gives $y_{(3)} = [4]_q/[2]_q^3$, $y_{(2,1)} = [2]_q/[2]_q^3 = 1/[2]_q^2$ and $y_{(1,1,1)} = 0$. ∎
