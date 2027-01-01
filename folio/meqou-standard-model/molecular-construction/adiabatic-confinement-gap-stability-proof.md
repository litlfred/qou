All three parts rest on one identity. Shadow prices charge a configuration for the conserved charges it carries, so in a difference of two configurations with the same charges the prices cancel. Part 1 is that cancellation together with the usual duality certificate. Parts 2 and 3 compare a fixed gap with a perturbation, and the cancellation is what makes the cost of a charge-neutral move a well-defined number to compare.

**The reduced-cost identity.** For a signed configuration $z \in \mathbb{Z}^{m_k}$ and prices $y \in K^{d_k}$, the definition of the reduced cost in [the confinement layer](#def:iterated-confinement-layer) gives, after exchanging the two finite sums,
$$
  \bar{c}_k(y)(z) \;=\; \sum_j z_j\Bigl(c_{k,j} - \sum_i A_{k,ij}\, y_i\Bigr) \;=\; c_k(z) - \sum_i y_i\,(A_k z)_i .
$$
Only commutativity of $K$ is used here.

**Part 1, fiber invariance.** If $A_k u = A_k v$, then $A_k(u - v) = 0$ by linearity, the price term vanishes for $z = u - v$, and $\bar{c}_k(y)(u-v) = c_k(u-v)$ for every $y$.

**Part 1, optimality.** Let $u \in \mathbb{N}^{m_k}$ satisfy $A_k u = b$. The identity with $z = u$ reads $c_k(u) = \bar{c}_k(y^*)(u) + b^\top y^*$. Each term $u_j\,\bar{c}_k(y^*)_j$ is a product of two nonnegative elements, so $\bar{c}_k(y^*)(u) \ge 0$ and $c_k(u) \ge b^\top y^*$; this is [weak duality](#meqou-foundations:prop:lp-weak-duality-ordered-ring). For $u^*$, complementary slackness makes every term $u^*_j\,\bar{c}_k(y^*)_j$ zero, so $c_k(u^*) = b^\top y^*$. Together, $c_k(u^*) = b^\top y^* \le c_k(u)$ for every feasible $u$: the pair $(u^*, y^*)$ certifies its own optimality, with no appeal to an existence theorem.

**Part 2, stability.** The move $g$ lies in $\ker_{\mathbb{Z}}(A_k)$, so by Part 1 its cost $c_k(g)$ is the same under every choice of shadow prices; it is a property of the move alone. From $|\delta_V(g)| < \Delta_k$ it follows that $\delta_V(g) \ge -|\delta_V(g)|$, and with $c_k(g) \ge \Delta_k$,
$$
  c_k(g) + \delta_V(g) \;\ge\; \Delta_k - |\delta_V(g)| \;>\; 0 .
$$
This is the stated lower margin, and its positivity is the strict inequality. Over a linearly ordered field, multiplying $\eta_k < 1$ by the positive $\Delta_k$ gives $|\delta_V(g)| < \Delta_k$, and dividing back gives the converse, so the two forms of the hypothesis agree.

**Part 3, the flip.** Now the inequalities run the other way. From $c_k(g) \le \Delta_k$ and $\delta_V(g) < -\Delta_k$, adding gives $c_k(g) + \delta_V(g) < \Delta_k - \Delta_k = 0$.

Parts 2 and 3 are the two sides of one comparison: a perturbation smaller than the gap cannot change the sign of the move's cost, and a driving term larger than the gap reverses it. $\qquad\blacksquare$
