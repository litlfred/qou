**Proof.** The orthogonal idempotents split $\mathcal{A}$ into blocks on which $\widehat{\Delta_q}$ is the scalar $\lambda_j$, so $s + \widehat{\Delta_q}$ is the scalar $s + \lambda_j$ on the $j$-th block, and inverting it means inverting each scalar. Concretely, the inverse is

$$
  R_q(s) = \sum_j (s + \lambda_j)^{-1}\, \pi_j .
$$

*Diagonal elements multiply coefficientwise.* For coefficients $a_j, b_j \in R$, expanding the product and using $\pi_i \pi_j = \delta_{ij}\pi_i$ kills every cross term:
$$
  \Bigl(\sum_i a_i \pi_i\Bigr)\Bigl(\sum_j b_j \pi_j\Bigr) = \sum_j a_j b_j\, \pi_j .
$$

*The scalar is diagonal too.* Because the idempotents sum to $1$, the scalar $s$ (that is, $s \cdot 1$ in $\mathcal{A}$) equals $\sum_j s\, \pi_j$. Hence $s + \widehat{\Delta_q} = \sum_j (s + \lambda_j)\, \pi_j$, a diagonal element.

*The inverse.* Multiplying $\sum_j (s + \lambda_j)\pi_j$ by $\sum_j (s + \lambda_j)^{-1}\pi_j$ on either side gives, by the first step, $\sum_j \pi_j$, which is $1$. So the diagonal element with coefficients $(s + \lambda_j)^{-1}$, which exist because each $s + \lambda_j$ is a unit, is a two-sided inverse.

The Lean theorem `q_resolvent_exists` follows these steps, with `diag_mul` for the product rule and `scalar_eq_diag` for the scalar. $\square$
