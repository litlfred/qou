This remark extends the [confinement linear program](#prop:confinement-lp) to a bilinear pairing. When the interaction involves a bilinear Frobenius pairing $\langle \Phi, K \rangle_F = x^T G y$, the optimization becomes a quadratic program:

$$
  \min_{x} \quad x^T G y
  \qquad \text{s.t.} \quad
  \mathbf{1}^T x = n_1, \quad
  \mathbf{1}^T y = n_2, \quad
  Gx \geq 0
$$

When $y$ is fixed, $x^T G y$ is linear in $x$, reducing to a standard LP. When both $x$ and $y$ vary, the objective is bilinear with **degenerate** $G$ — at $z = q^3/(q^2+1)$ the Markov–Gram form has a one-dimensional radical (the $(1^3)$ block), so the quadratic program is posed on the quotient rather than on the full NF span (on the star pairing $\mathrm{tr}_M(b_i b_j^*)$ the form is positive semidefinite with signature $(5,0,1)$, whereas the bilinear pairing $\mathrm{tr}_M(b_i b_j)$ is indefinite). **Open scope.** Whether the cone constraint $G x \geq 0$ above is imposed on the full six-dimensional NF span or on the radical quotient matches the open boundary of Term 4 of the six-term mass identity. The nuclear assembly step fixes $y = \mathrm{NF}(\mathfrak{N}_{k+1})$ and solves the resulting LP.
