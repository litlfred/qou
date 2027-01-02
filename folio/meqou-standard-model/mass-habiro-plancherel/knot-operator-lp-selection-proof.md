**Scope.** The proposition assumes strong duality: it is given a feasible selection $x$ and feasible dual prices $y$ whose objective values agree. The proof derives from that pair that both are optimal and that complementary slackness holds, and it proves the remark on targets with no demand. It does not prove that such a pair exists whenever the program is feasible and bounded; that is the strong duality theorem of linear programming, which is assumed, as the statement says.

The idea is the standard one for linear programs. The gap between the primal cost $t^{\top}x$ and the dual value $n_T^{\top}y$ can be rewritten as a sum of products, each of a non-negative variable and a non-negative slack. A sum of non-negative terms is non-negative, which gives weak duality. When the gap is zero every term must vanish, which is complementary slackness. Nothing in the argument uses what the matrix $M = G^{+}S$ is: the Gram pseudo-inverse and the supply matrix only fix which matrix appears in the constraints. So the result holds for every operator family, every choice of braid words and every cost, and over any ordered commutative ring of coefficients.

**The dual program.** Write $M = G^{+}S$, where $G$ is the [Frobenius Gram matrix](#meqou-geometry-and-mass:prop:frobenius-gram-matrix) of the [normal-form basis](#meqou-foundations:def:hecke-normal-form) and $S$ is the supply matrix. The primal asks for $x \ge 0$ with $Mx \ge n_T$, minimising $t^{\top}x$. Its dual asks for $y \ge 0$ with $M^{\top}y \le t$, maximising $n_T^{\top}y$. Here $y_i$ is the price of one unit of demand in the basis channel $b_i$, and $(M^{\top}y)_o$ is the value at those prices of what operator $o$ supplies.

**Step 1: the gap identity.** For any $x$ and $y$,
$$
t^{\top}x - n_T^{\top}y = \sum_i y_i\bigl((Mx)_i - n_T^{i}\bigr) + \sum_o x_o\bigl(t_o - (M^{\top}y)_o\bigr).
$$
To check this, expand the right side. The cross terms are $\sum_i y_i (Mx)_i$ and $-\sum_o x_o (M^{\top}y)_o$. Both equal $\sum_{i,o} y_i M_{io} x_o$, by exchanging the order of the finite double sum, so they cancel. What remains is $-\sum_i y_i n_T^{i} + \sum_o x_o t_o$, the left side.

**Step 2: weak duality.** If $x$ is primal-feasible and $y$ is dual-feasible, each term $y_i((Mx)_i - n_T^{i})$ is a product of $y_i \ge 0$ and a primal slack $\ge 0$. Each term $x_o(t_o - (M^{\top}y)_o)$ is a product of $x_o \ge 0$ and a reduced cost $\ge 0$. So the gap is non-negative: $n_T^{\top}y \le t^{\top}x$. Every dual-feasible price vector bounds every feasible selection from below.

**Step 3: optimality.** Let $x$ and $y$ be feasible with $t^{\top}x = n_T^{\top}y$. For any feasible $x'$, Step 2 applied to $(x', y)$ gives $t^{\top}x' \ge n_T^{\top}y = t^{\top}x$, so $x$ has minimum cost. Symmetrically, for any dual-feasible $y'$, Step 2 applied to $(x, y')$ gives $n_T^{\top}y' \le t^{\top}x = n_T^{\top}y$, so $y$ is dual-optimal.

**Step 4: complementary slackness.** With zero gap, Step 1 writes $0$ as the sum of two sums of non-negative terms. Then each sum is zero, and a zero sum of non-negative terms has every term zero:
$$
y_i\bigl((Mx)_i - n_T^{i}\bigr) = 0 \quad\text{for every } i, \qquad x_o\bigl(t_o - (M^{\top}y)_o\bigr) = 0 \quad\text{for every } o.
$$
This is what the statement means by the shadow prices and the active set. A demand channel with a positive price $y_i > 0$ is met exactly, with no surplus. An operator with $x_o > 0$ has $t_o = (M^{\top}y)_o$: its cost is fully paid by the value of what it supplies at the optimal prices. So the active set consists of operators with zero reduced cost, and the dual prices identify which operators can enter it.

**Step 5: targets with no demand.** The [demand vector](#def:demand-profile) has $n_T^{i} = \max(0, -c_i) \ge 0$, and $n_T^{i} = 0$ exactly when $c_i \ge 0$. If $\mathrm{NF}(T)$ has no negative coefficient, then $n_T = 0$. The empty selection $x = 0$ satisfies $x \ge 0$ and $Mx = 0 \ge n_T$, so it is feasible.

**The pseudo-inverse.** When $\det G$ is a unit, $G^{+} = G^{-1}$. The first Penrose condition $GG^{+}G = G$ alone forces this: multiplying by $G^{-1}$ on both sides gives $G^{+} = G^{-1}GG^{+}GG^{-1} = G^{-1}GG^{-1} = G^{-1}$. ∎
