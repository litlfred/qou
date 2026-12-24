*Let $q \in \mathbb{R}_{>0}$. The per-component selection rule ([Per-component selection rule $\frac{1}{c+1}\sum_{\lambda\vdash c+1} \dim_q V_\lambda$ at c=1, c=3](#prop:selection-rule-anchors-c1-c3)) applied at $c=2$ yields the closed form:*

$$
  \mathrm{lw}(2)(q) \;:=\; \frac{1}{3} \sum_{\lambda \vdash 3} \dim_q V_\lambda
  \;=\; \frac{2 + [2]_q}{3} \;=\; \frac{(q+1)^2}{3q}.
$$

*This supplies the rule's prediction for any 2-component link (including the Hopf link $2^2_1 = T(2,2)$ and $4^2_1 = T(2,4)$, closures of 2-strand braids, and the Whitehead link $5^2_1$). The closed form is a Laurent polynomial over $\mathbb{Z}[\tfrac13]$, an element of $\mathbb{Z}[\tfrac13][q, q^{-1}]$. Like the c=1 and c=3 anchors, it is derivation-tight (no fit, zero free parameters).*

**Significance**

The per-component rule states $\mathrm{lw}(c) = (1/(c+1)) \sum_{\lambda \vdash (c+1)} \dim_q V_\lambda$. It is anchored at $c=1$ (single-component knots such as the figure-eight knot $4_1$, $\mathrm{lw}=1$ for all $q$) and $c=3$ (the Borromean 3-link, $\mathrm{lw} = 5/2 + (3/4)h^2$ via Family-A). The $c=2$ case provides the **first testable prediction** of the rule beyond the two anchors, covering the Hopf link and the two-component closures of two- and three-strand braids.

This proposition derives the closed form for c=2 *from the hook-length formula itself*: the sum runs over the three partitions of 3, with $\dim_q V_{(2,1)} = [2]_q$ derived from the hook multiset $\{3,1,1\}$ rather than asserted. Its anchors are derived the same way. Any independent determination of a 2-component link's linking_weight, such as one for the Hopf link, can be tested against this exact formula.

**Proof structure**

The proof rests on a single algebraic identity at the symbolic level:

$$
  \frac{1}{3} \bigl( \dim_q V_{(3)} + \dim_q V_{(2,1)} + \dim_q V_{(1,1,1)} \bigr)
  \;=\; \frac{(q+1)^2}{3q}.
$$

Using the explicit q-hook values for partitions of 3:

- $\dim_q V_{(3)} = 1$ (single-row Young diagram, all hooks contribute trivially)
- $\dim_q V_{(2,1)} = [2]_q = q + q^{-1}$ (standard rep at H_3; q-hook computation)
- $\dim_q V_{(1,1,1)} = 1$ (single-column, conjugate of $V_{(3)}$)

Their sum is $2 + q + q^{-1}$. Dividing by 3 yields $(2 + q + q^{-1})/3 = (q^2 + 2q + 1)/(3q) = (q+1)^2/(3q)$.

This constitutes a pure polynomial-ring identity over $\mathbb{R}_{>0}$ once the $q^{-1}$ denominators are cleared.

**q-usage discipline**

This holds over real $q > 0$ (aether-anchor regime). The closed form $(q+1)^2/(3q)$ is a Laurent polynomial in $\mathbb{Z}[\tfrac13][q, q^{-1}]$, not in $\mathbb{Z}[q, q^{-1}]$ — a fibre-level construction. At $q = q_0$, it evaluates to $\approx 1.337$. There is no $|q|=1$ step; both $q$ and $q^{-1}$ are real positive at any real $q > 0$.

**Cross-references**

- [Per-component selection rule $\frac{1}{c+1}\sum_{\lambda\vdash c+1} \dim_q V_\lambda$ at c=1, c=3](#prop:selection-rule-anchors-c1-c3) — the two known anchors that establish the rule's existence.
