Write $h = q - q^{-1}$ and $\alpha(x, y) = h\,c_y/(c_y - c_x)$.

*Part 1.* We compute the coefficient of $v_L$ in $T v_L$. The factors of $T$ act from right to left. The factor $g_i$ maps $v_M$ to $\alpha(M(i), M(i+1))\,v_M$ plus a multiple of $v_{M'}$, and $M'$ has another set of first $i$ boxes than $M$. All factors that act later are powers of some $x_k$, which are diagonal, or a $g_l$ with $l < i$, which does not change the set of the first $i$ boxes. So a term $v_{M'}$ never leads back to $v_L$, and the coefficient is the product of the diagonal entries,
$$
  \prod_{j=1}^{m} c_{L(k_j)}^{\,e_j} \prod_{i = k_j}^{k_j + d_j - 2} \alpha(L(i), L(i+1)) .
$$
A standard tableau $L$ is the same as the chain of the shapes $\lambda^j$ after the blocks, together with an order of the boxes for each step. The sum over $L$ gives the formula.

*A sum over the orders.* Let $\theta$ be a skew shape, and let $S$ be as in part 4. Let $D$ be the set of boxes of $\theta$ with a box above and one to the left in $\theta$, but none in $\theta$ to the upper left. If $\theta$ has no $2 \times 2$ block, this is the $D$ of part 4. Let $C(\theta)$ be the product over the boxes $b \in \theta$ of a factor $1/(c_b - c_{b'})$ for each box $b' \in \theta$ directly above or directly to the left of $b$, and a factor $c_b - c_{b''}$ if $\theta$ contains the box above, the box to the left and the box $b''$ to the upper left. We claim that for a variable $z$
$$
  \sum_{(b_1, \dots, b_d)} \frac{1}{c_{b_1} - z} \prod_{i=1}^{d-1} \frac{1}{c_{b_{i+1}} - c_{b_i}} = C(\theta)\,\frac{\prod_{b \in D} (c_b - z)}{\prod_{b \in S} (c_b - z)} . \tag{1}
$$
For $\theta = \varnothing$ both sides are read as $1$. The first box $b_1 = a$ is in $S$, and the rest is an order of $\theta \setminus a$. By induction the sum is
$$
  \sum_{a \in S} \frac{1}{c_a - z}\,R_a , \qquad R_a = \text{the right side of (1) for } \theta \setminus a \text{ at } z = c_a .
$$
Write the right side of (1) as a product of one factor for each box. Then at $z = c_a$ the factors of the boxes $b \ne a$ are the same for $\theta \setminus a$ and for $\theta$. Only the right, the lower and the lower right neighbour of $a$ have to be checked. Let $b$ be the right neighbour. If it has no box above, it gets into $S$, and its factor $1/(c_b - z)$ is the old factor $1/(c_b - c_a)$. If it has one above, it was in $D$, and $c_b - z$ has cancelled against $1/(c_b - c_a)$; now it has only the factor of the box above. The lower neighbour is the same. The lower right neighbour, if $\theta$ also contains the other two, has the factor $c_b - c_a$ before and $c_b - z$ after. So
$$
  R_a = C(\theta)\,G_a , \qquad G_a = \frac{\prod_{b \in D} (c_b - c_a)}{\prod_{b \in S,\, b \ne a} (c_b - c_a)} .
$$
Two boxes of $S$ do not lie on one diagonal of one diagram: if $b$ were to the lower right of $a$ on its diagonal, the box above $b$ would lie between them and belong to $\theta$. So the denominators are units. In each component of $\theta$, going along the upper left boundary from the lower left to the upper right, boxes of $S$ and of $D$ alternate, and begin and end with $S$. So $\lvert S\rvert = \lvert D\rvert + \kappa$, and $\lvert D\rvert < \lvert S\rvert$. Then (1) is the partial fraction expansion
$$
  \sum_{a \in S} \frac{G_a}{c_a - z} = \frac{\prod_{b \in D} (c_b - z)}{\prod_{b \in S} (c_b - z)} . \tag{2}
$$

*The scalars.* By definition and by the induction above,
$$
  \Delta_e(\theta) = h^{d-1} \prod_{b \in \theta} c_b \cdot C(\theta) \sum_{a \in S} c_a^{\,e-1}\,G_a . \tag{3}
$$

*Part 2.* If $\theta$ contains a $2 \times 2$ block, its lower right box $b$ has the factor $c_b - c_{b''} = 0$ in $C(\theta)$, because $b$ and $b''$ have the same content.

*Parts 3 and 4.* Let $\theta$ have no such block. If $b'$ is to the left of $b$, then $c_b = q^2 c_{b'}$ and $h\,c_b/(c_b - c_{b'}) = q$. If $b'$ is above $b$, then $c_b = q^{-2} c_{b'}$ and the quotient is $-q^{-1}$. A box of $D$ has both factors, and uses $h^2 c_b^2$. The boxes outside $S$ need $h$ in total $\lvert\theta\rvert - \lvert S\rvert + \lvert D\rvert = d - \kappa$ times. In a border strip $K$ each row has one box with no box to the left, and each column has one with no box above. Since $\lvert K\rvert = \mathrm{row}(K) + \mathrm{col}(K) - 1$, there are $\mathrm{col}(K) - 1$ boxes with a box to the left and $\mathrm{row}(K) - 1$ with a box above. So with $P = \prod_K q^{\,\mathrm{col}(K)-1}(-q^{-1})^{\mathrm{row}(K)-1}$
$$
  h^{d-1} \prod_{b \in \theta} c_b \cdot C(\theta) = h^{\kappa - 1}\,P\,\frac{\prod_{b \in S} c_b}{\prod_{b \in D} c_b} .
$$
For $e = 0$ the sum in (3) is (2) at $z = 0$, that is $\prod_D c_b/\prod_S c_b$. This is part 3. For $e \ge 1$ put $z = 1/y$ in (2) and multiply by $-1/y$:
$$
  \sum_{a \in S} \frac{G_a}{1 - c_a y} = (-y)^{\kappa - 1}\,\frac{\prod_{b \in D} (1 - c_b y)}{\prod_{b \in S} (1 - c_b y)} .
$$
The coefficient of $y^{e-1}$ is $(-1)^{\kappa-1} \sum_i (-1)^i\,\varepsilon_i(D)\,\eta_{e-\kappa-i}(S)$. With (3) this is part 4. $\blacksquare$
